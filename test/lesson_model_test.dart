import 'package:flutter_test/flutter_test.dart';
import 'package:sqlacademy/features/lessons/data/models/lesson_model.dart';

void main() {
  test('LessonModel.fromJson alanları doğru okur', () {
    final lesson = LessonModel.fromJson(const {
      'id': 'select-basic',
      'title': 'SELECT İfadesi',
      'chapter': 'Temeller',
      'order': 1,
      'summary': 'Özet',
      'content': 'İçerik',
      'exampleQuery': 'SELECT 1;',
    });

    expect(lesson.id, 'select-basic');
    expect(lesson.order, 1);
    expect(lesson.exampleQuery, 'SELECT 1;');
  });

  test('exampleQuery yoksa null olur', () {
    final lesson = LessonModel.fromJson(const {
      'id': 'x',
      'title': 't',
      'chapter': 'c',
      'order': 2,
      'summary': 's',
      'content': 'i',
    });

    expect(lesson.exampleQuery, isNull);
  });
}
