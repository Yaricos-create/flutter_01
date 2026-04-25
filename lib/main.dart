import 'package:flutter/material.dart';
import 'viewmodels/quiz_viewmodel.dart';
import 'ui/home_screen.dart';
import 'ui/quiz_screen.dart';
import 'ui/result_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  late final QuizViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = QuizViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz Yaroslav',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0C29),
        fontFamily: 'Roboto',
        colorSchemeSeed: const Color(0xFF6C63FF),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => HomeScreen(viewModel: _viewModel),
        '/quiz': (_) => QuizScreen(viewModel: _viewModel),
        '/result': (_) => ResultScreen(viewModel: _viewModel),
      },
    );
  }
}
