// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_quiz/viewmodels/quiz_viewmodel.dart';

void main() {
  group('QuizViewModel', () {
    test('initial state is correct', () {
      final vm = QuizViewModel();
      expect(vm.state, QuizState.initial);
      expect(vm.score, 0);
      expect(vm.currentIndex, 0);
      expect(vm.selectedOptionIndex, isNull);
    });

    test('restartQuiz resets all state', () {
      final vm = QuizViewModel();
      vm.restartQuiz();
      expect(vm.state, QuizState.initial);
      expect(vm.score, 0);
      expect(vm.currentIndex, 0);
      expect(vm.selectedOptionIndex, isNull);
    });
  });
}
