import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/tryit/data/datasources/sql_sandbox_data_source.dart';
import 'package:sqlacademy/features/tryit/data/repositories/sql_sandbox_repository_impl.dart';
import 'package:sqlacademy/features/tryit/domain/repositories/sql_sandbox_repository.dart';
import 'package:sqlacademy/features/tryit/domain/usecases/generate_database.dart';
import 'package:sqlacademy/features/tryit/domain/usecases/reset_sandbox.dart';
import 'package:sqlacademy/features/tryit/domain/usecases/run_query.dart';

final sqlSandboxDataSourceProvider = Provider<SqlSandboxDataSource>((ref) {
  final dataSource = SqlSandboxDataSource();
  ref.onDispose(dataSource.close);
  return dataSource;
});

final sqlSandboxRepositoryProvider = Provider<SqlSandboxRepository>(
  (ref) => SqlSandboxRepositoryImpl(ref.watch(sqlSandboxDataSourceProvider)),
);

final runQueryProvider = Provider<RunQuery>(
  (ref) => RunQuery(ref.watch(sqlSandboxRepositoryProvider)),
);

final resetSandboxProvider = Provider<ResetSandbox>(
  (ref) => ResetSandbox(ref.watch(sqlSandboxRepositoryProvider)),
);

final generateDatabaseProvider = Provider<GenerateDatabase>(
  (ref) => GenerateDatabase(ref.watch(sqlSandboxRepositoryProvider)),
);
