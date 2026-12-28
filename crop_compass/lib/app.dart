import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/district_repository.dart';
import 'data/services/weather_service.dart';
import 'features/splash/splash_screen.dart';

/// Root widget. Dependencies can be replaced in tests.
class EcoCropsApp extends StatefulWidget {
  const EcoCropsApp({super.key, this.districts, this.weather});

  final DistrictRepository? districts;
  final WeatherService? weather;

  @override
  State<EcoCropsApp> createState() => _EcoCropsAppState();
}

class _EcoCropsAppState extends State<EcoCropsApp> {
  late final _districts = widget.districts ?? DistrictRepository();
  late final _weather = widget.weather ?? WeatherService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eco Crops',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: SplashScreen(districts: _districts, weather: _weather),
    );
  }
}
