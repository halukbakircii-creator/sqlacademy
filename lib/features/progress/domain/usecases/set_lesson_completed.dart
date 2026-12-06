import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';

class SetLessonCompleted {
  const SetLessonCompleted(this._repository);

  final ProgressRepository _repository;

  Future<void> call(String lessonId, {required bool completed}) =>
      _repository.setLessonCompleted(lessonId, completed: completed);
}
