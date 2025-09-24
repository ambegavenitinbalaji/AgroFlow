import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_farm_mgmt/features/expenses/presentation/pages/update_expense_page.dart';

import '../../bloc/expense_bloc.dart';
import '../../bloc/expense_event.dart';
import '../../data/model/expense_model.dart';
import '../pages/add_expense_page.dart';

class ExpenseItem extends StatelessWidget {
  final Expense exp;
  ExpenseItem({super.key, required this.exp});

  final Map<String, Color> categoryColors = {
    "fertilizer": Colors.green,
    "seeds": Colors.orange,
    "labor": Colors.blue,
    "equipment": Colors.purple,
    "other": Colors.grey,
  };

  @override
  Widget build(BuildContext context) {
    final color = categoryColors[exp.category.toLowerCase()] ?? categoryColors["other"]!;
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: const Icon(Icons.money, color: Colors.white, size: 18),
        ),
        title: Text("${exp.category} - ₹${exp.amount}", style: TextStyle(fontSize: 14),),
        subtitle: Text(exp.description),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("${exp.date.day}/${exp.date.month}/${exp.date.year}"),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == "edit") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<ExpenseBloc>(),
                        child: UpdateExpensePage(expense: exp)
                      ),
                    ),
                  );
                } else if (value == "delete") {
                  context.read<ExpenseBloc>().add(DeleteExpense(exp.id));
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: "edit",
                  child: Row(children: [Icon(Icons.edit, size: 18), SizedBox(width: 8), Text("Edit")]),
                ),
                const PopupMenuItem(
                  value: "delete",
                  child: Row(children: [Icon(Icons.delete, size: 18, color: Colors.red), SizedBox(width: 8), Text("Delete")]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
