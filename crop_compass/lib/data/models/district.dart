import 'season.dart';

class Crop {
  const Crop({
    required this.name,
    required this.soilType,
    required this.growTime,
    required this.costEstimate,
    required this.description,
  });

  factory Crop.fromJson(Map<String, dynamic> json) => Crop(
        name: json['name'] as String,
        soilType: json['soilType'] as String,
        growTime: json['growTime'] as String,
        costEstimate: json['costEstimation'] as String,
        description: json['description'] as String,
      );

  final String name;
  final String soilType;
  final String growTime;
  final String costEstimate;
  final String description;
}

class District {
  const District({required this.name, required this.crops});

  factory District.fromJson(Map<String, dynamic> json) => District(
        name: json['name'] as String,
        crops: {
          for (final season in json['seasons'] as List)
            Season.fromName(season['name'] as String): [
              for (final crop in season['crops'] as List)
                Crop.fromJson(crop as Map<String, dynamic>),
            ],
        },
      );

  final String name;
  final Map<Season, List<Crop>> crops;

  List<Crop> cropsIn(Season season) => crops[season] ?? const [];

  Iterable<Crop> get allCrops => crops.values.expand((c) => c);

  /// Matches either the district name or any crop grown there.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return name.toLowerCase().contains(q) ||
        allCrops.any((c) => c.name.toLowerCase().contains(q));
  }
}
