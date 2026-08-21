import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/cloud_sync_engine.dart';
import '../data/workspace_repository.dart';
import '../domain/workspace.dart';

final workspaceRepositoryProvider =
    Provider<WorkspaceRepository>((ref) => WorkspaceRepository());

class WorkspaceNotifier extends StateNotifier<Workspace?> {
  WorkspaceNotifier(this._repo) : super(_repo.getActiveWorkspace()) {
    _syncSub = CloudSyncEngine.instance.onSyncUpdate.listen((_) {
      refresh();
    });
  }

  final WorkspaceRepository _repo;
  StreamSubscription? _syncSub;

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
  }

  Future<bool> createWorkspace({
    required String name,
    required List<WorkspaceMember> members,
  }) async {
    final result =
        await _repo.createWorkspace(name: name, members: members);
    bool success = false;
    result.when(
      ok: (workspace) {
        state = workspace;
        success = true;
      },
      error: (_, __) {
        success = false;
      },
    );
    return success;
  }

  void refresh() {
    state = _repo.getActiveWorkspace();
  }
}

final workspaceProvider =
    StateNotifierProvider<WorkspaceNotifier, Workspace?>((ref) {
  return WorkspaceNotifier(ref.watch(workspaceRepositoryProvider));
});

final currentMemberIdProvider = Provider<String?>((ref) {
  final workspace = ref.watch(workspaceProvider);
  return workspace?.hostMemberId;
});
