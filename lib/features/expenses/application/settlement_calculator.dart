import '../domain/expense.dart';
import '../domain/settlement.dart';

class SettlementCalculator {
  const SettlementCalculator();

  List<MemberBalance> computeBalances({
    required List<String> memberIds,
    required List<Expense> expenses,
  }) {
    final paid = {for (final id in memberIds) id: 0.0};
    final owed = {for (final id in memberIds) id: 0.0};

    for (final expense in expenses) {
      paid.update(
        expense.paidByMemberId,
        (v) => v + expense.amount,
        ifAbsent: () => expense.amount,
      );

      for (final entry in expense.perMemberShare.entries) {
        owed.update(entry.key, (v) => v + entry.value,
            ifAbsent: () => entry.value);
      }
    }

    return memberIds.map((id) {
      final totalPaid = paid[id] ?? 0.0;
      final totalOwed = owed[id] ?? 0.0;
      return MemberBalance(
        memberId: id,
        totalPaid: _round(totalPaid),
        totalOwed: _round(totalOwed),
        netBalance: _round(totalPaid - totalOwed),
      );
    }).toList();
  }

  List<SettlementTransfer> simplifyDebts(List<MemberBalance> balances) {
    final creditors = <MapEntry<String, double>>[];
    final debtors = <MapEntry<String, double>>[];

    for (final b in balances) {
      if (b.netBalance > 0.01) {
        creditors.add(MapEntry(b.memberId, b.netBalance));
      } else if (b.netBalance < -0.01) {
        debtors.add(MapEntry(b.memberId, -b.netBalance));
      }
    }

    creditors.sort((a, b) => b.value.compareTo(a.value));
    debtors.sort((a, b) => b.value.compareTo(a.value));

    final transfers = <SettlementTransfer>[];
    var ci = 0, di = 0;
    var creditorsMut = List.of(creditors);
    var debtorsMut = List.of(debtors);

    while (ci < creditorsMut.length && di < debtorsMut.length) {
      final creditor = creditorsMut[ci];
      final debtor = debtorsMut[di];
      final settledAmount =
          creditor.value < debtor.value ? creditor.value : debtor.value;

      if (settledAmount > 0.01) {
        transfers.add(SettlementTransfer(
          fromMemberId: debtor.key,
          toMemberId: creditor.key,
          amount: _round(settledAmount),
        ));
      }

      final remainingCreditor = creditor.value - settledAmount;
      final remainingDebtor = debtor.value - settledAmount;
      creditorsMut[ci] = MapEntry(creditor.key, remainingCreditor);
      debtorsMut[di] = MapEntry(debtor.key, remainingDebtor);

      if (remainingCreditor <= 0.01) ci++;
      if (remainingDebtor <= 0.01) di++;
    }

    return transfers;
  }

  SettlementSummary buildSummary({
    required String workspaceId,
    required List<String> memberIds,
    required List<Expense> expenses,
    required DateTime periodStart,
    required DateTime periodEnd,
  }) {
    final periodExpenses = expenses
        .where((e) =>
            !e.date.isBefore(periodStart) && e.date.isBefore(periodEnd))
        .toList();
    final balances =
        computeBalances(memberIds: memberIds, expenses: periodExpenses);
    final transfers = simplifyDebts(balances);
    return SettlementSummary(
      workspaceId: workspaceId,
      periodStart: periodStart,
      periodEnd: periodEnd,
      balances: balances,
      transfers: transfers,
    );
  }

  double _round(double v) => (v * 100).round() / 100;
}
