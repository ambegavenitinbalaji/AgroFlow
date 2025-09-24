import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/task_model.dart';

class TaskRepository {
  final String baseUrl = "http://192.168.1.10:5001/api/tasks";

  // Get logged-in user token
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // Fetch all tasks
  Future<List<Task>> fetchTasks() async {
    final token = await _getToken();
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/"),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((task) => Task.fromJson(task)).toList();
      } else {
        print("❌ Fetch tasks failed. Status: ${response.statusCode}, Body: ${response.body}");
        throw Exception("Failed to load tasks. Status: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Exception in fetchTasks: $e");
      rethrow;
    }
  }

  // Add a new task
  Future<Task> addTask(Task task) async {
    final token = await _getToken();
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/addtask"),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
        body: jsonEncode(task.toJson()),
      );

      if (response.statusCode == 201) {
        return Task.fromJson(jsonDecode(response.body));
      } else {
        print("❌ Add task failed. Status: ${response.statusCode}, Body: ${response.body}");
        throw Exception("Failed to add task. Status: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Exception in addTask: $e");
      rethrow;
    }
  }

  // Update existing task
  Future<Task> updateTask(String id, Task task) async {
    final token = await _getToken();
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/updatetask/$id"),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
        body: jsonEncode(task.toJson()),
      );

      if (response.statusCode == 200) {
        return Task.fromJson(jsonDecode(response.body));
      } else {
        print("❌ Update task failed. Status: ${response.statusCode}, Body: ${response.body}");
        throw Exception("Failed to update task. Status: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Exception in updateTask: $e");
      rethrow;
    }
  }

  // Delete task
  Future<void> deleteTask(String id) async {
    final token = await _getToken();
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/deletetask/$id"),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode != 200) {
        print("❌ Delete task failed. Status: ${response.statusCode}, Body: ${response.body}");
        throw Exception("Failed to delete task. Status: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Exception in deleteTask: $e");
      rethrow;
    }
  }
}
