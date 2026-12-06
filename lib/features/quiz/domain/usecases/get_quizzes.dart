import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/domain/repositories/quiz_repository.dart';

class GetQuizzes {
  const GetQuizzes(this._repository);

  final QuizRepository _repository;

  Future<List<Quiz>> call() => _repository.getQuizzes();
}
