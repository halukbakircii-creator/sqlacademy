import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlacademy/features/progress/data/datasources/progress_local_data_source.dart';
import 'package:sqlacademy/features/progress/data/repositories/progress_repository_impl.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('sıfırlama dersleri ve skorları siler, temayı korur', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'dark'});
    final repository = ProgressRepositoryImpl(ProgressLocalDataSource());

    await repository.setLessonCompleted('select-basic', completed: true);
    await repository.saveQuizScore('temeller', 80);

    await repository.resetProgress();

    final progress = await repository.getProgress();
    expect(progress.completedLessonIds, isEmpty);
    expect(progress.quizBestScores, isEmpty);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');
  });
}
