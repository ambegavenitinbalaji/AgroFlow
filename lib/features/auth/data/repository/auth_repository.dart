// lib/features/auth/repository/auth_repository.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/user_model.dart';

class AuthRepository {
  final String baseUrl =  "http://192.168.1.10:5001/api/auth"; // Physical Android Device
      //"http://10.0.2.2:5001/api/auth";

  Future<User> signup(String name, String email, String password, String mobile) async {
    final response = await http.post(
      Uri.parse("$baseUrl/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "password": password, "mobile": mobile,}),
    );

    if (response.statusCode == 201) {
      final user = User.fromJson(jsonDecode(response.body));
      await _saveUser(user);
      return user;
    } else {
      print("Signup failed: ${response.body}");
      throw Exception("Failed to signup");
    }
  }

  Future<User> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    Future<void> _saveUser(User user) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("id", user.id);
      await prefs.setString("name", user.name);
      await prefs.setString("email", user.email);
      await prefs.setString("token", user.token);
    }

    if (response.statusCode == 200) {
      final user = User.fromJson(jsonDecode(response.body));
      await _saveUser(user);
      return user;
    } else {
      throw Exception("Failed to login: ${response.body}");
    }
  }

  // Save token & user data
  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("user", jsonEncode({
      "id": user.id,
      "name": user.name,
      "email": user.email,
      "token": user.token,
    }));
  }

  // Logout (clear storage)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("user");
  }
}
