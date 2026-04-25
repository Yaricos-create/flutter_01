import 'package:flutter/material.dart';
import '../viewmodels/quiz_viewmodel.dart';
import 'widgets/primary_button.dart';

class ResultScreen extends StatelessWidget {
  final QuizViewModel viewModel;

  const ResultScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final score = viewModel.score;
    final total = viewModel.totalQuestions;
    final pct = viewModel.scorePercentage;
    final interpretation = viewModel.resultInterpretation;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0C29),
              Color(0xFF302B63),
              Color(0xFF24243E),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(flex: 2),
                // Result circle
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: _circleGradient(pct),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _circleGradient(pct).first.withValues(alpha: 0.35),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${pct.round()}%',
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$score / $total',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                // Interpretation
                Text(
                  interpretation,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Правильных ответов: $score из $total',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const Spacer(flex: 2),
                // Buttons
                PrimaryButton(
                  label: 'Пройти ещё раз',
                  icon: Icons.refresh_rounded,
                  onPressed: () {
                    viewModel.restartQuiz();
                    viewModel.loadQuestions();
                    Navigator.pushReplacementNamed(context, '/quiz');
                  },
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      viewModel.restartQuiz();
                      Navigator.pushReplacementNamed(context, '/');
                    },
                    icon: const Icon(Icons.home_rounded, size: 22),
                    label: const Text(
                      'На главную',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white70,
                      side: const BorderSide(color: Colors.white24, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Color> _circleGradient(double pct) {
    if (pct >= 90) return [const Color(0xFF4CAF50), const Color(0xFF81C784)];
    if (pct >= 70) return [const Color(0xFF42A5F5), const Color(0xFF6C63FF)];
    if (pct >= 50) return [const Color(0xFFFFA726), const Color(0xFFFF7043)];
    return [const Color(0xFFE53935), const Color(0xFFFF7043)];
  }
}
