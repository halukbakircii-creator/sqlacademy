import 'package:sqlacademy/features/progress/domain/entities/progress.dart';

abstract interface class ProgressRepository {
  Future<Progress> getProgress();

  Future<void> setLessonCompleted(String lessonId, {required bool completed});

  /// Skor, mevcut en iyi skordan yüksekse kaydedilir.
  Future<void> saveQuizScore(String quizId, int score);

  /// Tamamlanan dersleri ve quiz skorlarını siler.
  Future<void> resetProgress();
}
