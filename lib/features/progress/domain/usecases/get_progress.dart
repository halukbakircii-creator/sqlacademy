import 'package:sqlacademy/features/progress/domain/entities/progress.dart';
import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';

class GetProgress {
  const GetProgress(this._repository);

  final ProgressRepository _repository;

  Future<Progress> call() => _repository.getProgress();
}
