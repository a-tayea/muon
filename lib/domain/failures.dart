class KeyDatabaseRefused implements Exception {
  const KeyDatabaseRefused();

  @override
  String toString() => 'KeyDatabaseRefused';
}

class KeyServiceClosed implements Exception {
  const KeyServiceClosed();

  @override
  String toString() => 'KeyServiceClosed';
}
