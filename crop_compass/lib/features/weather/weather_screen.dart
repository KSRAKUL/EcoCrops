import 'package:flutter/material.dart';

import '../../data/models/weather_report.dart';
import '../../data/services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key, required this.service, this.initialPlace});

  final WeatherService service;

  /// When set, weather for this place is loaded as soon as the screen opens.
  final String? initialPlace;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherReport? _report;
  String? _errorMessage;
  bool _isLoading = false;

  /// Identifies the latest request so that slow, older ones are ignored.
  int _request = 0;

  @override
  void initState() {
    super.initState();
    final place = widget.initialPlace;
    if (place != null) _fetchWeather(place);
  }

  void _search(String place) {
    FocusScope.of(context).unfocus();
    _fetchWeather(place);
  }

  Future<void> _fetchWeather(String place) async {
    if (place.trim().isEmpty) return;
    final request = ++_request;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    WeatherReport? report;
    String? error;
    try {
      report = await widget.service.fetch(place);
    } on WeatherUnavailable catch (e) {
      error = e.message;
    }

    if (!mounted || request != _request) return;
    setState(() {
      _isLoading = false;
      _report = report;
      _errorMessage = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Header ──
          SliverToBoxAdapter(child: _buildHeader()),

          // ── Search ──
          SliverToBoxAdapter(child: _buildSearchField()),

          // ── Content ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF42A5F5).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.cloud_rounded,
              color: Color(0xFF1565C0),
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weather Forecast',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1B5E20),
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Check conditions for your farm',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7B6E),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Autocomplete<String>(
        initialValue: TextEditingValue(text: widget.initialPlace ?? ''),
        optionsBuilder: (value) => widget.service.suggest(value.text),
        onSelected: _search,
        fieldViewBuilder: (context, textController, focusNode, onSubmitted) {
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: textController,
              focusNode: focusNode,
              onSubmitted: (_) => _search(textController.text),
              style: const TextStyle(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'Enter city or district name...',
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 15,
                ),
                prefixIcon: Icon(
                  Icons.location_on_outlined,
                  color: Colors.grey[400],
                  size: 22,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search_rounded,
                      color: Color(0xFF2E7D32), size: 22),
                  onPressed: () => _search(textController.text),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 80),
        child: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF2E7D32),
            strokeWidth: 2.5,
          ),
        ),
      );
    }
    if (_errorMessage != null) return _buildErrorCard();
    if (_report != null) return _buildWeatherCard();
    return _buildEmptyState();
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withValues(alpha: 0.06),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.wb_sunny_outlined,
                size: 56, color: Colors.green[300]),
          ),
          const SizedBox(height: 20),
          Text(
            'Search a city to see weather',
            style: TextStyle(
              fontSize: 17,
              color: Colors.grey[700],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Works offline with Tamil Nadu districts!',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.error_outline_rounded,
                color: Colors.red[400], size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              _errorMessage!,
              style:
                  TextStyle(color: Colors.red[600], fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherCard() {
    final report = _report!;
    final desc = report.description;
    final iconCode = report.iconCode;
    final isLive = report.source == WeatherSource.live;

    return Column(
      children: [
        // Offline mode banner
        if (!isLive) _buildOfflineBanner(),

        // Main weather card
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1B5E20),
                Color(0xFF2E7D32),
                Color(0xFF43A047),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1B5E20).withValues(alpha: 0.3),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              // City name
              Text(
                report.place,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.85),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 16),

              // Weather icon
              !isLive
                  ? Icon(
                      _getWeatherIcon(iconCode),
                      size: 64,
                      color: Colors.white.withValues(alpha: 0.9),
                    )
                  : Image.network(
                      'https://openweathermap.org/img/wn/$iconCode@2x.png',
                      width: 80,
                      height: 80,
                      errorBuilder: (_, __, ___) => Icon(
                        _getWeatherIcon(iconCode),
                        size: 64,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
              const SizedBox(height: 8),

              // Temperature
              Text(
                '${report.temperature.round()}°C',
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 6),

              // Description
              Text(
                desc.isNotEmpty
                    ? '${desc[0].toUpperCase()}${desc.substring(1)}'
                    : '',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Detail metrics row
        Row(
          children: [
            Expanded(
              child: _buildMetricCard(
                Icons.water_drop_rounded,
                '${report.humidity}%',
                'Humidity',
                const Color(0xFF42A5F5),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildMetricCard(
                Icons.air_rounded,
                '${report.windSpeed} m/s',
                'Wind Speed',
                const Color(0xFF66BB6A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildOfflineBanner() {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.06),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.wifi_off_rounded,
                color: Colors.orange[700], size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _report!.source == WeatherSource.cached
                  ? 'Offline — Showing cached data'
                  : 'Offline — Showing seasonal averages',
              style: TextStyle(
                color: Colors.orange[800],
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
      IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String code) {
    switch (code.replaceAll('n', 'd')) {
      case '01d':
        return Icons.wb_sunny_rounded;
      case '02d':
        return Icons.cloud_queue_rounded;
      case '03d':
      case '04d':
        return Icons.cloud_rounded;
      case '09d':
      case '10d':
        return Icons.water_drop_rounded;
      case '11d':
        return Icons.thunderstorm_rounded;
      case '13d':
        return Icons.ac_unit_rounded;
      case '50d':
        return Icons.blur_on_rounded;
      default:
        return Icons.cloud_rounded;
    }
  }
}
