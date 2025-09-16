class Crop {
  final String id;
  final String farm;
  final String name;
  final String image;
  final DateTime sowingDate;
  final DateTime harvestingDate;
  final String notes;
  final int expectedYield;

  Crop({
    required this.id,
    required this.farm,
    required this.name,
    required this.image,
    required this.sowingDate,
    required this.harvestingDate,
    required this.notes,
    required this.expectedYield,
  });

  factory Crop.fromJson(Map<String, dynamic> json) {
    return Crop(
      id: json["_id"] ?? "",
      farm: json["farm"] ?? "",
      name: json["name"] ?? "",
      image: json["image"] ?? "",
      sowingDate: DateTime.tryParse(json["sowingDate"] ?? "") ?? DateTime.now(),
      harvestingDate: DateTime.tryParse(json["harvestingDate"] ?? "") ?? DateTime.now(),
      notes: json["notes"] ?? "",
      expectedYield: json["expectedYield"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "farm": farm,
      "name": name,
      "image": image,
      "sowingDate": sowingDate.toIso8601String(),
      "harvestingDate": harvestingDate.toIso8601String(),
      "notes": notes,
      "expectedYield": expectedYield,
    };
  }

  Crop copyWith({
    String? id,
    String? farm,
    String? name,
    String? image,
    DateTime? sowingDate,
    DateTime? harvestingDate,
    String? notes,
    int? expectedYield,
  }) {
    return Crop(
      id: id ?? this.id,
      farm: farm ?? this.farm,
      name: name ?? this.name,
      image: image ?? this.image,
      sowingDate: sowingDate ?? this.sowingDate,
      harvestingDate: harvestingDate ?? this.harvestingDate,
      notes: notes ?? this.notes,
      expectedYield: expectedYield ?? this.expectedYield,
    );
  }
}
