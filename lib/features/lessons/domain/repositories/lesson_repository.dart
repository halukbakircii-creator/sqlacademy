import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';

abstract interface class LessonRepository {
  Future<List<Lesson>> getLessons();
}
