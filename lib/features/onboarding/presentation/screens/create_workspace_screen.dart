import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/utils/id_generator.dart';
import '../../application/workspace_providers.dart';
import '../../domain/workspace.dart';

class CreateWorkspaceScreen extends ConsumerStatefulWidget {
  const CreateWorkspaceScreen({super.key});

  @override
  ConsumerState<CreateWorkspaceScreen> createState() =>
      _CreateWorkspaceScreenState();
}

class _CreateWorkspaceScreenState extends ConsumerState<CreateWorkspaceScreen> {
  final _pageController = PageController();
  final _workspaceNameController = TextEditingController();
  int _memberCount = 2;
  final List<TextEditingController> _nameControllers = [];
  final List<TextEditingController> _emailControllers = [];
  int _step = 0;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _rebuildMemberControllers();
  }

  void _rebuildMemberControllers() {
    _nameControllers
      ..clear()
      ..addAll(List.generate(_memberCount, (_) => TextEditingController()));
    _emailControllers
      ..clear()
      ..addAll(List.generate(_memberCount, (_) => TextEditingController()));
  }

  void _goToStep(int step) {
    setState(() => _step = step);
    _pageController.animateToPage(step,
        duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  Future<void> _createWorkspace() async {
    setState(() => _isSaving = true);
    final members = List.generate(_memberCount, (i) {
      final name = _nameControllers[i].text.trim();
      final email = _emailControllers[i].text.trim();
      return WorkspaceMember(
        id: IdGenerator.recordId(),
        name: name.isEmpty ? 'Member ${i + 1}' : name,
        email: email.isEmpty ? null : email,
        role: i == 0 ? MemberRole.host : MemberRole.member,
      );
    });

    final success = await ref.read(workspaceProvider.notifier).createWorkspace(
          name: _workspaceNameController.text.trim(),
          members: members,
        );

    if (!mounted) return;
    setState(() => _isSaving = false);
    if (success) {
      final hasPin = await AuthService.instance.hasPinSet;
      if (!mounted) return;
      context.go(hasPin ? '/dashboard' : '/auth/pin-setup');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not create workspace. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Workspace'),
        leading: BackButton(
          onPressed: () =>
              _step == 0 ? context.pop() : _goToStep(_step - 1),
        ),
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildNameStep(),
          _buildMemberCountStep(),
          _buildMemberDetailsStep(),
        ],
      ),
    );
  }

  Widget _buildNameStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What should we call this workspace?',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _workspaceNameController,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(hintText: 'e.g. "Home Expenses"'),
          ),
          const Spacer(),
          FilledButton(
            onPressed: _workspaceNameController.text.trim().isEmpty
                ? null
                : () => _goToStep(1),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: const Text('Next'),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberCountStep() {
    return StatefulBuilder(builder: (context, setInnerState) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('How many members will use this workspace?',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Between ${AppConstants.minWorkspaceMembers} and '
              '${AppConstants.maxWorkspaceMembers}.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  onPressed: _memberCount > AppConstants.minWorkspaceMembers
                      ? () => setInnerState(() {
                            _memberCount--;
                            _rebuildMemberControllers();
                          })
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text('$_memberCount',
                      style: Theme.of(context).textTheme.displaySmall),
                ),
                IconButton.filledTonal(
                  onPressed: _memberCount < AppConstants.maxWorkspaceMembers
                      ? () => setInnerState(() {
                            _memberCount++;
                            _rebuildMemberControllers();
                          })
                      : null,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const Spacer(),
            FilledButton(
              onPressed: () => _goToStep(2),
              style:
                  FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              child: const Text('Next'),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildMemberDetailsStep() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: _memberCount,
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i == 0 ? 'You (Host)' : 'Member ${i + 1}',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameControllers[i],
                      decoration: const InputDecoration(labelText: 'Name'),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailControllers[i],
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email (optional, for invitations)',
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: FilledButton(
            onPressed: _isSaving ? null : _createWorkspace,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: _isSaving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Create Workspace'),
          ),
        ),
      ],
    );
  }
}
