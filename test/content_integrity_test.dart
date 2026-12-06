import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _readJson(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

List<String> _readIndex(String path) =>
    (jsonDecode(File(path).readAsStringSync()) as List<dynamic>)
        .cast<String>();

void main() {
  const lessonsDir = 'assets/lessons/tr';
  const quizzesDir = 'assets/quizzes/tr';

  test('index.json içindeki tüm ders dosyaları mevcut ve geçerli', () {
    final ids = <String>{};
    for (final file in _readIndex('$lessonsDir/index.json')) {
      final json = _readJson('$lessonsDir/$file');
      expect(json['id'], isA<String>(), reason: file);
      expect(json['title'], isA<String>(), reason: file);
      expect(json['chapter'], isA<String>(), reason: file);
      expect(ids.add(json['id'] as String), isTrue, reason: 'Tekrar eden id: $file');
    }
  });

  test('quiz soruları tutarlı: 4 seçenek, geçerli doğru cevap, benzersiz id', () {
    final questionIds = <String>{};
    for (final file in _readIndex('$quizzesDir/index.json')) {
      final quiz = _readJson('$quizzesDir/$file');
      final questions = quiz['questions'] as List<dynamic>;
      expect(questions, isNotEmpty, reason: file);

      for (final item in questions) {
        final question = item as Map<String, dynamic>;
        final options = question['options'] as List<dynamic>;
        final correct = question['correctIndex'] as int;
        expect(options.length, 4, reason: question['id'] as String);
        expect(correct, inInclusiveRange(0, options.length - 1));
        expect(questionIds.add(question['id'] as String), isTrue);
      }
    }
  });

  test('her ders bölümü için bir quiz vardır', () {
    final lessonChapters = <String>{
      for (final file in _readIndex('$lessonsDir/index.json'))
        _readJson('$lessonsDir/$file')['chapter'] as String,
    };
    final quizChapters = <String>{
      for (final file in _readIndex('$quizzesDir/index.json'))
        _readJson('$quizzesDir/$file')['chapter'] as String,
    };

    expect(quizChapters.containsAll(lessonChapters), isTrue);
  });
}
