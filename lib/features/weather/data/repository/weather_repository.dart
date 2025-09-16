import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/weather_model.dart';

class WeatherRepository {
  final String baseUrl = "http://192.168.1.2:5001/api/weather";

  Future<Weather> fetchWeather(double lat, double lon) async {
    final response = await http.get(Uri.parse("$baseUrl?lat=$lat&lon=$lon"));

    if (response.statusCode == 200) {
      print("WEARTHER RESPOSNE: ${response.body}");
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }
}
