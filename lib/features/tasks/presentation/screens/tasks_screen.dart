import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../onboarding/application/workspace_providers.dart';
import '../../application/task_providers.dart';
import '../../domain/task.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  final _titleController = TextEditingController();

  void _addTask() {
    final workspace = ref.read(workspaceProvider);
    final title = _titleController.text.trim();
    if (workspace == null || title.isEmpty) return;

    final task = TaskItem(
      id: IdGenerator.recordId(),
      workspaceId: workspace.id,
      title: title,
      createdAt: DateTime.now(),
    );

    ref.read(taskListProvider.notifier).addTask(task);
    _titleController.clear();
    Navigator.of(context).pop();
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Task'),
        content: TextField(
          controller: _titleController,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Task title...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _addTask,
            child: const Text('Add Task'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(taskListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks yet. Tap + to add one.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, i) {
              final t = tasks[i];
              return Card(
                child: CheckboxListTile(
                  title: Text(
                    t.title,
                    style: TextStyle(
                      decoration:
                          t.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  value: t.isCompleted,
                  onChanged: (_) =>
                      ref.read(taskListProvider.notifier).toggleComplete(t),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
