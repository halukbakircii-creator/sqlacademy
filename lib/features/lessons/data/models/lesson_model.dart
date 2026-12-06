import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';

class LessonModel extends Lesson {
  const LessonModel({
    required super.id,
    required super.title,
    required super.chapter,
    required super.order,
    required super.summary,
    required super.content,
    super.exampleQuery,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String,
      title: json['title'] as String,
      chapter: json['chapter'] as String,
      order: json['order'] as int,
      summary: json['summary'] as String,
      content: json['content'] as String,
      exampleQuery: json['exampleQuery'] as String?,
    );
  }
}
