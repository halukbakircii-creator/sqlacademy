import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/lessons/domain/repositories/lesson_repository.dart';

class GetLessons {
  const GetLessons(this._repository);

  final LessonRepository _repository;

  Future<List<Lesson>> call() => _repository.getLessons();
}
