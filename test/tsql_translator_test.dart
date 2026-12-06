import 'package:flutter_test/flutter_test.dart';
import 'package:sqlacademy/features/tryit/data/sandbox/tsql_translator.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';

void main() {
  group('TsqlTranslator', () {
    test('TOP n, LIMIT n olur', () {
      expect(
        TsqlTranslator.translate('SELECT TOP 5 * FROM Customers;'),
        ['SELECT * FROM Customers LIMIT 5'],
      );
    });

    test('DISTINCT TOP birlikte çevrilir', () {
      expect(
        TsqlTranslator.translate('SELECT DISTINCT TOP 3 City FROM Customers'),
        ['SELECT DISTINCT City FROM Customers LIMIT 3'],
      );
    });

    test('GETDATE, ISNULL ve LEN çevrilir', () {
      final result = TsqlTranslator.translate(
        'SELECT GETDATE(), ISNULL(Phone, 0), LEN(City) FROM Customers',
      );
      expect(
        result.single,
        'SELECT CURRENT_TIMESTAMP, IFNULL(Phone, 0), LENGTH(City) FROM Customers',
      );
    });

    test('INT IDENTITY, INTEGER olur', () {
      final result = TsqlTranslator.translate(
        'CREATE TABLE T (Id INT IDENTITY(1,1) PRIMARY KEY)',
      );
      expect(result.single, 'CREATE TABLE T (Id INTEGER PRIMARY KEY)');
    });

    test('GO satırları ifadeleri ayırır', () {
      final result = TsqlTranslator.translate(
        'CREATE VIEW v AS SELECT 1\nGO\nSELECT * FROM v',
      );
      expect(result, ['CREATE VIEW v AS SELECT 1', 'SELECT * FROM v']);
    });

    test('tırnak içindeki noktalı virgül ifadeyi bölmez', () {
      final result = TsqlTranslator.translate("SELECT 'a;b'; SELECT 2");
      expect(result, ["SELECT 'a;b'", 'SELECT 2']);
    });

    test('Stored Procedure anlaşılır hata verir', () {
      expect(
        () => TsqlTranslator.translate('CREATE PROCEDURE sp_x AS SELECT 1'),
        throwsA(isA<SqlSandboxException>()),
      );
    });

    test('EXEC ve transaction desteklenmez', () {
      expect(
        () => TsqlTranslator.translate('EXEC sp_x'),
        throwsA(isA<SqlSandboxException>()),
      );
      expect(
        () => TsqlTranslator.translate('BEGIN TRANSACTION'),
        throwsA(isA<SqlSandboxException>()),
      );
    });
  });
}
