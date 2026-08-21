// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkspaceMemberImpl _$$WorkspaceMemberImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkspaceMemberImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      role: $enumDecodeNullable(_$MemberRoleEnumMap, json['role']) ??
          MemberRole.member,
    );

Map<String, dynamic> _$$WorkspaceMemberImplToJson(
        _$WorkspaceMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'role': _$MemberRoleEnumMap[instance.role]!,
    };

const _$MemberRoleEnumMap = {
  MemberRole.host: 'host',
  MemberRole.member: 'member',
};

_$WorkspaceImpl _$$WorkspaceImplFromJson(Map<String, dynamic> json) =>
    _$WorkspaceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      invitationCode: json['invitationCode'] as String,
      hostMemberId: json['hostMemberId'] as String,
      members: (json['members'] as List<dynamic>)
          .map((e) => WorkspaceMember.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      pendingSync: json['pendingSync'] as bool? ?? false,
    );

Map<String, dynamic> _$$WorkspaceImplToJson(_$WorkspaceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'invitationCode': instance.invitationCode,
      'hostMemberId': instance.hostMemberId,
      'members': instance.members,
      'createdAt': instance.createdAt.toIso8601String(),
      'pendingSync': instance.pendingSync,
    };

_$JoinRequestImpl _$$JoinRequestImplFromJson(Map<String, dynamic> json) =>
    _$JoinRequestImpl(
      id: json['id'] as String,
      workspaceId: json['workspaceId'] as String,
      requesterName: json['requesterName'] as String,
      requesterEmail: json['requesterEmail'] as String?,
      status: $enumDecodeNullable(_$JoinRequestStatusEnumMap, json['status']) ??
          JoinRequestStatus.pending,
      requestedAt: DateTime.parse(json['requestedAt'] as String),
    );

Map<String, dynamic> _$$JoinRequestImplToJson(_$JoinRequestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workspaceId': instance.workspaceId,
      'requesterName': instance.requesterName,
      'requesterEmail': instance.requesterEmail,
      'status': _$JoinRequestStatusEnumMap[instance.status]!,
      'requestedAt': instance.requestedAt.toIso8601String(),
    };

const _$JoinRequestStatusEnumMap = {
  JoinRequestStatus.pending: 'pending',
  JoinRequestStatus.accepted: 'accepted',
  JoinRequestStatus.rejected: 'rejected',
};
