import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/cloud_sync_engine.dart';
import '../../onboarding/application/workspace_providers.dart';
import '../data/task_repository.dart';
import '../domain/task.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) => TaskRepository());

class TaskListNotifier extends StateNotifier<AsyncValue<List<TaskItem>>> {
  TaskListNotifier(this._repo, this._workspaceId)
      : super(const AsyncValue.loading()) {
    if (_workspaceId != null) {
      _load();
      _syncSub = CloudSyncEngine.instance.onSyncUpdate.listen((wsId) {
        if (wsId == _workspaceId || wsId.isEmpty) {
          _load();
        }
      });
    }
  }

  final TaskRepository _repo;
  final String? _workspaceId;
  StreamSubscription? _syncSub;

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final tasks = await _repo.getTasksForWorkspace(_workspaceId!);
      state = AsyncValue.data(tasks);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addTask(TaskItem task) async {
    await _repo.addTask(task);
    _load();
  }

  Future<void> toggleComplete(TaskItem task) async {
    await _repo.toggleComplete(task);
    _load();
  }
}

final taskListProvider =
    StateNotifierProvider<TaskListNotifier, AsyncValue<List<TaskItem>>>((ref) {
  final workspace = ref.watch(workspaceProvider);
  return TaskListNotifier(ref.watch(taskRepositoryProvider), workspace?.id);
});

final pendingTasksProvider = Provider<List<TaskItem>>((ref) {
  final tasks = ref.watch(taskListProvider).value ?? [];
  return tasks.where((t) => !t.isCompleted).toList();
});

final completedTasksProvider = Provider<List<TaskItem>>((ref) {
  final tasks = ref.watch(taskListProvider).value ?? [];
  return tasks.where((t) => t.isCompleted).toList();
});

final productivityScoreProvider = Provider<int>((ref) {
  final tasks = ref.watch(taskListProvider).value ?? [];
  if (tasks.isEmpty) return 0;
  final completed = tasks.where((t) => t.isCompleted).length;
  return ((completed / tasks.length) * 100).round();
});
