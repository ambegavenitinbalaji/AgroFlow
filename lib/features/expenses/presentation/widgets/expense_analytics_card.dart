import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../data/model/expense_model.dart';

class ExpenseAnalyticsCard extends StatelessWidget {
  final List<Expense> expenses;

  ExpenseAnalyticsCard({super.key, required this.expenses});

  // ✅ Define colors
  final Map<String, Color> categoryColors = {
    "fertilizer": Colors.green,
    "seeds": Colors.orange,
    "labor": Colors.blue,
    "equipment": Colors.purple,
    "other": Colors.grey,
  };

  @override
  Widget build(BuildContext context) {
    // ✅ Aggregate expenses
    final Map<String, double> expenseMap = {};
    for (var exp in expenses) {
      final key = exp.category.toLowerCase();
      expenseMap[key] = (expenseMap[key] ?? 0) + exp.amount;
    }

    final total = expenseMap.values.fold(0.0, (a, b) => a + b);

    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Expense Analytics",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizedBox(
                  height: 180,
                  width: 180,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          sections: expenseMap.entries.map((entry) {
                            final color = categoryColors[entry.key] ?? categoryColors["other"]!;
                            return PieChartSectionData(
                              value: entry.value,
                              title: "",
                              radius: 40,
                              color: color,
                            );
                          }).toList(),
                          sectionsSpace: 2,
                          centerSpaceRadius: 50,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text("Total", style: TextStyle(fontSize: 14, color: Colors.black54)),
                          Text(
                            "₹${total.toStringAsFixed(0)}",
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: expenseMap.entries.map((entry) {
                      final color = categoryColors[entry.key] ?? categoryColors["other"]!;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            CircleAvatar(radius: 6, backgroundColor: color),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w500)),
                            ),
                            Text("₹${entry.value.toStringAsFixed(0)}",
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
