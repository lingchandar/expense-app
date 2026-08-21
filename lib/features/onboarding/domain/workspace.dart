import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace.freezed.dart';
part 'workspace.g.dart';

enum MemberRole { host, member }

enum JoinRequestStatus { pending, accepted, rejected }

@freezed
class WorkspaceMember with _$WorkspaceMember {
  const factory WorkspaceMember({
    required String id,
    required String name,
    String? email,
    @Default(MemberRole.member) MemberRole role,
  }) = _WorkspaceMember;

  factory WorkspaceMember.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceMemberFromJson(json);
}

@freezed
class Workspace with _$Workspace {
  const factory Workspace({
    required String id,
    required String name,
    required String invitationCode,
    required String hostMemberId,
    required List<WorkspaceMember> members,
    required DateTime createdAt,
    @Default(false) bool pendingSync,
  }) = _Workspace;

  factory Workspace.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceFromJson(json);
}

@freezed
class JoinRequest with _$JoinRequest {
  const factory JoinRequest({
    required String id,
    required String workspaceId,
    required String requesterName,
    String? requesterEmail,
    @Default(JoinRequestStatus.pending) JoinRequestStatus status,
    required DateTime requestedAt,
  }) = _JoinRequest;

  factory JoinRequest.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestFromJson(json);
}
