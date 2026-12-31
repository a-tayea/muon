/// sqlite3mc is missing, so the app database would open as plaintext.
class AppDatabaseEncryptionMissing implements Exception {
  const AppDatabaseEncryptionMissing();

  @override
  String toString() => 'AppDatabaseEncryptionMissing';
}

/// The encrypted app database could not be opened. Never fall back to plaintext.
class AppDatabaseOpenFailed implements Exception {
  const AppDatabaseOpenFailed();

  @override
  String toString() => 'AppDatabaseOpenFailed';
}
