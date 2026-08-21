import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/database/hive_boxes.dart';
import '../../../../core/services/auth_service.dart';
import '../../../onboarding/application/workspace_providers.dart';

final darkModeProvider = StateProvider<bool?>((ref) => null);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspace = ref.watch(workspaceProvider);
    final darkMode = ref.watch(darkModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          if (workspace != null) ...[
            ListTile(
              leading: const Icon(Icons.groups_outlined),
              title: Text(workspace.name),
              subtitle: Text('Invitation Code: ${workspace.invitationCode}'),
            ),
            const Divider(),
          ],
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark Theme'),
            value: darkMode ?? (Theme.of(context).brightness == Brightness.dark),
            onChanged: (v) => ref.read(darkModeProvider.notifier).state = v,
          ),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('Security & PIN'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/auth/pin-setup'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout / Switch Workspace',
                style: TextStyle(color: Colors.red)),
            onTap: () async {
              await HiveBoxes.workspaceBox.delete('active_workspace');
              ref.read(workspaceProvider.notifier).refresh();
              if (context.mounted) context.go('/');
            },
          ),
        ],
      ),
    );
  }
}
