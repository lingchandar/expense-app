// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskItemImpl _$$TaskItemImplFromJson(Map<String, dynamic> json) =>
    _$TaskItemImpl(
      id: json['id'] as String,
      workspaceId: json['workspaceId'] as String,
      title: json['title'] as String,
      notes: json['notes'] as String?,
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      assignedToMemberId: json['assignedToMemberId'] as String?,
      isCompleted: json['isCompleted'] as bool? ?? false,
      pendingSync: json['pendingSync'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$TaskItemImplToJson(_$TaskItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workspaceId': instance.workspaceId,
      'title': instance.title,
      'notes': instance.notes,
      'dueDate': instance.dueDate?.toIso8601String(),
      'assignedToMemberId': instance.assignedToMemberId,
      'isCompleted': instance.isCompleted,
      'pendingSync': instance.pendingSync,
      'createdAt': instance.createdAt.toIso8601String(),
    };
