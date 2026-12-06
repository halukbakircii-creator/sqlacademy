import 'package:flutter_test/flutter_test.dart';
import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/domain/usecases/calculate_quiz_score.dart';

void main() {
  const quiz = Quiz(
    id: 'q',
    title: 'Test',
    chapter: 'Bölüm',
    questions: [
      QuizQuestion(
        id: 'q-1',
        text: 'Soru 1',
        options: ['a', 'b'],
        correctIndex: 0,
        explanation: '',
      ),
      QuizQuestion(
        id: 'q-2',
        text: 'Soru 2',
        options: ['a', 'b'],
        correctIndex: 1,
        explanation: '',
      ),
      QuizQuestion(
        id: 'q-3',
        text: 'Soru 3',
        options: ['a', 'b'],
        correctIndex: 1,
        explanation: '',
      ),
      QuizQuestion(
        id: 'q-4',
        text: 'Soru 4',
        options: ['a', 'b'],
        correctIndex: 0,
        explanation: '',
      ),
    ],
  );

  const calculate = CalculateQuizScore();

  test('tüm cevaplar doğruysa %100', () {
    final score = calculate(quiz, [0, 1, 1, 0]);
    expect(score.correct, 4);
    expect(score.percent, 100);
  });

  test('yarısı doğruysa %50', () {
    final score = calculate(quiz, [0, 0, 1, 1]);
    expect(score.correct, 2);
    expect(score.percent, 50);
  });

  test('eksik cevaplar yanlış sayılır', () {
    final score = calculate(quiz, [0]);
    expect(score.correct, 1);
    expect(score.percent, 25);
  });
}
