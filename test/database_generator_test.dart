import 'package:flutter_test/flutter_test.dart';
import 'package:sqlacademy/features/tryit/domain/entities/generated_database.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';
import 'package:sqlacademy/features/tryit/domain/services/database_generator.dart';

void main() {
  group('DatabaseGenerator', () {
    test('girilen alan adedi kadar sütun üretir (Id dahil)', () {
      final db = DatabaseGenerator.generate(
        const DatabaseSpec(numericCount: 4, textCount: 2, rowCount: 5),
      );
      expect(db.columns.length, 1 + 4 + 2);
      expect(db.columns.where((c) => c.type == 'TEXT').length, 2);
      expect(
        db.columns.where((c) => c.type == 'INTEGER' || c.type == 'REAL').length,
        1 + 4,
      );
    });

    test('satır sayısı kadar örnek veri ekler', () {
      final db = DatabaseGenerator.generate(
        const DatabaseSpec(numericCount: 2, textCount: 2, rowCount: 100),
      );
      final inserts = db.statements.where((s) => s.startsWith('INSERT'));
      final tuples = inserts
          .map((s) => RegExp(r'\), \(').allMatches(s).length + 1)
          .fold<int>(0, (a, b) => a + b);
      expect(tuples, 100);
    });

    test('aynı girdi aynı veriyi üretir', () {
      const spec = DatabaseSpec(numericCount: 3, textCount: 3);
      expect(
        DatabaseGenerator.generate(spec).statements,
        DatabaseGenerator.generate(spec).statements,
      );
    });

    test('sütun adları benzersizdir (15 üstü için de)', () {
      final db = DatabaseGenerator.generate(
        const DatabaseSpec(numericCount: 15, textCount: 15, rowCount: 3),
      );
      final names = db.columns.map((c) => c.name.toLowerCase()).toSet();
      expect(names.length, db.columns.length);
    });

    test('geçersiz girdiler SqlSandboxException fırlatır', () {
      expect(
        () => DatabaseGenerator.generate(
          const DatabaseSpec(numericCount: 0, textCount: 0),
        ),
        throwsA(isA<SqlSandboxException>()),
      );
      expect(
        () => DatabaseGenerator.generate(
          const DatabaseSpec(numericCount: 16, textCount: 1),
        ),
        throwsA(isA<SqlSandboxException>()),
      );
      expect(
        () => DatabaseGenerator.generate(
          const DatabaseSpec(numericCount: 1, textCount: 1, rowCount: 0),
        ),
        throwsA(isA<SqlSandboxException>()),
      );
      expect(
        () => DatabaseGenerator.generate(
          const DatabaseSpec(
            numericCount: 1,
            textCount: 1,
            tableName: 'a b; DROP TABLE x',
          ),
        ),
        throwsA(isA<SqlSandboxException>()),
      );
    });
  });
}
