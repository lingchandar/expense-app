import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../onboarding/application/workspace_providers.dart';
import '../../application/expense_providers.dart';
import '../../domain/expense.dart';
import '../widgets/receipt_picker_sheet.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _category = AppConstants.defaultCategories.first;
  String? _paidByMemberId;
  DateTime _date = DateTime.now();
  final Set<String> _sharedWith = {};
  File? _receiptFile;
  bool _hasPromptedForReceipt = false;
  bool _isSaving = false;

  Future<void> _maybePromptReceipt() async {
    if (_hasPromptedForReceipt) return;
    if ((double.tryParse(_amountController.text) ?? 0) <= 0) return;
    _hasPromptedForReceipt = true;
    final file = await showReceiptPickerSheet(context);
    if (mounted) setState(() => _receiptFile = file);
  }

  Future<void> _save() async {
    final workspace = ref.read(workspaceProvider);
    if (workspace == null || _paidByMemberId == null) return;
    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) return;

    setState(() => _isSaving = true);
    final expense = Expense(
      id: IdGenerator.recordId(),
      workspaceId: workspace.id,
      amount: amount,
      category: _category,
      date: _date,
      paidByMemberId: _paidByMemberId!,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      sharedWithMemberIds: _sharedWith.toList(),
      createdAt: DateTime.now(),
    );

    await ref
        .read(expenseListProvider.notifier)
        .addExpense(expense, receiptFile: _receiptFile);

    if (mounted) {
      setState(() => _isSaving = false);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final workspace = ref.watch(workspaceProvider);
    final members = workspace?.members ?? [];
    _paidByMemberId ??= members.isNotEmpty ? members.first.id : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: Theme.of(context).textTheme.headlineSmall,
            decoration: const InputDecoration(
              prefixText: '₹ ',
              labelText: 'Amount',
            ),
            onChanged: (_) => _maybePromptReceipt(),
            onEditingComplete: _maybePromptReceipt,
          ),
          if (_receiptFile != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(_receiptFile!,
                      width: 56, height: 56, fit: BoxFit.cover),
                ),
                const SizedBox(width: 12),
                const Text('Receipt attached'),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _receiptFile = null),
                ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: AppConstants.defaultCategories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) => setState(() => _category = v!),
          ),
          const SizedBox(height: 16),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Date & Time'),
            subtitle: Text('${_date.toLocal()}'.split('.').first),
            trailing: const Icon(Icons.edit_calendar_outlined),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (picked == null || !context.mounted) return;
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.fromDateTime(_date),
              );
              setState(() => _date = DateTime(picked.year, picked.month,
                  picked.day, time?.hour ?? 0, time?.minute ?? 0));
            },
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _paidByMemberId,
            decoration: const InputDecoration(labelText: 'Paid By'),
            items: members
                .map((m) => DropdownMenuItem(value: m.id, child: Text(m.name)))
                .toList(),
            onChanged: (v) => setState(() => _paidByMemberId = v),
          ),
          const SizedBox(height: 16),
          Text('Shared Between', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: members.map((m) {
              final selected = _sharedWith.contains(m.id);
              return FilterChip(
                label: Text(m.name),
                selected: selected,
                onSelected: (v) => setState(
                    () => v ? _sharedWith.add(m.id) : _sharedWith.remove(m.id)),
              );
            }).toList(),
          ),
          if (_sharedWith.isNotEmpty &&
              (double.tryParse(_amountController.text) ?? 0) > 0) ...[
            const SizedBox(height: 8),
            Text(
              'Each share: ₹${((double.tryParse(_amountController.text) ?? 0) / _sharedWith.length).toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Description (optional)'),
            maxLines: 2,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _isSaving ? null : _save,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: _isSaving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Save Expense'),
          ),
        ],
      ),
    );
  }
}
