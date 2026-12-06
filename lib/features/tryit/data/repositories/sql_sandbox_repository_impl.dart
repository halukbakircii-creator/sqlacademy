import 'package:sqflite/sqflite.dart';
import 'package:sqlacademy/features/tryit/data/datasources/sql_sandbox_data_source.dart';
import 'package:sqlacademy/features/tryit/domain/entities/query_result.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';
import 'package:sqlacademy/features/tryit/domain/repositories/sql_sandbox_repository.dart';

class SqlSandboxRepositoryImpl implements SqlSandboxRepository {
  const SqlSandboxRepositoryImpl(this._dataSource);

  final SqlSandboxDataSource _dataSource;

  @override
  Future<QueryResult> execute(String sql) async {
    try {
      return await _dataSource.execute(sql);
    } on SqlSandboxException {
      rethrow;
    } on DatabaseException catch (error) {
      throw SqlSandboxException(_friendlyMessage(error));
    }
  }

  @override
  Future<void> reset() => _dataSource.reset();

  @override
  Future<void> loadDatabase(List<String> statements) async {
    try {
      await _dataSource.load(statements);
    } on DatabaseException catch (error) {
      throw SqlSandboxException(_friendlyMessage(error));
    }
  }

  String _friendlyMessage(DatabaseException error) {
    final text = error.toString();
    final match = RegExp(r'DatabaseException\((.*?)\s*\(code').firstMatch(text);
    return match?.group(1) ?? text;
  }
}
