import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/sync_service.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../expenses/application/expense_providers.dart';
import '../../../onboarding/application/workspace_providers.dart';
import '../../../tasks/application/task_providers.dart';
import '../widgets/summary_card.dart';
import '../widgets/spending_chart.dart';
import '../widgets/settlement_summary_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspace = ref.watch(workspaceProvider);
    final expensesAsync = ref.watch(expenseListProvider);
    final todaysExpenses = ref.watch(todaysExpensesProvider);
    final pendingTasks = ref.watch(pendingTasksProvider);
    final completedTasks = ref.watch(completedTasksProvider);
    final productivityScore = ref.watch(productivityScoreProvider);
    final settlement = ref.watch(currentSettlementProvider);

    final allExpenses = expensesAsync.value ?? [];
    final monthlyTotal = allExpenses
        .where((e) =>
            e.date.month == DateTime.now().month &&
            e.date.year == DateTime.now().year)
        .fold<double>(0, (sum, e) => sum + e.amount);
    final todaysTotal =
        todaysExpenses.fold<double>(0, (sum, e) => sum + e.amount);

    return Scaffold(
      appBar: AppBar(
        title: Text(workspace?.name ?? 'Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(expenseListProvider.notifier).refresh();
          await SyncService.instance.trySyncNow();
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            _SyncStatusBanner(),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                SummaryCard(
                  label: "Today's Expenses",
                  value: formatCurrency(todaysTotal),
                  icon: Icons.today_outlined,
                ),
                SummaryCard(
                  label: 'Monthly Spending',
                  value: formatCurrency(monthlyTotal),
                  icon: Icons.calendar_month_outlined,
                ),
                SummaryCard(
                  label: 'Pending Tasks',
                  value: '${pendingTasks.length}',
                  icon: Icons.pending_actions_outlined,
                ),
                SummaryCard(
                  label: 'Productivity Score',
                  value: '$productivityScore%',
                  icon: Icons.trending_up_rounded,
                  color: Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SpendingChart(expenses: allExpenses),
            const SizedBox(height: 16),
            SettlementSummaryCard(
              summary: settlement,
              members: workspace?.members ?? [],
            ),
            const SizedBox(height: 16),
            Text('Recent Activity', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            if (allExpenses.isEmpty && completedTasks.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No activity yet — add an expense or task to get started.'),
                ),
              )
            else
              ...allExpenses.take(5).map((e) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.receipt_long_outlined),
                      title: Text(e.description?.isNotEmpty == true
                          ? e.description!
                          : e.category),
                      trailing: Text(formatCurrency(e.amount)),
                    ),
                  )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/expenses/add'),
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              context.push('/expenses');
              break;
            case 2:
              context.push('/tasks');
              break;
            case 3:
              context.push('/reports');
              break;
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined), label: 'Expenses'),
          NavigationDestination(
              icon: Icon(Icons.check_circle_outline), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), label: 'Reports'),
        ],
      ),
    );
  }
}

class _SyncStatusBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pending = SyncService.instance.pendingCount;
    if (pending == 0) {
      return Row(
        children: [
          Icon(Icons.cloud_done_outlined, size: 16, color: scheme.primary),
          const SizedBox(width: 6),
          Text('All synced', style: Theme.of(context).textTheme.bodySmall),
        ],
      );
    }
    return Row(
      children: [
        Icon(Icons.cloud_sync_outlined, size: 16, color: scheme.tertiary),
        const SizedBox(width: 6),
        Text('$pending change${pending == 1 ? '' : 's'} pending sync',
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
