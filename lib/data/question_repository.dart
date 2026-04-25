import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/question.dart';

class QuestionRepository {
  static const String _assetPath = 'assets/questions.json';

  Future<List<Question>> loadQuestions() async {
    try {
      final String jsonString = await rootBundle.loadString(_assetPath);
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList();
    } on FormatException catch (e) {
      throw Exception('Ошибка разбора JSON-файла вопросов: ${e.message}');
    } catch (e) {
      throw Exception('Не удалось загрузить вопросы: $e');
    }
  }
}

