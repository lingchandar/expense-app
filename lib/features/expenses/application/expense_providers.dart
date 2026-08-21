import 'dart:async';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/cloud_sync_engine.dart';
import '../../onboarding/application/workspace_providers.dart';
import '../data/expense_repository.dart';
import '../domain/expense.dart';
import 'settlement_calculator.dart';
import '../domain/settlement.dart';

final expenseRepositoryProvider =
    Provider<ExpenseRepository>((ref) => ExpenseRepository());

final settlementCalculatorProvider =
    Provider<SettlementCalculator>((ref) => const SettlementCalculator());

class ExpenseListNotifier extends StateNotifier<AsyncValue<List<Expense>>> {
  ExpenseListNotifier(this._repo, this._workspaceId)
      : super(const AsyncValue.loading()) {
    if (_workspaceId != null) {
      _load();
      _syncSub = CloudSyncEngine.instance.onSyncUpdate.listen((wsId) {
        if (wsId == _workspaceId || wsId.isEmpty) {
          _load();
        }
      });
    }
  }

  final ExpenseRepository _repo;
  final String? _workspaceId;
  StreamSubscription? _syncSub;

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final expenses = await _repo.getExpensesForWorkspace(_workspaceId!);
      state = AsyncValue.data(expenses);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addExpense(Expense expense, {File? receiptFile}) async {
    final result =
        await _repo.addExpense(expense: expense, receiptFile: receiptFile);
    result.when(
      ok: (_) => _load(),
      error: (msg, _) => state = AsyncValue.error(msg, StackTrace.current),
    );
  }

  Future<void> deleteExpense(String id) async {
    await _repo.deleteExpense(id);
    _load();
  }

  void refresh() => _load();
}

final expenseListProvider =
    StateNotifierProvider<ExpenseListNotifier, AsyncValue<List<Expense>>>(
        (ref) {
  final workspace = ref.watch(workspaceProvider);
  return ExpenseListNotifier(
      ref.watch(expenseRepositoryProvider), workspace?.id);
});

final todaysExpensesProvider = Provider<List<Expense>>((ref) {
  final now = DateTime.now();
  final expenses = ref.watch(expenseListProvider).value ?? [];
  return expenses
      .where((e) =>
          e.date.year == now.year &&
          e.date.month == now.month &&
          e.date.day == now.day)
      .toList();
});

final currentSettlementProvider = Provider<SettlementSummary?>((ref) {
  final workspace = ref.watch(workspaceProvider);
  final expenses = ref.watch(expenseListProvider).value;
  if (workspace == null || expenses == null) return null;

  final now = DateTime.now();
  final periodStart = DateTime(now.year, now.month, 1);
  final periodEnd = DateTime(now.year, now.month + 1, 1);

  return ref.watch(settlementCalculatorProvider).buildSummary(
        workspaceId: workspace.id,
        memberIds: workspace.members.map((m) => m.id).toList(),
        expenses: expenses,
        periodStart: periodStart,
        periodEnd: periodEnd,
      );
});
