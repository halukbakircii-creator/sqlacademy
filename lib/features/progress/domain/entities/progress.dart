/// Kullanıcının tamamladığı dersler ve quiz skorları.
class Progress {
  const Progress({
    this.completedLessonIds = const {},
    this.quizBestScores = const {},
  });

  final Set<String> completedLessonIds;

  /// Quiz id'sine göre en iyi yüzde skoru (0-100).
  final Map<String, int> quizBestScores;

  bool isLessonCompleted(String lessonId) =>
      completedLessonIds.contains(lessonId);

  int? bestScoreFor(String quizId) => quizBestScores[quizId];

  Progress withLessonCompleted(String lessonId, {required bool completed}) {
    final updated = {...completedLessonIds};
    if (completed) {
      updated.add(lessonId);
    } else {
      updated.remove(lessonId);
    }
    return Progress(
      completedLessonIds: updated,
      quizBestScores: quizBestScores,
    );
  }

  Progress withQuizScore(String quizId, int score) {
    final current = quizBestScores[quizId];
    if (current != null && current >= score) return this;
    return Progress(
      completedLessonIds: completedLessonIds,
      quizBestScores: {...quizBestScores, quizId: score},
    );
  }
}
