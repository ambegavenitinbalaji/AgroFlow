import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../model/expense_model.dart';

class ExpenseRepository {
  final String baseUrl = "http://192.168.1.10:5001/api/expenses"; // Physical Android Device
      //"http://10.0.2.2:5001/api/expenses"; // Android Emulator

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  Future<List<Expense>> fetchExpenses() async {
    final token = await _getToken();
    final response = await http.get(
        Uri.parse("$baseUrl/all"),
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Expense.fromJson(e)).toList();
    } else {
      print(
        "❌ Fetch expenses failed. Status: ${response.statusCode}, Body: ${response.body}",
      );
      throw Exception("Failed to fetch expenses");
    }
  }

  Future<Expense> addExpense(Expense expense) async {
    final token = await _getToken();

    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
      body: jsonEncode(expense.toJson()),
    );

    if (response.statusCode == 201) {
      return Expense.fromJson(jsonDecode(response.body));
    } else {
      print(
        "❌ Add expense failed. Status: ${response.statusCode}, Body: ${response.body}",
      );
      throw Exception("Failed to add expense");
    }
  }

  Future<Expense> updateExpense(String id, Expense expense) async {
    final token = await _getToken();

    final response = await http.put(
      Uri.parse("$baseUrl/update/$id"),
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
      body: jsonEncode(expense.toJson()),
    );

    if (response.statusCode == 200) {
      return Expense.fromJson(jsonDecode(response.body));
    } else {
      print(
        "❌ Update expense failed. Status: ${response.statusCode}, Body: ${response.body}",
      );
      throw Exception("Failed to update expense");
    }
  }

  Future<void> deleteExpense(String id) async {
    final token = await _getToken();

    final response = await http.delete(
      Uri.parse("$baseUrl/delete/$id"),
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to delete expense");
    }
  }

}
