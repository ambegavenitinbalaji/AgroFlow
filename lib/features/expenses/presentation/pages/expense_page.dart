import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/expense_bloc.dart';
import '../../bloc/expense_state.dart';
import '../widgets/expense_analytics_card.dart';
import '../widgets/expenses_list.dart';
import 'add_expense_page.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: const Text("Expenses"),
      ),
      body: BlocConsumer<ExpenseBloc, ExpenseState>(
        listener: (context, state) {
          if (state is ExpenseError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("❌ ${state.message}")));
          } else if (state is ExpenseAdded) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("✅ Expense added")));
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          if (state is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExpenseLoaded) {
            if (state.expenses.isEmpty) {
              return const Center(child: Text("No Expenses Yet"));
            }

            return Column(
              children: [
                ExpenseAnalyticsCard(expenses: state.expenses),
                Expanded(child: ExpensesList(expenses: state.expenses)),
              ],
            );
          } else if (state is ExpenseError) {
            return Center(child: Text("❌ ${state.message}"));
          }
          return const Center(child: Text("No Expenses Yet"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<ExpenseBloc>(),
                child: const AddExpensePage(),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
