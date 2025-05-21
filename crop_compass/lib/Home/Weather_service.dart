// lib/weather_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:string_similarity/string_similarity.dart';

// lib/weather_service.dart
class WeatherService {
  final String apiKey = '5b85eed42071dc9245fceb2e397a8ea1';
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  // Fetch weather by city name (modified to remove longitude)
  Future<Map<String, dynamic>> getWeather(String city) async {
    final url = Uri.parse('$baseUrl?q=$city&appid=$apiKey&units=metric');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  // Fetch weather by latitude and longitude
  Future<Map<String, dynamic>> getWeatherByCoordinates(
      double latitude, double longitude) async {
    final url = Uri.parse('$baseUrl?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load weather data by coordinates');
    }
  }
  // Fetch city suggestions based on partial input (for India only)


Future<List<String>> getCitySuggestions(String query) async {
  final url = Uri.parse(
      'http://api.openweathermap.org/geo/1.0/direct?q=$query,IN&appid=$apiKey');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    final cityNames = data.map((city) => city['name'] as String).toList();

    // Fuzzy match the city names to the query
    return cityNames
        .where((city) => StringSimilarity.compareTwoStrings(city, query) > 0.3)
        .toList();
  } else {
    throw Exception('Failed to fetch city suggestions');
  }
}




}
  