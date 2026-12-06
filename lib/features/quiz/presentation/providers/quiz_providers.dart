import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/quiz/data/datasources/quiz_local_data_source.dart';
import 'package:sqlacademy/features/quiz/data/repositories/quiz_repository_impl.dart';
import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/domain/repositories/quiz_repository.dart';
import 'package:sqlacademy/features/quiz/domain/usecases/calculate_quiz_score.dart';
import 'package:sqlacademy/features/quiz/domain/usecases/get_quizzes.dart';

final quizRepositoryProvider = Provider<QuizRepository>(
  (ref) => QuizRepositoryImpl(QuizLocalDataSource()),
);

final getQuizzesProvider = Provider<GetQuizzes>(
  (ref) => GetQuizzes(ref.watch(quizRepositoryProvider)),
);

final calculateQuizScoreProvider = Provider<CalculateQuizScore>(
  (ref) => const CalculateQuizScore(),
);

final quizzesProvider = FutureProvider<List<Quiz>>(
  (ref) => ref.watch(getQuizzesProvider).call(),
);
