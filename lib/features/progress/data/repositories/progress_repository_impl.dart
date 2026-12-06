import 'package:sqlacademy/features/progress/data/datasources/progress_local_data_source.dart';
import 'package:sqlacademy/features/progress/domain/entities/progress.dart';
import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  const ProgressRepositoryImpl(this._dataSource);

  final ProgressLocalDataSource _dataSource;

  @override
  Future<Progress> getProgress() => _dataSource.load();

  @override
  Future<void> setLessonCompleted(
    String lessonId, {
    required bool completed,
  }) async {
    final current = await _dataSource.load();
    final updated = current.withLessonCompleted(lessonId, completed: completed);
    await _dataSource.saveCompletedLessons(updated.completedLessonIds);
  }

  @override
  Future<void> saveQuizScore(String quizId, int score) async {
    final current = await _dataSource.load();
    final updated = current.withQuizScore(quizId, score);
    if (identical(updated, current)) return;
    await _dataSource.saveQuizScore(quizId, score);
  }

  @override
  Future<void> resetProgress() => _dataSource.clear();
}
