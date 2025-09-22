import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/expense_bloc.dart';
import '../../bloc/expense_event.dart';
import '../../data/model/expense_model.dart';

class AddExpensePage extends StatefulWidget {
  final Expense? expense; // ✅ optional for editing

  const AddExpensePage({Key? key, this.expense}) : super(key: key);

  @override
  _AddExpensePageState createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _categoryController;
  late TextEditingController _descriptionController;
  late TextEditingController _amountController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();

    // ✅ Initialize controllers with pre-filled values if editing
    _categoryController =
        TextEditingController(text: widget.expense?.category ?? "");
    _descriptionController =
        TextEditingController(text: widget.expense?.description ?? "");
    _amountController = TextEditingController(
        text: widget.expense != null ? widget.expense!.amount.toString() : "");
    _selectedDate = widget.expense?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final newExpense = Expense(
        id: widget.expense?.id ?? "", // keep id if editing
        category: _categoryController.text,
        description: _descriptionController.text,
        amount: double.tryParse(_amountController.text) ?? 0.0,
        date: _selectedDate,
      );

      if (widget.expense == null) {
        // ✅ Add new
        context.read<ExpenseBloc>().add(AddExpense(newExpense));
      } else {
        // ✅ Update existing
        context.read<ExpenseBloc>().add(UpdateExpense(newExpense.id, newExpense));
      }
    }
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.expense != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Expense" : "Add Expense"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: "Category"),
                validator: (value) =>
                value!.isEmpty ? "Enter a category" : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: "Amount (₹)"),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Enter amount" : null,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _pickDate,
                    child: const Text("Pick Date"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: Text(isEditing ? "Update Expense" : "Save Expense"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
