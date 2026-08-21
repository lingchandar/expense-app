import 'package:sqflite/sqflite.dart';
import '../../../core/database/local_database.dart';
import '../../../core/services/sync_service.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/result.dart';
import '../domain/task.dart';

class TaskRepository {
  TaskRepository();

  Future<List<TaskItem>> getTasksForWorkspace(String workspaceId) async {
    final db = await LocalDatabase.instance.database;
    final rows = await db.query(
      'tasks',
      where: 'workspace_id = ?',
      whereArgs: [workspaceId],
      orderBy: 'created_at DESC',
    );
    return rows.map(_rowToTask).toList();
  }

  Future<Result<TaskItem>> addTask(TaskItem task) async {
    try {
      final db = await LocalDatabase.instance.database;
      await db.insert('tasks', _taskToRow(task),
          conflictAlgorithm: ConflictAlgorithm.replace);

      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'task',
        resourceId: task.id,
        operation: SyncOperation.create,
        payload: task.toJson(),
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());
      return Ok(task);
    } catch (e) {
      return Err('Could not add task', e);
    }
  }

  Future<Result<TaskItem>> toggleComplete(TaskItem task) async {
    try {
      final updated = task.copyWith(isCompleted: !task.isCompleted);
      final db = await LocalDatabase.instance.database;
      await db.update(
        'tasks',
        _taskToRow(updated),
        where: 'id = ?',
        whereArgs: [task.id],
      );

      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'task',
        resourceId: updated.id,
        operation: SyncOperation.update,
        payload: updated.toJson(),
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());
      return Ok(updated);
    } catch (e) {
      return Err('Could not update task', e);
    }
  }

  Map<String, dynamic> _taskToRow(TaskItem t) => {
        'id': t.id,
        'workspace_id': t.workspaceId,
        'title': t.title,
        'notes': t.notes,
        'due_date': t.dueDate?.toIso8601String(),
        'assigned_to_member_id': t.assignedToMemberId,
        'is_completed': t.isCompleted ? 1 : 0,
        'pending_sync': t.pendingSync ? 1 : 0,
        'created_at': t.createdAt.toIso8601String(),
      };

  TaskItem _rowToTask(Map<String, Object?> row) => TaskItem(
        id: row['id'] as String,
        workspaceId: row['workspace_id'] as String,
        title: row['title'] as String,
        notes: row['notes'] as String?,
        dueDate: row['due_date'] == null
            ? null
            : DateTime.parse(row['due_date'] as String),
        assignedToMemberId: row['assigned_to_member_id'] as String?,
        isCompleted: (row['is_completed'] as int) == 1,
        pendingSync: (row['pending_sync'] as int) == 1,
        createdAt: DateTime.parse(row['created_at'] as String),
      );
}

void unawaited(Future<void> future) {}
