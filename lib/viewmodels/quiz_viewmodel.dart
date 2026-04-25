import 'package:flutter/foundation.dart';
import '../models/question.dart';
import '../data/question_repository.dart';

enum QuizState { initial, loading, playing, finished, error }

class QuizViewModel extends ChangeNotifier {
  final QuestionRepository _repository;

  QuizViewModel({QuestionRepository? repository})
      : _repository = repository ?? QuestionRepository();

  // — State —
  QuizState _state = QuizState.initial;
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  String _errorMessage = '';

  // — Getters —
  QuizState get state => _state;
  List<Question> get questions => _questions;
  int get currentIndex => _currentIndex;
  int get score => _score;
  int? get selectedOptionIndex => _selectedOptionIndex;
  String get errorMessage => _errorMessage;

  int get totalQuestions => _questions.length;
  Question get currentQuestion => _questions[_currentIndex];
  bool get isLastQuestion => _currentIndex >= _questions.length - 1;
  bool get hasSelected => _selectedOptionIndex != null;

  double get scorePercentage =>
      _questions.isEmpty ? 0 : (_score / _questions.length) * 100;

  String get resultInterpretation {
    final pct = scorePercentage;
    if (pct >= 90) return 'Отлично! 🎉';
    if (pct >= 70) return 'Хорошо! 👍';
    if (pct >= 50) return 'Неплохо, но можно лучше 📚';
    return 'Нужно подтянуть знания 💪';
  }

  // — Actions —

  Future<void> loadQuestions() async {
    _state = QuizState.loading;
    notifyListeners();

    try {
      _questions = await _repository.loadQuestions();
      if (_questions.isEmpty) {
        _state = QuizState.error;
        _errorMessage = 'Файл вопросов пуст';
      } else {
        _questions.shuffle();
        _state = QuizState.playing;
      }
    } on Exception catch (e) {
      _state = QuizState.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  void selectOption(int index) {
    if (_selectedOptionIndex != null) return; // already selected
    _selectedOptionIndex = index;
    if (index == currentQuestion.correctIndex) {
      _score++;
    }
    notifyListeners();
  }

  void nextQuestion() {
    if (_selectedOptionIndex == null) return;
    if (isLastQuestion) {
      _state = QuizState.finished;
    } else {
      _currentIndex++;
      _selectedOptionIndex = null;
    }
    notifyListeners();
  }

  void restartQuiz() {
    _currentIndex = 0;
    _score = 0;
    _selectedOptionIndex = null;
    _state = QuizState.initial;
    notifyListeners();
  }
}
