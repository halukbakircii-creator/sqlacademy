import 'package:sqlacademy/features/tryit/domain/repositories/sql_sandbox_repository.dart';

class ResetSandbox {
  const ResetSandbox(this._repository);

  final SqlSandboxRepository _repository;

  Future<void> call() => _repository.reset();
}
