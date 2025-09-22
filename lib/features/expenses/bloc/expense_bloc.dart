import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/expense_model.dart';
import '../data/repository/expense_repository.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final ExpenseRepository repository;

  ExpenseBloc(this.repository) : super(ExpenseInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpense>(_onAddExpense);
    on<UpdateExpense>(_onUpdateExpense);
    on<DeleteExpense>(_onDeleteExpense);
  }

  Future<void> _onLoadExpenses(
      LoadExpenses event,
      Emitter<ExpenseState> emit,
      ) async {
    emit(ExpenseLoading());
    try {
      final expenses = await repository.fetchExpenses();
      emit(ExpenseLoaded(expenses));
    } catch (e, st) {
      debugPrint("❌ Error in LoadExpenses: $e");
      debugPrint("📌 Stack trace:\n$st");
      emit(ExpenseError("Failed to load expenses: $e"));
    }
  }

  Future<void> _onAddExpense(
      AddExpense event,
      Emitter<ExpenseState> emit,
      ) async {
    try {
      await repository.addExpense(event.expense);
      emit(ExpenseAdded());
      final expenses = await repository.fetchExpenses();
      emit(ExpenseLoaded(expenses));
    } catch (e, st) {
      debugPrint("❌ Error in AddExpense: $e");
      debugPrint("📌 Stack trace:\n$st");
      emit(ExpenseError("Failed to add expense: $e"));
    }
  }

  Future<void> _onUpdateExpense(
      UpdateExpense event,
      Emitter<ExpenseState> emit,
      ) async {
    try {
      await repository.updateExpense(event.id, event.expense);
      emit(ExpenseUpdated());
      final expenses = await repository.fetchExpenses();
      emit(ExpenseLoaded(expenses));
    } catch (e, st) {
      debugPrint("❌ Error in UpdateExpense: $e");
      debugPrint("📌 Stack trace:\n$st");
      emit(ExpenseError("Failed to update expense: $e"));
    }
  }

  Future<void> _onDeleteExpense(
      DeleteExpense event,
      Emitter<ExpenseState> emit,
      ) async {
    try {
      await repository.deleteExpense(event.id);
      emit(ExpenseDeleted());
      final expenses = await repository.fetchExpenses();
      emit(ExpenseLoaded(expenses));
    } catch (e, st) {
      debugPrint("❌ Error in DeleteExpense: $e");
      debugPrint("📌 Stack trace:\n$st");
      emit(ExpenseError("Failed to delete expense: $e"));
    }
  }
}
