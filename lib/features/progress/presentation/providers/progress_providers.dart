import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/progress/data/datasources/progress_local_data_source.dart';
import 'package:sqlacademy/features/progress/data/repositories/progress_repository_impl.dart';
import 'package:sqlacademy/features/progress/domain/entities/progress.dart';
import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';
import 'package:sqlacademy/features/progress/domain/usecases/get_progress.dart';
import 'package:sqlacademy/features/progress/domain/usecases/reset_progress.dart';
import 'package:sqlacademy/features/progress/domain/usecases/save_quiz_score.dart';
import 'package:sqlacademy/features/progress/domain/usecases/set_lesson_completed.dart';

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => ProgressRepositoryImpl(ProgressLocalDataSource()),
);

final getProgressProvider = Provider<GetProgress>(
  (ref) => GetProgress(ref.watch(progressRepositoryProvider)),
);

final setLessonCompletedProvider = Provider<SetLessonCompleted>(
  (ref) => SetLessonCompleted(ref.watch(progressRepositoryProvider)),
);

final saveQuizScoreProvider = Provider<SaveQuizScore>(
  (ref) => SaveQuizScore(ref.watch(progressRepositoryProvider)),
);

final resetProgressProvider = Provider<ResetProgress>(
  (ref) => ResetProgress(ref.watch(progressRepositoryProvider)),
);

class ProgressController extends AsyncNotifier<Progress> {
  @override
  Future<Progress> build() => ref.read(getProgressProvider).call();

  Future<void> toggleLesson(String lessonId) async {
    final current = await future;
    final completed = !current.isLessonCompleted(lessonId);
    await ref
        .read(setLessonCompletedProvider)
        .call(lessonId, completed: completed);
    state = AsyncData(
      current.withLessonCompleted(lessonId, completed: completed),
    );
  }

  Future<void> recordQuizScore(String quizId, int score) async {
    final current = await future;
    await ref.read(saveQuizScoreProvider).call(quizId, score);
    state = AsyncData(current.withQuizScore(quizId, score));
  }

  Future<void> reset() async {
    await ref.read(resetProgressProvider).call();
    state = const AsyncData(Progress());
  }
}

final progressControllerProvider =
    AsyncNotifierProvider<ProgressController, Progress>(
  ProgressController.new,
);
