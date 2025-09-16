class Farm {
  final String name;
  final String? location; // allow null
  final List<String> crops;

  Farm({
    required this.name,
    this.location,
    required this.crops,
  });

  factory Farm.fromJson(Map<String, dynamic> json) {
    return Farm(
      name: json['name'] ?? '',  // fallback empty string
      location: json['location'], // can be null
      crops: List<String>.from(json['crops'] ?? []),
    );
  }
}
