import 'package:sqlacademy/features/progress/domain/repositories/progress_repository.dart';

class ResetProgress {
  const ResetProgress(this._repository);

  final ProgressRepository _repository;

  Future<void> call() => _repository.resetProgress();
}
