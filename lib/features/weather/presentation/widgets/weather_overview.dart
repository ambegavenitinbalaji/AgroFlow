import 'package:flutter/material.dart';

class ForecastList extends StatelessWidget {
  const ForecastList({super.key});

  @override
  Widget build(BuildContext context) {
    // Example static 7-day forecast
    final List<Map<String, dynamic>> forecast = [
      {"day": "Mon", "temp": "22°C", "icon": Icons.cloud},
      {"day": "Tue", "temp": "25°C", "icon": Icons.sunny},
      {"day": "Wed", "temp": "20°C", "icon": Icons.cloudy_snowing},
      {"day": "Thu", "temp": "23°C", "icon": Icons.sunny},
      {"day": "Fri", "temp": "21°C", "icon": Icons.water_drop},
      {"day": "Sat", "temp": "26°C", "icon": Icons.sunny},
      {"day": "Sun", "temp": "24°C", "icon": Icons.wb_cloudy},
    ];

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: forecast.length,
        itemBuilder: (context, index) {
          final item = forecast[index];
          return Container(
            width: 90,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item["icon"] as IconData,
                    size: 32, color: Colors.lightGreen),
                const SizedBox(height: 8),
                Text(item["day"] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(item["temp"] as String),
              ],
            ),
          );
        },
      ),
    );
  }
}
