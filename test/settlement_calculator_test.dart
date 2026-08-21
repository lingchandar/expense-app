import 'package:flutter_test/flutter_test.dart';
import 'package:tandem/features/expenses/application/settlement_calculator.dart';
import 'package:tandem/features/expenses/domain/expense.dart';

void main() {
  group('SettlementCalculator tests', () {
    const calculator = SettlementCalculator();

    test('Shared expense evenly split between 2 members', () {
      final now = DateTime.now();
      final expense = Expense(
        id: 'e1',
        workspaceId: 'w1',
        amount: 800.0,
        category: 'Subscriptions',
        date: now,
        paidByMemberId: 'me',
        sharedWithMemberIds: ['me', 'friend'],
        splitType: SplitType.equal,
        createdAt: now,
      );

      final balances = calculator.computeBalances(
        memberIds: ['me', 'friend'],
        expenses: [expense],
      );

      expect(balances.length, 2);

      final meBal = balances.firstWhere((b) => b.memberId == 'me');
      final friendBal = balances.firstWhere((b) => b.memberId == 'friend');

      expect(meBal.totalPaid, 800.0);
      expect(meBal.totalOwed, 400.0);
      expect(meBal.netBalance, 400.0);

      expect(friendBal.totalPaid, 0.0);
      expect(friendBal.totalOwed, 400.0);
      expect(friendBal.netBalance, -400.0);

      final transfers = calculator.simplifyDebts(balances);
      expect(transfers.length, 1);
      expect(transfers.first.fromMemberId, 'friend');
      expect(transfers.first.toMemberId, 'me');
      expect(transfers.first.amount, 400.0);
    });
  });
}
