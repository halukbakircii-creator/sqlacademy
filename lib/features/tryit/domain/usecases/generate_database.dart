import 'package:sqlacademy/features/tryit/domain/entities/generated_database.dart';
import 'package:sqlacademy/features/tryit/domain/repositories/sql_sandbox_repository.dart';
import 'package:sqlacademy/features/tryit/domain/services/database_generator.dart';

/// Alan adetlerinden örnek verili bir veritabanı üretir ve editöre yükler.
class GenerateDatabase {
  const GenerateDatabase(this._repository);

  final SqlSandboxRepository _repository;

  Future<GeneratedDatabase> call(DatabaseSpec spec) async {
    final database = DatabaseGenerator.generate(spec);
    await _repository.loadDatabase(database.statements);
    return database;
  }
}
