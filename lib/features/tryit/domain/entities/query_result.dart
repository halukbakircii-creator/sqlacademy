/// Bir SQL çalıştırmasının sonucu: tablo verisi ya da bilgi mesajı.
class QueryResult {
  const QueryResult({
    this.columns = const [],
    this.rows = const [],
    this.message,
  });

  final List<String> columns;
  final List<List<Object?>> rows;
  final String? message;

  bool get hasTable => columns.isNotEmpty;
}
