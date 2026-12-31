import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

class KeystoreWrappedDatabaseKeyStore implements WrappedDatabaseKeyStore {
  KeystoreWrappedDatabaseKeyStore({
    FlutterSecureStorage? storage,
    this.storageKey = keyDatabaseStorageKey,
  }) : _storage =
           storage ??
           const FlutterSecureStorage(
             aOptions: AndroidOptions(resetOnError: false),
           );

  static const keyDatabaseStorageKey = 'muon.key_database_key';
  static const appDatabaseStorageKey = 'muon.app_database_key';

  final String storageKey;
  final FlutterSecureStorage _storage;

  @override
  Future<Uint8List?> readKey() async {
    final stored = await _storage.read(key: storageKey);
    if (stored == null || stored.isEmpty) {
      return null;
    }
    return Uint8List.fromList(base64Decode(stored));
  }

  @override
  Future<void> writeKey(Uint8List key) {
    return _storage.write(key: storageKey, value: base64Encode(key));
  }
}
