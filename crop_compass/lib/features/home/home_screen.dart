import 'package:flutter/material.dart';

import '../../data/repositories/district_repository.dart';
import '../../data/services/weather_service.dart';
import '../academy/academy_screen.dart';
import '../districts/district_list_screen.dart';
import '../weather/weather_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.districts, required this.weather});

  final DistrictRepository districts;
  final WeatherService weather;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F7EF),
      // IndexedStack keeps each tab's state, such as quiz progress.
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          DistrictListScreen(
            repository: widget.districts,
            weather: widget.weather,
          ),
          WeatherScreen(service: widget.weather),
          const AcademyScreen(),
        ],
      ),
      bottomNavigationBar: _buildPremiumNav(),
    );
  }

  Widget _buildPremiumNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, Icons.eco_outlined, Icons.eco_rounded, 'Districts'),
              _navItem(1, Icons.cloud_outlined, Icons.cloud_rounded, 'Weather'),
              _navItem(
                  2, Icons.school_outlined, Icons.school_rounded, 'Academy'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, IconData activeIcon, String label) {
    final isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isActive ? 20 : 16,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF2E7D32).withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              size: 22,
              color:
                  isActive ? const Color(0xFF2E7D32) : const Color(0xFF9E9E9E),
            ),
            if (isActive) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
