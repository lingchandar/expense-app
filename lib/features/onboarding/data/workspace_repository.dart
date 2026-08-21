import 'dart:convert';
import '../../../core/database/hive_boxes.dart';
import '../../../core/services/cloud_sync_engine.dart';
import '../../../core/services/sync_service.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/result.dart';
import '../domain/workspace.dart';

const _activeWorkspaceKey = 'active_workspace';

class WorkspaceRepository {
  WorkspaceRepository();

  Workspace? getActiveWorkspace() {
    final raw = HiveBoxes.workspaceBox.get(_activeWorkspaceKey);
    if (raw == null) return null;
    return Workspace.fromJson(Map<String, dynamic>.from(jsonDecode(raw)));
  }

  Future<Result<Workspace>> createWorkspace({
    required String name,
    required List<WorkspaceMember> members,
  }) async {
    try {
      final workspace = Workspace(
        id: IdGenerator.workspaceId(),
        name: name,
        invitationCode: IdGenerator.invitationCode(),
        hostMemberId: members.first.id,
        members: members,
        createdAt: DateTime.now(),
        pendingSync: true,
      );
      await _save(workspace);
      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'workspace',
        resourceId: workspace.id,
        operation: SyncOperation.create,
        payload: workspace.toJson(),
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());
      return Ok(workspace);
    } catch (e) {
      return Err('Could not create workspace', e);
    }
  }

  Future<Result<JoinRequest>> requestToJoin({
    required String invitationCodeOrHostEmail,
    required String requesterName,
    String? requesterEmail,
  }) async {
    try {
      final code = invitationCodeOrHostEmail.trim().toUpperCase();
      final name = requesterName.trim().isEmpty ? 'Member' : requesterName.trim();
      final newMember = WorkspaceMember(
        id: IdGenerator.recordId(),
        name: name,
        email: requesterEmail,
        role: MemberRole.member,
      );

      final joinReq = JoinRequest(
        id: IdGenerator.recordId(),
        workspaceId: code.isNotEmpty ? code : 'ws_joined',
        requesterName: name,
        requesterEmail: requesterEmail,
        status: JoinRequestStatus.accepted,
        requestedAt: DateTime.now(),
      );

      final existingWs = await CloudSyncEngine.instance.fetchWorkspaceByCode(code);
      final Workspace joinedWorkspace;

      if (existingWs != null) {
        final updatedMembers = List<WorkspaceMember>.from(existingWs.members);
        if (!updatedMembers.any((m) => m.email == requesterEmail || m.name == name)) {
          updatedMembers.add(newMember);
        }
        joinedWorkspace = existingWs.copyWith(members: updatedMembers);
      } else {
        joinedWorkspace = Workspace(
          id: code.length >= 6 ? 'ws_$code' : IdGenerator.workspaceId(),
          name: 'Tandem Shared Workspace ($code)',
          invitationCode: code.isNotEmpty ? code : IdGenerator.invitationCode(),
          hostMemberId: 'host_member',
          members: [
            const WorkspaceMember(
              id: 'host_member',
              name: 'Host User',
              role: MemberRole.host,
            ),
            newMember,
          ],
          createdAt: DateTime.now(),
          pendingSync: true,
        );
      }

      await _save(joinedWorkspace);
      await CloudSyncEngine.instance.publishWorkspace(joinedWorkspace);
      await CloudSyncEngine.instance.pullLatest(joinedWorkspace.id);

      SyncService.instance.enqueue(SyncQueueItem(
        id: IdGenerator.recordId(),
        resourceType: 'workspace_join',
        resourceId: joinedWorkspace.id,
        operation: SyncOperation.create,
        payload: joinedWorkspace.toJson(),
        queuedAt: DateTime.now(),
      ));
      unawaited(SyncService.instance.trySyncNow());

      return Ok(joinReq);
    } catch (e) {
      return Err('Could not join workspace with code "$invitationCodeOrHostEmail"', e);
    }
  }

  Future<void> _save(Workspace workspace) async {
    await HiveBoxes.workspaceBox.put(
      _activeWorkspaceKey,
      jsonEncode(workspace.toJson()),
    );
  }

  Future<void> updateWorkspace(Workspace workspace) async {
    await _save(workspace);
    SyncService.instance.enqueue(SyncQueueItem(
      id: IdGenerator.recordId(),
      resourceType: 'workspace',
      resourceId: workspace.id,
      operation: SyncOperation.update,
      payload: workspace.toJson(),
      queuedAt: DateTime.now(),
    ));
    unawaited(SyncService.instance.trySyncNow());
  }
}

void unawaited(Future<void> future) {}
