import 'package:sqlacademy/features/quiz/data/datasources/quiz_local_data_source.dart';
import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/domain/repositories/quiz_repository.dart';

class QuizRepositoryImpl implements QuizRepository {
  const QuizRepositoryImpl(this._dataSource);

  final QuizLocalDataSource _dataSource;

  @override
  Future<List<Quiz>> getQuizzes() => _dataSource.loadQuizzes();
}
