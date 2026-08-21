import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:share_plus/share_plus.dart';
import '../../../onboarding/application/workspace_providers.dart';
import '../../../expenses/application/expense_providers.dart';
import '../../application/report_export_service.dart';

enum ReportPeriod { daily, weekly, monthly, yearly }

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  ReportPeriod _period = ReportPeriod.monthly;
  final _exportService = const ReportExportService();

  DateTime get _periodStart {
    final now = DateTime.now();
    switch (_period) {
      case ReportPeriod.daily:
        return DateTime(now.year, now.month, now.day);
      case ReportPeriod.weekly:
        return now.subtract(Duration(days: now.weekday - 1));
      case ReportPeriod.monthly:
        return DateTime(now.year, now.month, 1);
      case ReportPeriod.yearly:
        return DateTime(now.year, 1, 1);
    }
  }

  Future<void> _export(String format) async {
    final workspace = ref.read(workspaceProvider);
    final expenses = (ref.read(expenseListProvider).value ?? [])
        .where((e) => !e.date.isBefore(_periodStart))
        .toList();
    if (workspace == null) return;

    final fileName =
        'expense_report_${_period.name}_${DateTime.now().millisecondsSinceEpoch}';
    final file = switch (format) {
      'csv' => await _exportService.exportCsv(
          expenses: expenses, members: workspace.members, fileName: fileName),
      'xlsx' => await _exportService.exportExcel(
          expenses: expenses, members: workspace.members, fileName: fileName),
      _ => await _exportService.exportPdf(
          expenses: expenses,
          members: workspace.members,
          fileName: fileName,
          title: '${workspace.name} — ${_period.name} report'),
    };

    await Share.shareXFiles([XFile(file.path)]);
  }

  @override
  Widget build(BuildContext context) {
    final expenses = (ref.watch(expenseListProvider).value ?? [])
        .where((e) => !e.date.isBefore(_periodStart))
        .toList();

    final byCategory = <String, double>{};
    for (final e in expenses) {
      byCategory.update(e.category, (v) => v + e.amount, ifAbsent: () => e.amount);
    }
    final scheme = Theme.of(context).colorScheme;
    final colors = [
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      scheme.error,
      scheme.primaryContainer,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<ReportPeriod>(
            segments: const [
              ButtonSegment(value: ReportPeriod.daily, label: Text('Day')),
              ButtonSegment(value: ReportPeriod.weekly, label: Text('Week')),
              ButtonSegment(value: ReportPeriod.monthly, label: Text('Month')),
              ButtonSegment(value: ReportPeriod.yearly, label: Text('Year')),
            ],
            selected: {_period},
            onSelectionChanged: (s) => setState(() => _period = s.first),
          ),
          const SizedBox(height: 20),
          if (byCategory.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: Text('No expenses in this period yet.')),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Category Breakdown',
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: PieChart(
                        PieChartData(
                          sections: byCategory.entries.toList().asMap().entries.map((e) {
                            final i = e.key;
                            final entry = e.value;
                            return PieChartSectionData(
                              value: entry.value,
                              title: entry.key,
                              color: colors[i % colors.length],
                              radius: 70,
                              titleStyle: const TextStyle(
                                  fontSize: 10, color: Colors.white),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text('Export', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: expenses.isEmpty ? null : () => _export('pdf'),
                  child: const Text('PDF'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: expenses.isEmpty ? null : () => _export('xlsx'),
                  child: const Text('Excel'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: expenses.isEmpty ? null : () => _export('csv'),
                  child: const Text('CSV'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
