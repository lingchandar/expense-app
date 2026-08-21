import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

@freezed
class TaskItem with _$TaskItem {
  const factory TaskItem({
    required String id,
    required String workspaceId,
    required String title,
    String? notes,
    DateTime? dueDate,
    String? assignedToMemberId,
    @Default(false) bool isCompleted,
    @Default(false) bool pendingSync,
    required DateTime createdAt,
  }) = _TaskItem;

  factory TaskItem.fromJson(Map<String, dynamic> json) =>
      _$TaskItemFromJson(json);
}
