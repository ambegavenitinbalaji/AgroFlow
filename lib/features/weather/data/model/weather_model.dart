class Weather {
  final String city;
  final double temperature;
  final int humidity;
  final String description;
  final String icon;

  Weather({
    required this.city,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['city'],
      temperature: (json['temperature'] as num).toDouble(),
      humidity: json['humidity'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}
