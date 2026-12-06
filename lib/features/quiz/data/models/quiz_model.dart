import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';

class QuizModel extends Quiz {
  const QuizModel({
    required super.id,
    required super.title,
    required super.chapter,
    required super.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    final questions = (json['questions'] as List<dynamic>)
        .map((item) => _questionFromJson(item as Map<String, dynamic>))
        .toList();

    return QuizModel(
      id: json['id'] as String,
      title: json['title'] as String,
      chapter: json['chapter'] as String,
      questions: questions,
    );
  }

  static QuizQuestion _questionFromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] as String,
      text: json['text'] as String,
      options: (json['options'] as List<dynamic>).cast<String>(),
      correctIndex: json['correctIndex'] as int,
      explanation: json['explanation'] as String,
    );
  }
}
