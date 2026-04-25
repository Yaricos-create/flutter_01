class Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  final String topic;

  const Question({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.topic,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text'] as String,
      options: List<String>.from(json['options'] as List),
      correctIndex: json['correctIndex'] as int,
      topic: json['topic'] as String,
    );
  }
}
