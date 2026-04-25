import 'package:flutter/material.dart';
import '../viewmodels/quiz_viewmodel.dart';
import 'widgets/option_button.dart';
import 'widgets/primary_button.dart';

/// QuizScreen — StatefulWidget, поскольку нам нужно управлять
/// подпиской на ViewModel через addListener / removeListener.
class QuizScreen extends StatefulWidget {
  final QuizViewModel viewModel;

  const QuizScreen({super.key, required this.viewModel});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizViewModel get _vm => widget.viewModel;

  @override
  void initState() {
    super.initState();
    _vm.addListener(_onViewModelChanged);
  }

  @override
  void dispose() {
    _vm.removeListener(_onViewModelChanged);
    super.dispose();
  }

  void _onViewModelChanged() {
    if (!mounted) return;
    // Переход на экран результата
    if (_vm.state == QuizState.finished) {
      Navigator.pushReplacementNamed(context, '/result');
      return;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_vm.state) {
      case QuizState.loading:
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
        );
      case QuizState.error:
        return _buildError();
      case QuizState.playing:
        return _buildQuiz();
      default:
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
        );
    }
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Color(0xFFE53935)),
            const SizedBox(height: 20),
            Text(
              _vm.errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'На главную',
              icon: Icons.home_rounded,
              onPressed: () {
                _vm.restartQuiz();
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuiz() {
    final question = _vm.currentQuestion;
    final selected = _vm.selectedOptionIndex;
    final progress = (_vm.currentIndex + 1) / _vm.totalQuestions;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: const Color(0xFF2A2A4A),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
            ),
          ),
          const SizedBox(height: 16),
          // Question counter
          Text(
            'Вопрос ${_vm.currentIndex + 1} из ${_vm.totalQuestions}',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          // Topic chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _topicLabel(question.topic),
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF9E97FF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Question text
          Text(
            question.text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          // Options
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: question.options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return OptionButton(
                  text: question.options[index],
                  optionState: _optionState(index, selected, question.correctIndex),
                  onTap: selected == null ? () => _vm.selectOption(index) : null,
                );
              },
            ),
          ),
          // Next button
          if (selected != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 24, top: 12),
              child: PrimaryButton(
                label: _vm.isLastQuestion ? 'Завершить' : 'Далее',
                icon: _vm.isLastQuestion
                    ? Icons.done_all_rounded
                    : Icons.arrow_forward_rounded,
                onPressed: () => _vm.nextQuestion(),
              ),
            ),
        ],
      ),
    );
  }

  OptionState _optionState(int index, int? selected, int correctIndex) {
    if (selected == null) return OptionState.normal;
    if (index == correctIndex) {
      return (selected == correctIndex)
          ? OptionState.selectedCorrect
          : OptionState.revealedCorrect;
    }
    if (index == selected) return OptionState.selectedWrong;
    return OptionState.normal;
  }

  String _topicLabel(String topic) {
    switch (topic) {
      case 'dart':
        return 'Dart основы';
      case 'widgets':
        return 'Widgets';
      case 'structure':
        return 'Структура проекта';
      case 'architecture':
        return 'Архитектура';
      default:
        return topic;
    }
  }
}
