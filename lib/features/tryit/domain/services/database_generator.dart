import 'dart:math';

import 'package:sqlacademy/features/tryit/domain/entities/generated_database.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';

/// Sayısal ve metinsel alan adedinden, örnek verili bir tablo üretir.
///
/// Aynı girdi her zaman aynı veriyi üretir (sabit tohumlu rastgelelik).
abstract final class DatabaseGenerator {
  static final RegExp _validName = RegExp(r'^[A-Za-z_][A-Za-z0-9_]{0,29}$');

  static const List<_NumericField> _numericFields = [
    _NumericField('Yas', false, 18, 65),
    _NumericField('Maas', true, 17000, 90000),
    _NumericField('Puan', true, 0, 100),
    _NumericField('Miktar', false, 1, 50),
    _NumericField('Fiyat', true, 10, 1500),
    _NumericField('Stok', false, 0, 500),
    _NumericField('Boy', false, 150, 200),
    _NumericField('Kilo', false, 45, 110),
    _NumericField('Yil', false, 1990, 2026),
    _NumericField('Indirim', true, 0, 40),
    _NumericField('Not1', false, 0, 100),
    _NumericField('Not2', false, 0, 100),
    _NumericField('Kat', false, 1, 20),
    _NumericField('Oda', false, 1, 12),
    _NumericField('Mesafe', true, 1, 900),
  ];

  static const List<_TextField> _textFields = [
    _TextField('Ad', [
      'Ayşe', 'Mehmet', 'Elif', 'Can', 'Zeynep', 'Burak', 'Selin', 'Emre',
      'Deniz', 'Ahmet', 'Merve', 'Kerem',
    ]),
    _TextField('Soyad', [
      'Yılmaz', 'Demir', 'Kaya', 'Öztürk', 'Arslan', 'Şahin', 'Çelik',
      'Aydın', 'Koç', 'Polat',
    ]),
    _TextField('Sehir', [
      'Ankara', 'Istanbul', 'Izmir', 'Bursa', 'Antalya', 'Siirt', 'Konya',
      'Adana', 'Trabzon',
    ]),
    _TextField('Meslek', [
      'Mühendis', 'Öğretmen', 'Doktor', 'Avukat', 'Yazılımcı', 'Hemşire',
      'Mimar', 'Şef',
    ]),
    _TextField('Departman', [
      'Satış', 'Muhasebe', 'Yazılım', 'İK', 'Üretim', 'Pazarlama',
    ]),
    _TextField('Ulke', ['Turkey', 'Germany', 'France', 'UK', 'USA', 'Italy']),
    _TextField('Renk', ['Kırmızı', 'Mavi', 'Yeşil', 'Siyah', 'Beyaz', 'Sarı']),
    _TextField('Urun', [
      'Zeytinyağı', 'Çay', 'Kahve', 'Bal', 'Peynir', 'Fındık', 'Lokum',
    ]),
    _TextField('Kategori', ['Gıda', 'Giyim', 'Teknoloji', 'Kitap', 'Spor']),
    _TextField('Durum', ['Aktif', 'Pasif', 'Beklemede', 'Tamamlandı']),
    _TextField('Marka', ['Alfa', 'Beta', 'Gama', 'Delta', 'Sigma']),
    _TextField('Cinsiyet', ['Kadın', 'Erkek']),
    _TextField('Okul', ['ODTÜ', 'İTÜ', 'Boğaziçi', 'Ege', 'Hacettepe']),
    _TextField('Bolum', ['Bilgisayar', 'Elektrik', 'Makine', 'İnşaat']),
    _TextField('Yorum', ['Çok iyi', 'İyi', 'Orta', 'Geliştirilmeli']),
  ];

