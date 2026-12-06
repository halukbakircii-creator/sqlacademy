import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';

class QuizScore {
  const QuizScore({required this.correct, required this.total});

  final int correct;
  final int total;

  /// 0-100 arası yüzde değeri.
  int get percent => total == 0 ? 0 : (correct * 100 / total).round();
}

class CalculateQuizScore {
  const CalculateQuizScore();

  QuizScore call(Quiz quiz, List<int?> answers) {
    var correct = 0;
    for (var i = 0; i < quiz.questions.length; i++) {
      final answered = i < answers.length ? answers[i] : null;
      if (answered == quiz.questions[i].correctIndex) correct++;
    }
    return QuizScore(correct: correct, total: quiz.questions.length);
  }
}
