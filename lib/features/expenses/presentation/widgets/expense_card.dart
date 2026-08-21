import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/expense.dart';
import '../../../onboarding/domain/workspace.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({
    super.key,
    required this.expense,
    required this.members,
    required this.onDelete,
    required this.onTap,
  });

  final Expense expense;
  final List<WorkspaceMember> members;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  String _memberName(String id) =>
      members.firstWhere((m) => m.id == id, orElse: () => WorkspaceMember(
              id: id, name: 'Unknown', role: MemberRole.member))
          .name;

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Groceries':
        return Icons.shopping_cart_outlined;
      case 'Rent':
        return Icons.home_outlined;
      case 'Fuel':
        return Icons.local_gas_station_outlined;
      case 'Travel':
        return Icons.flight_takeoff_outlined;
      case 'Dining':
        return Icons.restaurant_outlined;
      case 'Subscriptions':
        return Icons.subscriptions_outlined;
      case 'Utilities':
        return Icons.bolt_outlined;
      case 'Entertainment':
        return Icons.movie_outlined;
      case 'Health':
        return Icons.favorite_outline;
      default:
        return Icons.receipt_long_outlined;
    }
  }

  void _showDetailDialog(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(_categoryIcon(expense.category), color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(expense.category)),
            Text(formatCurrency(expense.amount),
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (expense.description != null && expense.description!.isNotEmpty) ...[
                Text('Description', style: Theme.of(context).textTheme.labelLarge),
                Text(expense.description!),
                const SizedBox(height: 12),
              ],
              Text('Paid By', style: Theme.of(context).textTheme.labelLarge),
              Text(_memberName(expense.paidByMemberId)),
              const SizedBox(height: 12),
              if (expense.isShared) ...[
                Text('Shared Between', style: Theme.of(context).textTheme.labelLarge),
                Text(expense.sharedWithMemberIds.map(_memberName).join(', ')),
                Text(
                  'Per member share: ${formatCurrency(expense.amount / expense.sharedWithMemberIds.length)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
              ],
              Text('Date & Time', style: Theme.of(context).textTheme.labelLarge),
              Text(expense.date.toLocal().toString().split('.').first),
              if (expense.receiptLocalPath != null || expense.receiptBase64 != null) ...[
                const SizedBox(height: 16),
                Text('Attached Bill / Receipt / Ticket',
                    style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: expense.receiptLocalPath != null && File(expense.receiptLocalPath!).existsSync()
                      ? Image.file(
                          File(expense.receiptLocalPath!),
                          fit: BoxFit.cover,
                          height: 200,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) => expense.receiptBase64 != null
                              ? Image.memory(
                                  base64Decode(expense.receiptBase64!),
                                  fit: BoxFit.cover,
                                  height: 200,
                                  width: double.infinity,
                                )
                              : const Icon(Icons.receipt, size: 64),
                        )
                      : (expense.receiptBase64 != null
                          ? Image.memory(
                              base64Decode(expense.receiptBase64!),
                              fit: BoxFit.cover,
                              height: 200,
                              width: double.infinity,
                            )
                          : const Icon(Icons.receipt, size: 64)),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasReceipt = expense.receiptUrl != null ||
        expense.receiptLocalPath != null ||
        expense.receiptBase64 != null;

    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        child: ListTile(
          onTap: () {
            onTap();
            _showDetailDialog(context);
          },
          leading: CircleAvatar(
            backgroundColor: scheme.primaryContainer,
            child: Icon(_categoryIcon(expense.category),
                color: scheme.onPrimaryContainer),
          ),
          title: Text(expense.description?.isNotEmpty == true
              ? expense.description!
              : expense.category),
          subtitle: Text(
            expense.isShared
                ? 'Paid by ${_memberName(expense.paidByMemberId)} • split ${expense.sharedWithMemberIds.length} ways'
                : 'Paid by ${_memberName(expense.paidByMemberId)}',
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatCurrency(expense.amount),
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700)),
              if (hasReceipt)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.receipt_long, size: 14, color: scheme.primary),
                    const SizedBox(width: 2),
                    Text('Bill', style: TextStyle(fontSize: 10, color: scheme.primary)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
