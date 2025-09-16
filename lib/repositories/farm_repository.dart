import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/farm_model.dart';

class FarmRepository {
  final String baseUrl = "http://192.168.1.2:5001/api/farms";

  Future<List<Farm>> fetchFarms() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token"); // get stored token

    if (token == null) {
      throw Exception("No token found. Please login again.");
    }

    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $token", // send token
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((e) => Farm.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load farms: ${response.statusCode}");
    }
  }
}
