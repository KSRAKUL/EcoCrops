import 'package:flutter/material.dart';

/// The three Indian cropping seasons.
enum Season {
  kharif(
    label: 'Kharif',
    climate: 'Monsoon',
    subtitle: 'June — October • Monsoon',
    shortMonths: 'Jun-Oct',
    icon: Icons.water_drop_rounded,
    gradient: [Color(0xFF2E7D32), Color(0xFF43A047)],
  ),
  rabi(
    label: 'Rabi',
    climate: 'Winter',
    subtitle: 'October — March • Winter',
    shortMonths: 'Oct-Mar',
    icon: Icons.ac_unit_rounded,
    gradient: [Color(0xFF1565C0), Color(0xFF42A5F5)],
  ),
  zaid(
    label: 'Zaid',
    climate: 'Summer',
    subtitle: 'March — June • Summer',
    shortMonths: 'Mar-Jun',
    icon: Icons.wb_sunny_rounded,
    gradient: [Color(0xFFE65100), Color(0xFFFFA726)],
  );

  const Season({
    required this.label,
    required this.climate,
    required this.subtitle,
    required this.shortMonths,
    required this.icon,
    required this.gradient,
  });

  final String label;
  final String climate;
  final String subtitle;
  final String shortMonths;
  final IconData icon;
  final List<Color> gradient;

  static Season fromName(String name) =>
      values.firstWhere((s) => s.label.toLowerCase() == name.toLowerCase());

  /// Boundary months belong to the season that starts in them.
  static Season forDate(DateTime date) => switch (date.month) {
        >= 6 && <= 9 => kharif,
        >= 3 && <= 5 => zaid,
        _ => rabi,
      };
}
