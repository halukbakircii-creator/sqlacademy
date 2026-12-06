import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlacademy/features/progress/domain/entities/progress.dart';

/// İlerlemeyi cihazda SharedPreferences ile saklar.
class ProgressLocalDataSource {
  static const String _completedKey = 'completed_lessons';
  static const String _scorePrefix = 'quiz_best_';

  Future<Progress> load() async {
    final prefs = await SharedPreferences.getInstance();
    final completed =
        (prefs.getStringList(_completedKey) ?? const <String>[]).toSet();

    final scores = <String, int>{};
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(_scorePrefix)) continue;
      final value = prefs.getInt(key);
      if (value != null) scores[key.substring(_scorePrefix.length)] = value;
    }

    return Progress(completedLessonIds: completed, quizBestScores: scores);
  }

  Future<void> saveCompletedLessons(Set<String> lessonIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, lessonIds.toList());
  }

  Future<void> saveQuizScore(String quizId, int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_scorePrefix$quizId', score);
  }

  /// Yalnızca ilerleme anahtarlarını siler; tema gibi ayarlara dokunmaz.
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_completedKey);
    final scoreKeys =
        prefs.getKeys().where((key) => key.startsWith(_scorePrefix)).toList();
    for (final key in scoreKeys) {
      await prefs.remove(key);
    }
  }
}
