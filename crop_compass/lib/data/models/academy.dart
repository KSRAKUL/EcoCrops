import 'package:flutter/widgets.dart';

class FarmingGuide {
  const FarmingGuide({
    required this.title,
    required this.icon,
    required this.color,
    required this.steps,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<String> steps;
}

class QuizQuestion {
  const QuizQuestion({
    required this.text,
    required this.options,
    required this.answer,
  });

  final String text;
  final List<String> options;

  /// Index of the correct entry in [options].
  final int answer;
}

/// Badge awarded for a quiz score out of ten.
String quizBadge(int score) {
  if (score >= 9) return '🏆 Harvest Master';
  if (score >= 7) return '🌿 Expert Farmer';
  if (score >= 5) return '🌱 Sprout';
  if (score >= 3) return '🌾 Seedling';
  return '🫘 Beginner';
}
