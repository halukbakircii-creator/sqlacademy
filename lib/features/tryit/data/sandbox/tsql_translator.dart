import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';

/// T-SQL betiğini SQLite'ın çalıştırabileceği ifadelere çevirir.
///
/// Desteklenenler: `TOP n`, `GETDATE()`, `ISNULL`, `LEN`, `IDENTITY`, `GO`.
/// Desteklenmeyenler (Stored Procedure, Trigger vb.) için anlaşılır hata fırlatır.
abstract final class TsqlTranslator {
  static final List<(RegExp, String)> _unsupported = [
    (
      RegExp(r'\bCREATE\s+(OR\s+ALTER\s+)?PROC(EDURE)?\b', caseSensitive: false),
      'Stored Procedure bu editörde çalıştırılamaz (SQLite desteklemez). '
          'Bu konu anlatım ve quiz ile işlenir.',
    ),
    (
      RegExp(r'\bCREATE\s+(OR\s+ALTER\s+)?FUNCTION\b', caseSensitive: false),
      'User-Defined Function bu editörde çalıştırılamaz (SQLite desteklemez). '
          'Bu konu anlatım ve quiz ile işlenir.',
    ),
    (
      RegExp(r'\bCREATE\s+(OR\s+ALTER\s+)?TRIGGER\b', caseSensitive: false),
      'Trigger bu editörde çalıştırılamaz (SQLite söz dizimi farklıdır). '
          'Bu konu anlatım ve quiz ile işlenir.',
    ),
    (
      RegExp(r'\bEXEC(UTE)?\b', caseSensitive: false),
      'EXEC bu editörde desteklenmez (Stored Procedure yok).',
    ),
    (
      RegExp(
        r'\b(BEGIN\s+TRAN(SACTION)?|COMMIT|ROLLBACK)\b',
        caseSensitive: false,
      ),
      'Transaction komutları bu editörde çalıştırılamaz. '
          'Bu konu anlatım ve quiz ile işlenir.',
    ),
    (
      RegExp(r'\bDECLARE\s+@', caseSensitive: false),
      'Değişkenler (DECLARE @...) bu editörde desteklenmez.',
    ),
    (
      RegExp(r'\bTRUNCATE\s+TABLE\b', caseSensitive: false),
      'TRUNCATE TABLE yerine DELETE FROM kullanabilirsin.',
    ),
    (
      RegExp(r'\bTOP\s*\(?\s*\d+\s*\)?\s+PERCENT\b', caseSensitive: false),
      'TOP ... PERCENT bu editörde desteklenmez. TOP n kullanabilirsin.',
    ),
  ];

  /// Betiği ifadelere böler ve her birini SQLite'a çevirir.
  static List<String> translate(String script) {
    final normalized = script
        .split('\n')
        .map((line) => line.trim().toUpperCase() == 'GO' ? ';' : line)
        .join('\n');

    return _split(normalized).map(_translateStatement).toList();
  }

  static List<String> _split(String sql) {
    final result = <String>[];
    final buffer = StringBuffer();
    var inQuote = false;

    for (var i = 0; i < sql.length; i++) {
      final char = sql[i];
      if (char == "'") inQuote = !inQuote;
      if (char == ';' && !inQuote) {
        _flush(buffer, result);
      } else {
        buffer.write(char);
      }
    }
    _flush(buffer, result);
    return result;
  }

  static void _flush(StringBuffer buffer, List<String> result) {
    final statement = buffer.toString().trim();
    if (statement.isNotEmpty) result.add(statement);
    buffer.clear();
  }

  static String _translateStatement(String statement) {
    for (final (pattern, message) in _unsupported) {
      if (pattern.hasMatch(statement)) {
        throw SqlSandboxException(message);
      }
    }

    var sql = _translateTop(statement);
    sql = sql.replaceAll(
      RegExp(r'\bGETDATE\s*\(\s*\)', caseSensitive: false),
      'CURRENT_TIMESTAMP',
    );
    sql = sql.replaceAll(
      RegExp(r'\bISNULL\s*\(', caseSensitive: false),
      'IFNULL(',
    );
    sql = sql.replaceAll(
      RegExp(r'\bLEN\s*\(', caseSensitive: false),
      'LENGTH(',
    );
    sql = sql.replaceAll(
      RegExp(r'\bINT\s+IDENTITY\s*\(\s*\d+\s*,\s*\d+\s*\)', caseSensitive: false),
      'INTEGER',
    );
    sql = sql.replaceAll(
      RegExp(r'\bIDENTITY\s*\(\s*\d+\s*,\s*\d+\s*\)', caseSensitive: false),
      '',
    );
    return sql;
  }

  static String _translateTop(String sql) {
    final match = RegExp(
      r'\bSELECT\s+(DISTINCT\s+)?TOP\s*\(?\s*(\d+)\s*\)?\s+',
      caseSensitive: false,
    ).firstMatch(sql);
    if (match == null) return sql;

    final distinct = match.group(1) ?? '';
    final limit = match.group(2)!;
    final rewritten = sql.replaceRange(
      match.start,
      match.end,
      'SELECT $distinct',
    );
    return '$rewritten LIMIT $limit';
  }
}
