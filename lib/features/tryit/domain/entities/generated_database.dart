/// Kullanıcının girdiği veritabanı oluşturma isteği.
class DatabaseSpec {
  const DatabaseSpec({
    required this.numericCount,
    required this.textCount,
    this.rowCount = 20,
    this.tableName = defaultTableName,
  });

  static const String defaultTableName = 'Ornek';
  static const int maxFieldCount = 15;
  static const int maxRowCount = 100;

  /// Sayısal alan adedi (INTEGER / REAL karışık).
  final int numericCount;

  /// Metinsel alan adedi (TEXT).
  final int textCount;

  /// Tabloya eklenecek örnek satır sayısı.
  final int rowCount;

  final String tableName;
}

/// Tablodaki bir sütunun adı ve tipi.
class GeneratedColumn {
  const GeneratedColumn({required this.name, required this.type});

  final String name;
  final String type;
}

/// Oluşturulan veritabanının özeti ve çalıştırılacak SQL ifadeleri.
class GeneratedDatabase {
  const GeneratedDatabase({
    required this.tableName,
    required this.columns,
    required this.rowCount,
    required this.statements,
  });

  final String tableName;
  final List<GeneratedColumn> columns;
  final int rowCount;
  final List<String> statements;

  String get defaultQuery => 'SELECT * FROM $tableName;';
}
