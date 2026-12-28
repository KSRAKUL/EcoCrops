import 'package:flutter/material.dart';

import '../../data/content/quiz_questions.dart';
import '../../data/models/academy.dart';
import '../../data/repositories/quiz_score_repository.dart';

class QuizTab extends StatefulWidget {
  const QuizTab({super.key});

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> with AutomaticKeepAliveClientMixin {
  final _scores = QuizScoreRepository();
  int _currentQuestion = 0;
  int _score = 0;
  bool _quizFinished = false;
  bool _answered = false;
  int _selectedAnswer = -1;
  int _highScore = 0;

  /// Keeps quiz progress when switching to the Guides tab.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadHighScore();
  }

  Future<void> _loadHighScore() async {
    final best = await _scores.best();
    if (mounted) setState(() => _highScore = best);
  }

  Future<void> _saveScore() async {
    final best = await _scores.submit(_score);
    if (mounted) setState(() => _highScore = best);
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == quizQuestions[_currentQuestion].answer) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestion < quizQuestions.length - 1) {
      setState(() {
        _currentQuestion++;
        _answered = false;
        _selectedAnswer = -1;
      });
    } else {
      _saveScore();
      setState(() => _quizFinished = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _quizFinished = false;
      _answered = false;
      _selectedAnswer = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (_quizFinished) return _buildResultScreen();
    return _buildQuestionScreen();
  }

  Widget _buildQuestionScreen() {
    final question = quizQuestions[_currentQuestion];
    final correctAnswer = question.answer;
    final options = question.options;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress
          Row(
            children: [
              Text(
                'Question ${_currentQuestion + 1}/${quizQuestions.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2E7D32),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Score: $_score',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1B5E20),
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (_currentQuestion + 1) / quizQuestions.length,
              backgroundColor: const Color(0xFFE8F5E9),
              color: const Color(0xFF4CAF50),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 24),

          // Question card
          Container(
            padding: const EdgeInsets.all(22),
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
            child: Text(
              question.text,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1B5E20),
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Options
          ...options.asMap().entries.map((entry) {
            final idx = entry.key;
            final text = entry.value;
            final isCorrect = idx == correctAnswer;
            final isSelected = idx == _selectedAnswer;

            Color bgColor = Colors.white;
            Color borderColor = const Color(0xFFE8E8E8);
            Color textColor = const Color(0xFF424242);

            if (_answered) {
              if (isCorrect) {
                bgColor = const Color(0xFFE8F5E9);
                borderColor = const Color(0xFF4CAF50);
                textColor = const Color(0xFF1B5E20);
              } else if (isSelected && !isCorrect) {
                bgColor = const Color(0xFFFFEBEE);
                borderColor = const Color(0xFFEF5350);
                textColor = const Color(0xFFC62828);
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selectAnswer(idx),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: _answered && isCorrect
                              ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                              : _answered && isSelected && !isCorrect
                                  ? const Color(0xFFEF5350)
                                      .withValues(alpha: 0.1)
                                  : const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: _answered && isCorrect
                              ? const Icon(Icons.check_rounded,
                                  size: 16, color: Color(0xFF4CAF50))
                              : _answered && isSelected && !isCorrect
                                  ? const Icon(Icons.close_rounded,
                                      size: 16, color: Color(0xFFEF5350))
                                  : Text(
                                      String.fromCharCode(65 + idx),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        color: textColor,
                                      ),
                                    ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                            color: textColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 16),

          // Next button
          if (_answered)
            ElevatedButton(
              onPressed: _nextQuestion,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                _currentQuestion < quizQuestions.length - 1
                    ? 'Next Question →'
                    : 'See Results',
                style: const TextStyle(fontSize: 15),
              ),
            ),

          // High score
          if (_highScore > 0) ...[
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Best: $_highScore/${quizQuestions.length}  ${quizBadge(_highScore)}',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    final badge = quizBadge(_score);
    final percentage = (_score / quizQuestions.length * 100).round();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 32),

          // Score circle
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: percentage >= 70
                    ? [const Color(0xFF1B5E20), const Color(0xFF43A047)]
                    : percentage >= 40
                        ? [const Color(0xFFE65100), const Color(0xFFFFA726)]
                        : [const Color(0xFFC62828), const Color(0xFFEF5350)],
              ),
              boxShadow: [
                BoxShadow(
                  color: (percentage >= 70
                          ? const Color(0xFF1B5E20)
                          : percentage >= 40
                              ? const Color(0xFFE65100)
                              : const Color(0xFFC62828))
                      .withValues(alpha: 0.25),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$_score/${quizQuestions.length}',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '$percentage%',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          Text(badge, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 10),
          Text(
            percentage >= 70
                ? 'Excellent! You know your farming well!'
                : percentage >= 40
                    ? 'Good effort! Keep learning!'
                    : 'Keep practicing! Read the guides.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
              height: 1.4,
            ),
          ),
          const SizedBox(height: 32),

          ElevatedButton.icon(
            onPressed: _restartQuiz,
            icon: const Icon(Icons.replay_rounded, size: 20),
            label: const Text('Try Again'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 16),

          if (_highScore > 0)
            Text(
              'Your best: $_highScore/${quizQuestions.length}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }
}
