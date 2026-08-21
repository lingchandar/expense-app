import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/onboarding/application/workspace_providers.dart';
import '../features/onboarding/presentation/screens/welcome_screen.dart';
import '../features/onboarding/presentation/screens/create_workspace_screen.dart';
import '../features/onboarding/presentation/screens/join_workspace_screen.dart';
import '../features/onboarding/presentation/screens/waiting_approval_screen.dart';
import '../features/auth/presentation/screens/pin_setup_screen.dart';
import '../features/auth/presentation/screens/lock_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/expenses/presentation/screens/expense_list_screen.dart';
import '../features/expenses/presentation/screens/add_expense_screen.dart';
import '../features/tasks/presentation/screens/tasks_screen.dart';
import '../features/reports/presentation/screens/reports_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../core/services/auth_service.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final workspace = ref.read(workspaceProvider);
      final goingToOnboarding = state.matchedLocation.startsWith('/onboarding');

      if (workspace == null && !goingToOnboarding && state.matchedLocation != '/') {
        return '/';
      }
      if (workspace != null && (state.matchedLocation == '/' || goingToOnboarding)) {
        final hasPin = await AuthService.instance.hasPinSet;
        return hasPin ? '/lock' : '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
      GoRoute(
        path: '/onboarding/create',
        builder: (context, state) => const CreateWorkspaceScreen(),
      ),
      GoRoute(
        path: '/onboarding/join',
        builder: (context, state) => const JoinWorkspaceScreen(),
      ),
      GoRoute(
        path: '/onboarding/waiting-approval',
        builder: (context, state) => const WaitingApprovalScreen(),
      ),
      GoRoute(
        path: '/auth/pin-setup',
        builder: (context, state) => const PinSetupScreen(),
      ),
      GoRoute(path: '/lock', builder: (context, state) => const LockScreen()),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/expenses',
        builder: (context, state) => const ExpenseListScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const AddExpenseScreen(),
          ),
        ],
      ),
      GoRoute(path: '/tasks', builder: (context, state) => const TasksScreen()),
      GoRoute(
        path: '/reports',
        builder: (context, state) => const ReportsScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});

Future<String> resolveInitialRoute() async {
  final hasPin = await AuthService.instance.hasPinSet;
  return hasPin ? '/lock' : '/dashboard';
}
