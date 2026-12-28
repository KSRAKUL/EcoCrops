/// Where a [WeatherReport] came from, so the UI never presents an
/// estimate as a live reading.
enum WeatherSource { live, cached, typical }

class WeatherReport {
  const WeatherReport({
    required this.place,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.iconCode,
    required this.source,
    this.fetchedAt,
  });

  /// Parses an OpenWeatherMap "current weather" response.
  factory WeatherReport.fromApi(
    Map<String, dynamic> json, {
    required String place,
    required WeatherSource source,
    required DateTime fetchedAt,
  }) {
    final main = json['main'] as Map<String, dynamic>;
    final condition = (json['weather'] as List).first as Map<String, dynamic>;
    return WeatherReport(
      place: place,
      temperature: (main['temp'] as num).toDouble(),
      humidity: (main['humidity'] as num).round(),
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      description: condition['description'] as String,
      iconCode: condition['icon'] as String,
      source: source,
      fetchedAt: fetchedAt,
    );
  }

  final String place;
  final double temperature;
  final int humidity;

  /// Metres per second.
  final double windSpeed;
  final String description;

  /// OpenWeatherMap icon code, for example `10d`.
  final String iconCode;
  final WeatherSource source;
  final DateTime? fetchedAt;
}
