import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../expenses/domain/expense.dart';

class SpendingChart extends StatelessWidget {
  const SpendingChart({super.key, required this.expenses});

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    final categoryTotals = <String, double>{};
    for (final e in expenses) {
      categoryTotals.update(e.category, (v) => v + e.amount,
          ifAbsent: () => e.amount);
    }

    if (categoryTotals.isEmpty) {
      return const SizedBox.shrink();
    }

    final scheme = Theme.of(context).colorScheme;
    final colors = [
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      scheme.error,
      scheme.primaryContainer,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Spending Trends',
                style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  sections: categoryTotals.entries.toList().asMap().entries.map((entry) {
                    final idx = entry.key;
                    final cat = entry.value;
                    return PieChartSectionData(
                      value: cat.value,
                      title: cat.key,
                      color: colors[idx % colors.length],
                      radius: 60,
                      titleStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
