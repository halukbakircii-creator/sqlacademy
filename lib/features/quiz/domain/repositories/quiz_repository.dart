import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';

abstract interface class QuizRepository {
  Future<List<Quiz>> getQuizzes();
}
