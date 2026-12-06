import 'package:sqflite/sqflite.dart';
import 'package:sqlacademy/features/tryit/data/sandbox/sandbox_seed.dart';
import 'package:sqlacademy/features/tryit/data/sandbox/tsql_translator.dart';
import 'package:sqlacademy/features/tryit/domain/entities/query_result.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';

/// Bellekte çalışan SQLite veritabanı üzerinde sorgu çalıştırır.
class SqlSandboxDataSource {
  Database? _db;

  Future<Database> _open({List<String>? statements}) async {
    final existing = _db;
    if (existing != null) return existing;

    final db = await openDatabase(
      inMemoryDatabasePath,
      version: 1,
      singleInstance: false,
      onCreate: (db, _) async {
        final batch = db.batch();
        for (final statement in statements ?? SandboxSeed.statements) {
          batch.execute(statement);
        }
        await batch.commit(noResult: true);
      },
    );
    _db = db;
    return db;
  }

  Future<QueryResult> execute(String script) async {
    final statements = TsqlTranslator.translate(script);
    if (statements.isEmpty) {
      throw const SqlSandboxException('Önce bir sorgu yaz.');
    }

    final db = await _open();
    var last = const QueryResult();
    for (final statement in statements) {
      last = await _run(db, statement);
    }
    return last;
  }

  Future<QueryResult> _run(Database db, String statement) async {
    final keyword = statement.split(RegExp(r'\s+')).first.toUpperCase();

    if (keyword == 'SELECT' || keyword == 'WITH' || keyword == 'PRAGMA') {
      final rows = await db.rawQuery(statement);
      if (rows.isEmpty) {
        return const QueryResult(message: '0 satır döndü.');
      }
      final columns = rows.first.keys.toList();
      return QueryResult(
        columns: columns,
        rows: [
          for (final row in rows) [for (final column in columns) row[column]],
        ],
      );
    }

    if (keyword == 'INSERT' || keyword == 'UPDATE' || keyword == 'DELETE') {
      final affected = await db.rawUpdate(statement);
      return QueryResult(message: '$affected satır etkilendi.');
    }

    await db.execute(statement);
    return const QueryResult(message: 'Komut başarıyla çalıştı.');
  }

  /// Örnek veritabanı yerine, verilen ifadelerle kurulan yeni bir veritabanı açar.
  Future<void> load(List<String> statements) async {
    await close();
    await _open(statements: statements);
  }

  Future<void> reset() async {
    await close();
    await _open();
  }

  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
