import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/lessons/data/datasources/lesson_local_data_source.dart';
import 'package:sqlacademy/features/lessons/data/repositories/lesson_repository_impl.dart';
import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/lessons/domain/repositories/lesson_repository.dart';
import 'package:sqlacademy/features/lessons/domain/usecases/get_lessons.dart';

final lessonRepositoryProvider = Provider<LessonRepository>(
  (ref) => LessonRepositoryImpl(LessonLocalDataSource()),
);

final getLessonsProvider = Provider<GetLessons>(
  (ref) => GetLessons(ref.watch(lessonRepositoryProvider)),
);

final lessonsProvider = FutureProvider<List<Lesson>>(
  (ref) => ref.watch(getLessonsProvider).call(),
);
