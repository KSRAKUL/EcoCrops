import 'dart:convert';

import 'package:crop_compass/data/content/district_climates.dart';
import 'package:crop_compass/data/content/quiz_questions.dart';
import 'package:crop_compass/data/models/season.dart';
import 'package:crop_compass/data/models/weather_report.dart';
import 'package:crop_compass/data/repositories/district_repository.dart';
import 'package:crop_compass/data/repositories/quiz_score_repository.dart';
import 'package:crop_compass/data/services/weather_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _body = jsonEncode({
  'name': 'Ooty',
  'main': {'temp': 14.6, 'feels_like': 14.2, 'humidity': 90, 'pressure': 1015},
  'weather': [
    {'description': 'light rain', 'icon': '10d'},
  ],
  'wind': {'speed': 5},
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('dataset covers all 38 districts in every season', () async {
    final districts = await DistrictRepository().load();
    expect(districts, hasLength(38));
    for (final district in districts) {
      expect(district.crops.keys.toSet(), Season.values.toSet());
      expect(districtClimates, contains(district.name));
    }
  });

  test('season follows the calendar', () {
    expect(Season.forDate(DateTime(2026, 7)), Season.kharif);
    expect(Season.forDate(DateTime(2026, 12)), Season.rabi);
    expect(Season.forDate(DateTime(2026, 2)), Season.rabi);
    expect(Season.forDate(DateTime(2026, 4)), Season.zaid);
  });

  test('quiz answers point at existing options', () {
    for (final q in quizQuestions) {
      expect(q.answer, inInclusiveRange(0, q.options.length - 1));
    }
  });

  test('best quiz score is never lowered', () async {
    final scores = QuizScoreRepository();
    expect(await scores.submit(8), 8);
    expect(await scores.submit(3), 8);
    expect(await scores.best(), 8);
  });

  group('WeatherService', () {
    test('looks districts up by coordinates', () async {
      late Uri requested;
      final service = WeatherService(
        apiKey: 'test',
        client: MockClient((request) async {
          requested = request.url;
          return http.Response(_body, 200);
        }),
      );
      final report = await service.fetch(' nilgiri ');
      expect(requested.scheme, 'https');
      expect(requested.queryParameters['lat'], '11.41');
      expect(requested.queryParameters, isNot(contains('q')));
      expect(report.source, WeatherSource.live);
      expect(report.place, 'Nilgiri');
    });

    test('falls back to the cached reading, then typical values', () async {
      var online = true;
      final service = WeatherService(
        apiKey: 'test',
        client: MockClient((_) async {
          if (!online) throw http.ClientException('offline');
          return http.Response(_body, 200);
        }),
      );
      await service.fetch('Nilgiri');
      online = false;
      final cached = await service.fetch('Nilgiri');
      expect(cached.source, WeatherSource.cached);
      expect(cached.temperature, 14.6);
      expect((await service.fetch('Salem')).source, WeatherSource.typical);
    });

    test('reports unknown places', () async {
      final service = WeatherService(
        apiKey: 'test',
        client: MockClient((_) async => http.Response('{}', 404)),
      );
      expect(
        () => service.fetch('Nowhere'),
        throwsA(
          isA<WeatherUnavailable>()
              .having((e) => e.message, 'message', contains('Nowhere')),
        ),
      );
    });

    test('suggests districts despite small typos', () {
      final service = WeatherService(apiKey: '');
      expect(service.suggest('madu'), contains('Madurai'));
      expect(service.suggest('tanjavur'), contains('Thanjavur'));
      expect(service.suggest('m'), isEmpty);
    });
  });
}
