import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';

class SaveQuizScore {
  const SaveQuizScore(this._repository);

  final ProgressRepository _repository;

  Future<void> call(String quizId, int score) =>
      _repository.saveQuizScore(quizId, score);
}
