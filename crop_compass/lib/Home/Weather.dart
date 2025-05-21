import 'package:crop_compass/Home/Weather_service.dart';
import 'package:flutter/material.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _cityController = TextEditingController();
  final _weatherService = WeatherService();
  Map<String, dynamic>? _weatherData;
  String? _errorMessage;
  bool _isLoading = false;

  // City suggestions list
  List<String> _citySuggestions = [];

  void _fetchWeather(String city) async {
    FocusScope.of(context).unfocus(); // Close keyboard
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await _weatherService.getWeather(city);
      setState(() {
        _weatherData = data;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to fetch weather. Please check the city name.';
        _weatherData = null;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _updateCitySuggestions(String query) async {
    if (query.isEmpty) return;

    try {
      final suggestions = await _weatherService.getCitySuggestions(query);
      setState(() {
        _citySuggestions = suggestions;
      });
    } catch (e) {
      setState(() {
        _citySuggestions = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        centerTitle: true,
        backgroundColor: Colors.green[700],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFb2d8b3), Color(0xFF8ccf94)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // City Input Field with Autocomplete
                // City Input Field with Autocomplete
Autocomplete<String>(
  optionsBuilder: (TextEditingValue textEditingValue) async {
    if (textEditingValue.text.isNotEmpty) {
      await _updateCitySuggestions(textEditingValue.text);
    }
    return _citySuggestions;
  },
  onSelected: (String selection) {
    _cityController.text = selection;
    _fetchWeather(selection);
  },
  fieldViewBuilder: (BuildContext context,
      TextEditingController textEditingController,
      FocusNode focusNode,
      VoidCallback onFieldSubmitted) {
    _cityController.value = textEditingController.value;
    return TextField(
      controller: textEditingController,
      focusNode: focusNode,
      decoration: InputDecoration(
        labelText: 'Enter City Name',
        labelStyle:
            const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
    );
  },
),

                const SizedBox(height: 20),

                // Get Weather Button
                ElevatedButton(
                  onPressed: () => _fetchWeather(_cityController.text),
                  style: ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Get Weather'),
                ),
                const SizedBox(height: 20),

                // Loading Indicator / Error Message / Weather Info
                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (_errorMessage != null)
                  Center(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  )
                else if (_weatherData != null)
                  _buildWeatherInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherInfo() {
    final temp = _weatherData!['main']['temp'];
    final weatherDescription = _weatherData!['weather'][0]['description'];
    final iconCode = _weatherData!['weather'][0]['icon'];
    final humidity = _weatherData!['main']['humidity'];
    final windSpeed = _weatherData!['wind']['speed'];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Weather Icon
          Image.network(
            'https://openweathermap.org/img/wn/$iconCode@2x.png',
            width: 100,
            height: 100,
          ),
          const SizedBox(height: 10),

          // Temperature and Description
          Text(
            '$temp°C',
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            '${weatherDescription[0].toUpperCase()}${weatherDescription.substring(1)}',
            style: const TextStyle(fontSize: 20, color: Colors.white70),
          ),
          const SizedBox(height: 20),

          // Weather Details (Humidity, Wind Speed)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _weatherDetailCard(
                icon: Icons.water_drop,
                label: '$humidity%',
                title: 'Humidity',
              ),
              _weatherDetailCard(
                icon: Icons.air,
                label: '$windSpeed m/s',
                title: 'Wind Speed',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _weatherDetailCard(
      {required IconData icon, required String label, required String title}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green[400]!.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
