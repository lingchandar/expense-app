import 'dart:async';
import 'dart:convert';
import '../database/hive_boxes.dart';
import 'connectivity_service.dart';
import 'cloud_sync_engine.dart';
import '../../features/expenses/domain/expense.dart';
import '../../features/onboarding/domain/workspace.dart';
import '../../features/tasks/domain/task.dart';

enum SyncOperation { create, update, delete }

class SyncQueueItem {
  final String id;
  final String resourceType;
  final String resourceId;
  final SyncOperation operation;
  final Map<String, dynamic> payload;
  final DateTime queuedAt;

  SyncQueueItem({
    required this.id,
    required this.resourceType,
    required this.resourceId,
    required this.operation,
    required this.payload,
    required this.queuedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'resourceType': resourceType,
        'resourceId': resourceId,
        'operation': operation.name,
        'payload': payload,
        'queuedAt': queuedAt.toIso8601String(),
      };

  factory SyncQueueItem.fromJson(Map<String, dynamic> json) => SyncQueueItem(
        id: json['id'] as String,
        resourceType: json['resourceType'] as String,
        resourceId: json['resourceId'] as String,
        operation: SyncOperation.values.byName(json['operation'] as String),
        payload: Map<String, dynamic>.from(json['payload'] as Map),
        queuedAt: DateTime.parse(json['queuedAt'] as String),
      );
}

class SyncService {
  SyncService._();
  static final SyncService instance = SyncService._();

  bool _isSyncing = false;
  Timer? _periodicTimer;

  void enqueue(SyncQueueItem item) {
    HiveBoxes.syncQueueBox.put(item.id, jsonEncode(item.toJson()));
  }

  List<SyncQueueItem> get pendingItems => HiveBoxes.syncQueueBox.values
      .map((raw) => SyncQueueItem.fromJson(jsonDecode(raw as String)))
      .toList();

  int get pendingCount => HiveBoxes.syncQueueBox.length;

  Future<void> trySyncNow() async {
    if (_isSyncing) return;
    final online = await ConnectivityService.instance.isOnline;
    if (!online) return;

    _isSyncing = true;
    try {
      for (final item in List<SyncQueueItem>.from(pendingItems)) {
        final success = await _pushToRemote(item);
        if (success) {
          HiveBoxes.syncQueueBox.delete(item.id);
        }
      }

      final rawWs = HiveBoxes.workspaceBox.get('active_workspace');
      if (rawWs != null) {
        final Map<String, dynamic> wsJson = jsonDecode(rawWs as String);
        final wsId = wsJson['id'] as String?;
        if (wsId != null && wsId.isNotEmpty) {
          await CloudSyncEngine.instance.pullLatest(wsId);
        }
      }
    } finally {
      _isSyncing = false;
    }
  }

  void startAutoSync() {
    ConnectivityService.instance.onStatusChange.listen((online) {
      if (online) trySyncNow();
    });

    _periodicTimer?.cancel();
    _periodicTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      trySyncNow();
    });
  }

  Future<bool> _pushToRemote(SyncQueueItem item) async {
    try {
      if (item.resourceType == 'workspace' || item.resourceType == 'workspace_join') {
        final ws = Workspace.fromJson(item.payload);
        return await CloudSyncEngine.instance.publishWorkspace(ws);
      } else if (item.resourceType == 'expense') {
        final exp = Expense.fromJson(item.payload);
        return await CloudSyncEngine.instance.pushExpense(exp);
      } else if (item.resourceType == 'task') {
        final t = TaskItem.fromJson(item.payload);
        return await CloudSyncEngine.instance.pushTask(t);
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}
