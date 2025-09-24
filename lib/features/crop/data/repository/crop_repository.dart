import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/crop_model.dart';

class CropRepository {
  final String baseUrl = "http://192.168.1.10:5001/api"; // Physical Android Device
      //"http://10.0.2.2:5001/api"; // Android emulator local

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    print("Token: $token"); // debug
    return token;
  }

  Future<List<Crop>> fetchCrops() async {
    final token = await _getToken();
    final response = await http.get(
      Uri.parse("$baseUrl/crops"), // no farmId
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Crop.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load crops");
    }
  }

  Future<Crop> addCrop(Crop crop) async {
    final token = await _getToken();
    final response = await http.post(
      Uri.parse("$baseUrl/crops"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token", // include token
      },
      body: jsonEncode(crop.toJson()),
    );

    if (response.statusCode == 201) {
      return Crop.fromJson(jsonDecode(response.body));
    } else {
      print(
        "Add crop failed. Status: ${response.statusCode}, Body: ${response.body}",
      );
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Failed to add crop');
    }
  }

  Future<Crop> updateCrop(String id, Map<String, dynamic> updates) async {
    final token = await _getToken();
    final response = await http.put(
      Uri.parse("$baseUrl/crops/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token", // include token
      },
      body: jsonEncode(updates),
    );

    if (response.statusCode == 200) {
      return Crop.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to update crop");
    }
  }

  Future<void> deleteCrop(String id) async {
    final token = await _getToken();
    final response = await http.delete(
      Uri.parse("$baseUrl/crops/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to delete crop. Status: ${response.statusCode}, Body: ${response.body}",
      );
    }
  }
}
