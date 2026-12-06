import 'package:sqlacademy/features/tryit/domain/entities/query_result.dart';
import 'package:sqlacademy/features/tryit/domain/repositories/sql_sandbox_repository.dart';

class RunQuery {
  const RunQuery(this._repository);

  final SqlSandboxRepository _repository;

  Future<QueryResult> call(String sql) => _repository.execute(sql);
}
