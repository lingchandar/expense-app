import 'dart:convert';
import 'dart:io';
import 'package:sqflite/sqflite.dart';
import '../../../core/database/local_database.dart';
import '../../../core/services/sync_service.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/result.dart';
import '../domain/expense.dart';

class ExpenseRepository {
  ExpenseRepository();

  Future<List<Expense>> getExpensesForWorkspace(String workspaceId) async {
    final db = await LocalDatabase.instance.database;
    final rows = await db.query(
      'expenses',
      where: 'workspace_id = ?',
      whereArgs: [workspaceId],
      orderBy: 'date DESC',
    );
    return rows.map(_rowToExpense).toList();
  }

  Future<List<Expense>> getExpensesForDay(
      String workspaceId, DateTime day) async {
    final all = await getExpensesForWorkspace(workspaceId);
    return all
        .where((e) =>
            e.date.year == day.year &&
            e.date.month == day.month &&
            e.date.day == day.day)
        .toList();
  }

  Future<Result<Expense>> addExpense({
    required Expense expense,
    File? receiptFile,
  }) async {
    try {
      var toSave = expense;

      if (receiptFile != null && await receiptFile.exists()) {
        final bytes = await receiptFile.readAsBytes();
        final b64 = base64Encode(bytes);
        toSave = expense.copyWith(
          receiptLocalPath: receiptFile.path,
          receiptBase64: b64,
        );
      }

      final db = await LocalDatabase.instance.database;
      await db.insert(
        'expenses',
        _expenseToRow(toSave),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'expense',
        resourceId: toSave.id,
        operation: SyncOperation.create,
        payload: toSave.toJson(),
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());

      return Ok(toSave);
    } catch (e) {
      return Err('Could not save expense', e);
    }
  }

  Future<Result<void>> deleteExpense(String expenseId) async {
    try {
      final db = await LocalDatabase.instance.database;
      await db.delete('expenses', where: 'id = ?', whereArgs: [expenseId]);
      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'expense',
        resourceId: expenseId,
        operation: SyncOperation.delete,
        payload: const {},
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());
      return const Ok(null);
    } catch (e) {
      return Err('Could not delete expense', e);
    }
  }

  Map<String, dynamic> _expenseToRow(Expense e) => {
        'id': e.id,
        'workspace_id': e.workspaceId,
        'amount': e.amount,
        'category': e.category,
        'date': e.date.toIso8601String(),
        'paid_by_member_id': e.paidByMemberId,
        'description': e.description,
        'receipt_url': e.receiptUrl,
        'receipt_local_path': e.receiptLocalPath,
        'receipt_base64': e.receiptBase64,
        'shared_with_member_ids': jsonEncode(e.sharedWithMemberIds),
        'split_type': e.splitType.name,
        'custom_splits': jsonEncode(e.customSplits),
        'pending_sync': e.pendingSync ? 1 : 0,
        'created_at': e.createdAt.toIso8601String(),
      };

  Expense _rowToExpense(Map<String, Object?> row) => Expense(
        id: row['id'] as String,
        workspaceId: row['workspace_id'] as String,
        amount: (row['amount'] as num).toDouble(),
        category: row['category'] as String,
        date: DateTime.parse(row['date'] as String),
        paidByMemberId: row['paid_by_member_id'] as String,
        description: row['description'] as String?,
        receiptUrl: row['receipt_url'] as String?,
        receiptLocalPath: row['receipt_local_path'] as String?,
        receiptBase64: row['receipt_base64'] as String?,
        sharedWithMemberIds:
            List<String>.from(jsonDecode(row['shared_with_member_ids'] as String)),
        splitType: SplitType.values.byName(row['split_type'] as String),
        customSplits: Map<String, double>.from(
            jsonDecode(row['custom_splits'] as String)),
        pendingSync: (row['pending_sync'] as int) == 1,
        createdAt: DateTime.parse(row['created_at'] as String),
      );
}

void unawaited(Future<void> future) {}
