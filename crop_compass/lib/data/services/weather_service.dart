import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:string_similarity/string_similarity.dart';

import '../content/district_climates.dart';
import '../models/weather_report.dart';

/// Thrown when no reading of any kind exists for the requested place.
class WeatherUnavailable implements Exception {
  const WeatherUnavailable(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Current weather with a three-step fallback:
/// live reading, then last cached reading, then typical district values.
class WeatherService {
  WeatherService(
      {http.Client? client, String? apiKey, DateTime Function()? now})
      : _client = client ?? http.Client(),
        _apiKey = apiKey ?? const String.fromEnvironment('OPENWEATHER_API_KEY'),
        _now = now ?? DateTime.now;

  static const _timeout = Duration(seconds: 8);

  final http.Client _client;
  final String _apiKey;
  final DateTime Function() _now;

  Future<WeatherReport> fetch(String input) async {
    final query = input.trim();
    final district = _districtNamed(query);
    final place = district ?? query;
    var notFound = false;

    if (_apiKey.isNotEmpty) {
      try {
        final response =
            await _client.get(_uriFor(place, district)).timeout(_timeout);
        if (response.statusCode == 200) {
          final json = jsonDecode(response.body) as Map<String, dynamic>;
          final report = WeatherReport.fromApi(
            json,
            place: district ?? json['name'] as String,
            source: WeatherSource.live,
            fetchedAt: _now(),
          );
          await _cache(place, json);
          return report;
        }
        notFound = response.statusCode == 404;
      } catch (_) {
        // Offline, timed out or malformed response: use the fallbacks below.
      }
    }

    final fallback = await _cached(place) ?? _typical(district);
    if (fallback != null) return fallback;

    throw WeatherUnavailable(
      notFound
          ? 'No place called "$query" was found. Check the spelling.'
          : 'Weather for "$query" is not available right now. '
              'Tamil Nadu districts also work offline.',
    );
  }

  /// District names matching [input], tolerant of small spelling mistakes.
  List<String> suggest(String input) {
    final query = input.trim().toLowerCase();
    if (query.length < 2) return const [];
    return [
      for (final name in districtClimates.keys)
        if (name.toLowerCase().contains(query) ||
            name.toLowerCase().similarityTo(query) > 0.4)
          name,
    ];
  }

  String? _districtNamed(String query) {
    for (final name in districtClimates.keys) {
      if (name.toLowerCase() == query.toLowerCase()) return name;
    }
    return null;
  }

  Uri _uriFor(String place, String? district) {
    final climate = districtClimates[district];
    return Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      if (climate != null) ...{
        'lat': '${climate.latitude}',
        'lon': '${climate.longitude}',
      } else
        'q': '$place,IN',
      'units': 'metric',
      'appid': _apiKey,
    });
  }

  String _cacheKey(String place) => 'weather_report_${place.toLowerCase()}';

  Future<void> _cache(String place, Map<String, dynamic> json) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _cacheKey(place),
      jsonEncode({'fetchedAt': _now().toIso8601String(), 'data': json}),
    );
  }

  Future<WeatherReport?> _cached(String place) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_cacheKey(place));
    if (stored == null) return null;
    final entry = jsonDecode(stored) as Map<String, dynamic>;
    return WeatherReport.fromApi(
      entry['data'] as Map<String, dynamic>,
      place: place,
      source: WeatherSource.cached,
      fetchedAt: DateTime.parse(entry['fetchedAt'] as String),
    );
  }

  WeatherReport? _typical(String? district) {
    final climate = districtClimates[district];
    if (climate == null) return null;
    return WeatherReport(
      place: district!,
      temperature: climate.temperature,
      humidity: climate.humidity,
      windSpeed: climate.windSpeed,
      description: climate.description,
      iconCode: climate.iconCode,
      source: WeatherSource.typical,
    );
  }
}
