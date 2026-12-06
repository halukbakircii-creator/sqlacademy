import 'package:sqlacademy/features/lessons/data/datasources/lesson_local_data_source.dart';
import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/lessons/domain/repositories/lesson_repository.dart';

class LessonRepositoryImpl implements LessonRepository {
  const LessonRepositoryImpl(this._dataSource);

  final LessonLocalDataSource _dataSource;

  @override
  Future<List<Lesson>> getLessons() => _dataSource.loadLessons();
}
