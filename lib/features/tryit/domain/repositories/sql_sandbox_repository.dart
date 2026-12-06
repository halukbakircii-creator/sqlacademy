import 'package:sqlacademy/features/tryit/domain/entities/query_result.dart';

abstract interface class SqlSandboxRepository {
  Future<QueryResult> execute(String sql);

  Future<void> reset();

  /// Mevcut veritabanını atıp, verilen ifadelerle yeni bir tane kurar.
  Future<void> loadDatabase(List<String> statements);
}
