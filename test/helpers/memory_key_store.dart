import 'dart:typed_data';

import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

/// Stands in for the Android Keystore.
class MemoryKeyStore implements WrappedDatabaseKeyStore {
  Uint8List? _key;

  @override
  Future<Uint8List?> readKey() async =>
      _key == null ? null : Uint8List.fromList(_key!);

  @override
  Future<void> writeKey(Uint8List key) async {
    _key = Uint8List.fromList(key);
  }
}
