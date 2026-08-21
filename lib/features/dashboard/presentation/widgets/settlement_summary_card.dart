import 'package:flutter/material.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../expenses/domain/settlement.dart';
import '../../../onboarding/domain/workspace.dart';

class SettlementSummaryCard extends StatelessWidget {
  const SettlementSummaryCard({
    super.key,
    required this.summary,
    required this.members,
  });

  final SettlementSummary? summary;
  final List<WorkspaceMember> members;

  String _memberName(String id) =>
      members.firstWhere((m) => m.id == id,
          orElse: () => WorkspaceMember(id: id, name: 'Member', role: MemberRole.member)).name;

  @override
  Widget build(BuildContext context) {
    if (summary == null || summary!.transfers.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Settlement Balance',
                  style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              const Text('Everyone is all settled up! No pending debts.'),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settlement Balance',
                style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 12),
            ...summary!.transfers.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.swap_horiz, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${_memberName(t.fromMemberId)} owes ${_memberName(t.toMemberId)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      formatCurrency(t.amount),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
