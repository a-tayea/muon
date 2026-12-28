import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/app_database_errors.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:sqlite3/common.dart';
import 'package:sqlite3/sqlite3.dart';

const _sqlitePlainHeader = 'SQLite format 3';

typedef CipherAvailabilityCheck = bool Function(CommonDatabase db);

/// Opens the app database encrypted. Throws if encryption is missing or the
/// file cannot be opened with the Keystore-wrapped key. Never uses plaintext.
Future<AppDatabase> openEncryptedAppDatabase({
  required String path,
  required WrappedDatabaseKeyStore keyStore,
  CipherAvailabilityCheck cipherAvailable = cipherLibraryAvailable,
}) async {
  _requireCipherLibrary(cipherAvailable);

  return _withKeyLock(path, () async {
    final file = File(path);
    final existedBefore = file.existsSync();
    final key = await _loadOrCreateAppDatabaseKey(
      keyStore: keyStore,
      databaseExists: file.existsSync(),
    );
    final rawKeyPragma = _rawKeyPragma(key);

    AppDatabase? database;
    try {
      database = AppDatabase(
        NativeDatabase.createInBackground(
          file,
          setup: (db) {
            applyAppDatabaseEncryption(
              db,
              rawKeyPragma: rawKeyPragma,
              cipherAvailable: cipherAvailable,
            );
          },
        ),
      );
      await database.customSelect('SELECT 1').get();
    } on AppDatabaseEncryptionMissing {
      await database?.close();
      _deleteFailedNewFile(file, existedBefore: existedBefore);
      rethrow;
    } catch (error) {
      await database?.close();
      if (_isEncryptionMissing(error)) {
        _deleteFailedNewFile(file, existedBefore: existedBefore);
        throw const AppDatabaseEncryptionMissing();
      }
      throw const AppDatabaseOpenFailed();
    }

    if (!file.existsSync() || hasPlainSqliteHeader(file)) {
      await database.close();
      _deleteFailedNewFile(file, existedBefore: existedBefore);
      throw const AppDatabaseEncryptionMissing();
    }
    return database;
  });
}

void _requireCipherLibrary(CipherAvailabilityCheck cipherAvailable) {
  final probe = sqlite3.openInMemory();
  try {
    if (!cipherAvailable(probe)) {
      throw const AppDatabaseEncryptionMissing();
    }
  } finally {
    probe.close();
  }
}

void _deleteFailedNewFile(File file, {required bool existedBefore}) {
  if (!existedBefore && file.existsSync()) {
    file.deleteSync();
  }
}

/// Start-up check used by the Drift setup callback and by tests.
void applyAppDatabaseEncryption(
  CommonDatabase db, {
  required String rawKeyPragma,
  CipherAvailabilityCheck cipherAvailable = cipherLibraryAvailable,
}) {
  if (!cipherAvailable(db)) {
    throw const AppDatabaseEncryptionMissing();
  }
  db.execute(rawKeyPragma);
  db.select('SELECT count(*) FROM sqlite_master;');
}

bool cipherLibraryAvailable(CommonDatabase db) {
  return db.select('PRAGMA cipher;').isNotEmpty;
}

bool hasPlainSqliteHeader(File file) {
  if (!file.existsSync()) {
    return false;
  }
  final raf = file.openSync();
  try {
    final bytes = raf.readSync(_sqlitePlainHeader.length);
    if (bytes.length < _sqlitePlainHeader.length) {
      return false;
    }
    return String.fromCharCodes(bytes) == _sqlitePlainHeader;
  } finally {
    raf.closeSync();
  }
}

Future<T> _withKeyLock<T>(String dbPath, Future<T> Function() action) async {
  final lockFile = File('$dbPath.lock');
  await lockFile.parent.create(recursive: true);
  final raf = await lockFile.open(mode: FileMode.write);
  try {
    await _lockExclusive(raf);
    return await action();
  } finally {
    try {
      await raf.unlock();
    } on FileSystemException {
      // Unlock can fail if the process is already tearing the file down.
    }
    await raf.close();
  }
}

Future<void> _lockExclusive(RandomAccessFile raf) async {
  final deadline = DateTime.now().add(const Duration(seconds: 15));
  while (true) {
    try {
      await raf.lock(FileLock.exclusive);
      return;
    } on FileSystemException {
      if (DateTime.now().isAfter(deadline)) {
        rethrow;
      }
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }
}

bool _isEncryptionMissing(Object error) {
  return error is AppDatabaseEncryptionMissing ||
      error.toString().contains('AppDatabaseEncryptionMissing');
}

Future<Uint8List> _loadOrCreateAppDatabaseKey({
  required WrappedDatabaseKeyStore keyStore,
  required bool databaseExists,
}) async {
  final existing = await keyStore.readKey();
  if (existing != null) {
    if (existing.length != 32) {
      throw const AppDatabaseOpenFailed();
    }
    return existing;
  }
  if (databaseExists) {
    throw const AppDatabaseOpenFailed();
  }
  final created = _randomKey();
  await keyStore.writeKey(created);
  final stored = await keyStore.readKey();
  if (stored == null || stored.length != 32) {
    throw const AppDatabaseOpenFailed();
  }
  return stored;
}

Uint8List _randomKey() {
  final random = Random.secure();
  return Uint8List.fromList(List<int>.generate(32, (_) => random.nextInt(256)));
}

String _rawKeyPragma(Uint8List key) {
  final hex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return "PRAGMA key = \"x'$hex'\";";
}