  /// Girdiyi doğrular; geçersizse [SqlSandboxException] fırlatır.
  static void validate(DatabaseSpec spec) {
    const limit = DatabaseSpec.maxFieldCount;
    if (spec.numericCount < 0 || spec.numericCount > limit) {
      throw const SqlSandboxException(
        'Sayısal alan adedi 0 ile ${DatabaseSpec.maxFieldCount} arasında olmalı.',
      );
    }
    if (spec.textCount < 0 || spec.textCount > limit) {
      throw const SqlSandboxException(
        'Metinsel alan adedi 0 ile ${DatabaseSpec.maxFieldCount} arasında olmalı.',
      );
    }
    if (spec.numericCount + spec.textCount == 0) {
      throw const SqlSandboxException(
        'En az bir sayısal ya da metinsel alan girmelisin.',
      );
    }
    if (spec.rowCount < 1 || spec.rowCount > DatabaseSpec.maxRowCount) {
      throw const SqlSandboxException(
        'Satır sayısı 1 ile ${DatabaseSpec.maxRowCount} arasında olmalı.',
      );
    }
    if (!_validName.hasMatch(spec.tableName)) {
      throw const SqlSandboxException(
        'Tablo adı harf veya _ ile başlamalı; yalnızca harf, rakam ve _ '
        'içerebilir (en fazla 30 karakter).',
      );
    }
  }

  static GeneratedDatabase generate(DatabaseSpec spec) {
    validate(spec);
    final random = Random(42);

    final numeric = <_NumericColumn>[
      for (var i = 0; i < spec.numericCount; i++) _numericColumn(i),
    ];
    final text = <_TextColumn>[
      for (var i = 0; i < spec.textCount; i++) _textColumn(i),
    ];

    final columns = <GeneratedColumn>[
      const GeneratedColumn(name: 'Id', type: 'INTEGER'),
      ...text.map((c) => GeneratedColumn(name: c.name, type: 'TEXT')),
      ...numeric.map(
        (c) => GeneratedColumn(name: c.name, type: c.isReal ? 'REAL' : 'INTEGER'),
      ),
    ];

    final create = StringBuffer('CREATE TABLE ${spec.tableName} (')
      ..write('Id INTEGER PRIMARY KEY');
    for (final column in columns.skip(1)) {
      create.write(', ${column.name} ${column.type}');
    }
    create.write(')');

    final names = columns.map((c) => c.name).join(', ');
    final statements = <String>[create.toString()];

    const chunk = 50;
    for (var start = 0; start < spec.rowCount; start += chunk) {
      final end = min(start + chunk, spec.rowCount);
      final tuples = <String>[];
      for (var row = start; row < end; row++) {
        final values = <String>[
          '${row + 1}',
          for (final c in text) _quote(c.valueAt(row, random)),
          for (final c in numeric) c.valueAt(random),
        ];
        tuples.add('(${values.join(', ')})');
      }
      statements.add(
        'INSERT INTO ${spec.tableName} ($names) VALUES ${tuples.join(', ')}',
      );
    }

    return GeneratedDatabase(
      tableName: spec.tableName,
      columns: columns,
      rowCount: spec.rowCount,
      statements: statements,
    );
  }

  static _NumericColumn _numericColumn(int index) {
    if (index < _numericFields.length) {
      final f = _numericFields[index];
      return _NumericColumn(f.name, f.isReal, f.min, f.max);
    }
    final n = index - _numericFields.length + 1;
    return _NumericColumn('Sayi$n', index.isEven, 1, 1000);
  }

  static _TextColumn _textColumn(int index) {
    if (index < _textFields.length) {
      final f = _textFields[index];
      return _TextColumn(f.name, f.values);
    }
    final n = index - _textFields.length + 1;
    return _TextColumn('Metin$n', const []);
  }

  static String _quote(String value) => "'${value.replaceAll("'", "''")}'";
}

class _NumericField {
  const _NumericField(this.name, this.isReal, this.min, this.max);

  final String name;
  final bool isReal;
  final num min;
  final num max;
}

class _TextField {
  const _TextField(this.name, this.values);

  final String name;
  final List<String> values;
}

class _NumericColumn {
  const _NumericColumn(this.name, this.isReal, this.min, this.max);

  final String name;
  final bool isReal;
  final num min;
  final num max;

  String valueAt(Random random) {
    final span = (max - min).toDouble();
    if (isReal) {
      final value = min + random.nextDouble() * span;
      return value.toStringAsFixed(2);
    }
    return '${min.toInt() + random.nextInt(span.toInt() + 1)}';
  }
}

class _TextColumn {
  const _TextColumn(this.name, this.pool);

  final String name;
  final List<String> pool;

  String valueAt(int row, Random random) {
    if (pool.isEmpty) return '${name}_${row + 1}';
    return pool[random.nextInt(pool.length)];
  }
}
