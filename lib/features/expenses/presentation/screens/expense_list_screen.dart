import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../onboarding/application/workspace_providers.dart';
import '../../application/expense_providers.dart';
import '../widgets/expense_card.dart';

class ExpenseListScreen extends ConsumerWidget {
  const ExpenseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(expenseListProvider);
    final workspace = ref.watch(workspaceProvider);
    final members = workspace?.members ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Expenses')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/expenses/add'),
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.read(expenseListProvider.notifier).refresh(),
        child: expensesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (expenses) {
            if (expenses.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(child: Text('No expenses yet. Tap + to add one.')),
                ],
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              itemCount: expenses.length,
              itemBuilder: (context, i) {
                final expense = expenses[i];
                return ExpenseCard(
                  expense: expense,
                  members: members,
                  onTap: () {},
                  onDelete: () => ref
                      .read(expenseListProvider.notifier)
                      .deleteExpense(expense.id),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
