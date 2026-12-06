import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlacademy/features/progress/data/datasources/progress_local_data_source.dart';
import 'package:sqlacademy/features/progress/data/repositories/progress_repository_impl.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProgressRepositoryImpl repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = ProgressRepositoryImpl(ProgressLocalDataSource());
  });

  test('ders tamamlama kaydedilir ve geri alınabilir', () async {
    await repository.setLessonCompleted('select-basic', completed: true);
    var progress = await repository.getProgress();
    expect(progress.isLessonCompleted('select-basic'), isTrue);

    await repository.setLessonCompleted('select-basic', completed: false);
    progress = await repository.getProgress();
    expect(progress.isLessonCompleted('select-basic'), isFalse);
  });

  test('quiz için yalnızca en iyi skor saklanır', () async {
    await repository.saveQuizScore('temeller', 60);
    await repository.saveQuizScore('temeller', 40);
    var progress = await repository.getProgress();
    expect(progress.bestScoreFor('temeller'), 60);

    await repository.saveQuizScore('temeller', 80);
    progress = await repository.getProgress();
    expect(progress.bestScoreFor('temeller'), 80);
  });

  test('ilk açılışta ilerleme boştur', () async {
    final progress = await repository.getProgress();
    expect(progress.completedLessonIds, isEmpty);
    expect(progress.quizBestScores, isEmpty);
  });
}
