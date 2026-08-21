import 'dart:async';
import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../database/hive_boxes.dart';
import '../database/local_database.dart';
import '../network/dio_client.dart';
import '../../features/expenses/domain/expense.dart';
import '../../features/onboarding/domain/workspace.dart';
import '../../features/tasks/domain/task.dart';

class CloudSyncEngine {
  CloudSyncEngine._();
  static final CloudSyncEngine instance = CloudSyncEngine._();

  static const String _baseUrl =
      'https://tandem-app-sync-default-rtdb.firebaseio.com';

  final StreamController<String> _syncUpdatesController =
      StreamController<String>.broadcast();

  Stream<String> get onSyncUpdate => _syncUpdatesController.stream;

  Future<bool> publishWorkspace(Workspace workspace) async {
    try {
      final jsonMap = workspace.toJson();
      final code = workspace.invitationCode.trim().toUpperCase();

      await HiveBoxes.workspaceBox.put('cloud_ws_$code', jsonEncode(jsonMap));
      await HiveBoxes.workspaceBox.put('cloud_ws_${workspace.id}', jsonEncode(jsonMap));

      await DioClient.instance.client.put(
        '$_baseUrl/workspaces/${workspace.id}/workspace.json',
        data: jsonMap,
      );

      if (code.isNotEmpty) {
        await DioClient.instance.client.put(
          '$_baseUrl/invitations/$code.json',
          data: {'workspaceId': workspace.id},
        );
      }

      for (final m in workspace.members) {
        if (m.email != null && m.email!.trim().isNotEmpty) {
          final cleanEmail = m.email!.trim().toLowerCase().replaceAll('.', '_at_');
          await DioClient.instance.client.put(
            '$_baseUrl/invitations/$cleanEmail.json',
            data: {'workspaceId': workspace.id},
          );
        }
      }

      _syncUpdatesController.add(workspace.id);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<Workspace?> fetchWorkspaceByCode(String codeOrEmail) async {
    try {
      final rawInput = codeOrEmail.trim();
      final codeKey = rawInput.toUpperCase();
      final emailKey = rawInput.toLowerCase().replaceAll('.', '_at_');

      for (final lookupKey in [codeKey, emailKey, rawInput]) {
        try {
          final invRes = await DioClient.instance.client.get('$_baseUrl/invitations/$lookupKey.json');
          if (invRes.data != null && invRes.data is Map && invRes.data['workspaceId'] != null) {
            final wsId = invRes.data['workspaceId'].toString();
            final wsRes = await DioClient.instance.client.get('$_baseUrl/workspaces/$wsId/workspace.json');
            if (wsRes.data != null && wsRes.data is Map) {
              return Workspace.fromJson(Map<String, dynamic>.from(wsRes.data));
            }
          }
        } catch (_) {}
      }

      try {
        final wsRes = await DioClient.instance.client.get('$_baseUrl/workspaces/$rawInput/workspace.json');
        if (wsRes.data != null && wsRes.data is Map) {
          return Workspace.fromJson(Map<String, dynamic>.from(wsRes.data));
        }
      } catch (_) {}

      final raw = HiveBoxes.workspaceBox.get('cloud_ws_$codeKey');
      if (raw != null) {
        return Workspace.fromJson(Map<String, dynamic>.from(jsonDecode(raw as String)));
      }

      for (final k in HiveBoxes.workspaceBox.keys) {
        final val = HiveBoxes.workspaceBox.get(k);
        if (val is String && val.contains(codeKey)) {
          try {
            final parsed = jsonDecode(val);
            if (parsed is Map &&
                (parsed['invitationCode']?.toString().toUpperCase() == codeKey ||
                    parsed['id'] == codeKey)) {
              return Workspace.fromJson(Map<String, dynamic>.from(parsed));
            }
          } catch (_) {}
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> pushExpense(Expense expense) async {
    try {
      final jsonMap = expense.toJson();
      final key = 'cloud_exp_${expense.workspaceId}_${expense.id}';
      await HiveBoxes.expenseBox.put(key, jsonEncode(jsonMap));

      await DioClient.instance.client.put(
        '$_baseUrl/workspaces/${expense.workspaceId}/expenses/${expense.id}.json',
        data: jsonMap,
      );

      _syncUpdatesController.add(expense.workspaceId);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> pushTask(TaskItem task) async {
    try {
      final jsonMap = task.toJson();
      final key = 'cloud_task_${task.workspaceId}_${task.id}';
      await HiveBoxes.taskBox.put(key, jsonEncode(jsonMap));

      await DioClient.instance.client.put(
        '$_baseUrl/workspaces/${task.workspaceId}/tasks/${task.id}.json',
        data: jsonMap,
      );

      _syncUpdatesController.add(task.workspaceId);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> pullLatest(String workspaceId) async {
    try {
      final db = await LocalDatabase.instance.database;

      try {
        final wsRes = await DioClient.instance.client.get('$_baseUrl/workspaces/$workspaceId/workspace.json');
        if (wsRes.data != null && wsRes.data is Map) {
          final ws = Workspace.fromJson(Map<String, dynamic>.from(wsRes.data));
          await HiveBoxes.workspaceBox.put('active_workspace', jsonEncode(ws.toJson()));
        }
      } catch (_) {}

      try {
        final expRes = await DioClient.instance.client.get('$_baseUrl/workspaces/$workspaceId/expenses.json');
        if (expRes.data != null && expRes.data is Map) {
          final Map<String, dynamic> remoteExpensesMap = Map<String, dynamic>.from(expRes.data);
          for (final entry in remoteExpensesMap.entries) {
            if (entry.value is Map) {
              final Map<String, dynamic> jsonMap = Map<String, dynamic>.from(entry.value);
              final exp = Expense.fromJson(jsonMap);
              await db.insert(
                'expenses',
                {
                  'id': exp.id,
                  'workspace_id': exp.workspaceId,
                  'amount': exp.amount,
                  'category': exp.category,
                  'date': exp.date.toIso8601String(),
                  'paid_by_member_id': exp.paidByMemberId,
                  'description': exp.description,
                  'receipt_url': exp.receiptUrl,
                  'receipt_local_path': exp.receiptLocalPath,
                  'receipt_base64': exp.receiptBase64,
                  'shared_with_member_ids': jsonEncode(exp.sharedWithMemberIds),
                  'split_type': exp.splitType.name,
                  'custom_splits': jsonEncode(exp.customSplits),
                  'pending_sync': 0,
                  'created_at': exp.createdAt.toIso8601String(),
                },
                conflictAlgorithm: ConflictAlgorithm.replace,
              );
            }
          }
        }
      } catch (_) {}

      try {
        final taskRes = await DioClient.instance.client.get('$_baseUrl/workspaces/$workspaceId/tasks.json');
        if (taskRes.data != null && taskRes.data is Map) {
          final Map<String, dynamic> remoteTasksMap = Map<String, dynamic>.from(taskRes.data);
          for (final entry in remoteTasksMap.entries) {
            if (entry.value is Map) {
              final Map<String, dynamic> jsonMap = Map<String, dynamic>.from(entry.value);
              final t = TaskItem.fromJson(jsonMap);
              await db.insert(
                'tasks',
                {
                  'id': t.id,
                  'workspace_id': t.workspaceId,
                  'title': t.title,
                  'notes': t.notes,
                  'due_date': t.dueDate?.toIso8601String(),
                  'assigned_to_member_id': t.assignedToMemberId,
                  'is_completed': t.isCompleted ? 1 : 0,
                  'pending_sync': 0,
                  'created_at': t.createdAt.toIso8601String(),
                },
                conflictAlgorithm: ConflictAlgorithm.replace,
              );
            }
          }
        }
      } catch (_) {}

      _syncUpdatesController.add(workspaceId);
    } catch (_) {}
  }
}
