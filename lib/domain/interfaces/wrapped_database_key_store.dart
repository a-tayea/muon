import 'dart:typed_data';

abstract class WrappedDatabaseKeyStore {
  Future<Uint8List?> readKey();

  Future<void> writeKey(Uint8List key);
}
