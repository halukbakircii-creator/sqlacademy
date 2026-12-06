/// Kullanıcıya gösterilebilecek SQL editörü hatası.
class SqlSandboxException implements Exception {
  const SqlSandboxException(this.message);

  final String message;

  @override
  String toString() => message;
}
