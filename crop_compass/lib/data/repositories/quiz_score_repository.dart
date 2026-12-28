import 'package:shared_preferences/shared_preferences.dart';

/// Persists the best quiz score on the device.
class QuizScoreRepository {
  static const _key = 'quiz_high_score';

  Future<int> best() async =>
      (await SharedPreferences.getInstance()).getInt(_key) ?? 0;

  /// Stores [score] if it beats the current best, and returns the best.
  Future<int> submit(int score) async {
    final current = await best();
    if (score <= current) return current;
    await (await SharedPreferences.getInstance()).setInt(_key, score);
    return score;
  }
}
