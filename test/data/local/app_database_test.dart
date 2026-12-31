import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/app_database_errors.dart';
import 'package:muon/data/local/open_app_database.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory dir;
  late String dbPath;
  late MemoryWrappedDatabaseKeyStore keyStore;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_app_db_');
    dbPath = '${dir.path}${Platform.pathSeparator}app.db';
    keyStore = MemoryWrappedDatabaseKeyStore();
  });

  tearDown(() async {
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('opens with the key and reads after reopening', () async {
    final first = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: keyStore,
    );
    await first.customSelect('SELECT 1').get();
    await first.close();

    expect(File(dbPath).existsSync(), isTrue);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);

    final second = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: keyStore,
    );
    final rows = await second.customSelect('SELECT 1 AS n').get();
    expect(rows, isNotEmpty);
    await second.close();
  });

  test('refuses to open without the key', () async {
    final database = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: keyStore,
    );
    await database.close();

    final raw = sqlite3.open(dbPath);
    addTearDown(raw.close);
    expect(
      () => raw.select('SELECT count(*) FROM sqlite_master;'),
      throwsA(anything),
    );

    final emptyStore = MemoryWrappedDatabaseKeyStore();
    await expectLater(
      openEncryptedAppDatabase(path: dbPath, keyStore: emptyStore),
      throwsA(isA<AppDatabaseOpenFailed>()),
    );
  });

  test('missing encryption stops start-up', () async {
    await expectLater(
      openEncryptedAppDatabase(
        path: dbPath,
        keyStore: keyStore,
        cipherAvailable: (_) => false,
      ),
      throwsA(isA<AppDatabaseEncryptionMissing>()),
    );
    expect(File(dbPath).existsSync(), isFalse);
    expect(await keyStore.readKey(), isNull);
  });

  test('the app database key is separate from the key-database key', () {
    expect(
      KeystoreWrappedDatabaseKeyStore.appDatabaseStorageKey,
      isNot(KeystoreWrappedDatabaseKeyStore.keyDatabaseStorageKey),
    );
  });

  test('the database key appears in no log or plain file', () async {
    final logs = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) {
        logs.add(message);
      }
    };
    addTearDown(() => debugPrint = original);

    final database = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: keyStore,
    );
    await database.close();

    final key = (await keyStore.readKey())!;
    final keyB64 = base64Encode(key);
    final keyHex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    final logText = logs.join('\n');
    expect(logText.contains(keyB64), isFalse);
    expect(logText.contains(keyHex), isFalse);

    for (final entity in dir.listSync(recursive: true)) {
      if (entity is! File) {
        continue;
      }
      final bytes = await entity.readAsBytes();
      expect(
        _containsBytes(bytes, key),
        isFalse,
        reason: '${entity.path} contains the raw database key',
      );
      final asText = utf8.decode(bytes, allowMalformed: true);
      expect(asText.contains(keyB64), isFalse);
      expect(asText.contains(keyHex), isFalse);
    }
  });

  test('two first opens share one key', () async {
    final opened = await Future.wait([
      openEncryptedAppDatabase(path: dbPath, keyStore: keyStore),
      openEncryptedAppDatabase(path: dbPath, keyStore: keyStore),
    ]);
    addTearDown(() async {
      await opened[0].close();
      await opened[1].close();
    });

    await opened[0].customSelect('SELECT 1').get();
    await opened[1].customSelect('SELECT 1').get();
    expect(await keyStore.readKey(), isNotNull);
    expect((await keyStore.readKey())!.length, 32);
  });

  test('two isolate first opens share one key', () async {
    final keyPath = '${dir.path}${Platform.pathSeparator}app.key';
    final firstReady = '${dir.path}${Platform.pathSeparator}ready.1';
    final secondReady = '${dir.path}${Platform.pathSeparator}ready.2';
    final firstMissing = '${dir.path}${Platform.pathSeparator}missing.1';
    final secondMissing = '${dir.path}${Platform.pathSeparator}missing.2';
    final firstLocking = '${dir.path}${Platform.pathSeparator}locking.1';
    final secondLocking = '${dir.path}${Platform.pathSeparator}locking.2';
    final keys = await Future.wait([
      Isolate.run(
        () => _firstOpenKeyInIsolate(
          dbPath,
          keyPath,
          firstReady,
          secondReady,
          firstLocking,
          secondLocking,
          firstMissing,
          secondMissing,
        ),
      ),
      Isolate.run(
        () => _firstOpenKeyInIsolate(
          dbPath,
          keyPath,
          secondReady,
          firstReady,
          secondLocking,
          firstLocking,
          secondMissing,
          firstMissing,
        ),
      ),
    ]);
    expect(keys[0], keys[1]);
    expect(keys[0], hasLength(32));
    expect(File('$keyPath.writes').existsSync(), isTrue);
    expect(File('$keyPath.writes').readAsLinesSync(), hasLength(1));
    expect(
      File(firstMissing).existsSync() && File(secondMissing).existsSync(),
      isFalse,
      reason: 'both isolates observed a missing key, so the OS lock did not serialize first open',
    );

    final reopened = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: FileWrappedDatabaseKeyStore(File(keyPath)),
    );
    addTearDown(reopened.close);
    await reopened.customSelect('SELECT 1').get();
  });

  test('the app and the push handler can write at the same time', () async {
    final keyPath = '${dir.path}${Platform.pathSeparator}app.key';
    final first = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: FileWrappedDatabaseKeyStore(File(keyPath)),
    );
    await first.close();

    await Future.wait([
      Isolate.run(() => _writeBlocks(dbPath, keyPath, 'app')),
      Isolate.run(() => _writeBlocks(dbPath, keyPath, 'handler')),
    ]);

    final reopened = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: FileWrappedDatabaseKeyStore(File(keyPath)),
    );
    addTearDown(reopened.close);
    expect(await reopened.select(reopened.blocks).get(), hasLength(400));
    final mode =
        await reopened.customSelect('PRAGMA journal_mode').getSingle();
    expect(mode.data.values.single, 'wal');
  });

  test('a write waits for another connection to release the lock', () async {
    final database = await openEncryptedAppDatabase(
      path: dbPath,
      keyStore: keyStore,
    );
    addTearDown(database.close);

    final key = (await keyStore.readKey())!;
    final hex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    final holder = sqlite3.open(dbPath);
    addTearDown(holder.close);
    applyAppDatabaseEncryption(holder, rawKeyPragma: "PRAGMA key = \"x'$hex'\";");

    holder.execute('BEGIN IMMEDIATE');
    final release = Timer(
      const Duration(seconds: 1),
      () => holder.execute('COMMIT'),
    );
    addTearDown(release.cancel);

    final waited = Stopwatch()..start();
    await database.transaction(() async {
      await database.into(database.blocks).insert(
            BlocksCompanion.insert(
              id: 'waited',
              shownName: 'waited',
              createdAt: DateTime.utc(2026, 12, 28),
            ),
          );
    });

    // Without this the test would pass even if the lock had never been held.
    expect(waited.elapsed, greaterThan(const Duration(milliseconds: 500)));
    expect(await database.select(database.blocks).get(), hasLength(1));
  });

  test('wiring opens the encrypted app database', () {
    final source = File('lib/app/wiring.dart').readAsStringSync();
    expect(source, contains('openEncryptedAppDatabase'));
    expect(source, contains('appDatabaseStorageKey'));
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('source: sqlite3mc'),
    );
    expect(
      File('pubspec.yaml')
          .readAsStringSync()
          .contains('sqlcipher_flutter_libs'),
      isFalse,
    );
    expect(
      File('pubspec.yaml').readAsStringSync().contains('drift_flutter'),
      isFalse,
    );
  });
}

Future<List<int>> _firstOpenKeyInIsolate(
  String dbPath,
  String keyPath,
  String readyPath,
  String peerReadyPath,
  String lockingPath,
  String peerLockingPath,
  String missingPath,
  String peerMissingPath,
) async {
  await File(readyPath).writeAsString('1', flush: true);
  await _waitForFile(
    peerReadyPath,
    timeout: const Duration(seconds: 10),
    message: 'peer isolate did not start',
  );

  final keyStore = FileWrappedDatabaseKeyStore(
    File(keyPath),
    peerLockingPath: peerLockingPath,
    missingPath: missingPath,
    peerMissingPath: peerMissingPath,
  );
  await File(lockingPath).writeAsString('1', flush: true);
  final database = await openEncryptedAppDatabase(
    path: dbPath,
    keyStore: keyStore,
  );
  await database.customSelect('SELECT 1').get();
  await database.close();
  return (await keyStore.readKey())!.toList();
}

Future<void> _writeBlocks(String dbPath, String keyPath, String writer) async {
  final database = await openEncryptedAppDatabase(
    path: dbPath,
    keyStore: FileWrappedDatabaseKeyStore(File(keyPath)),
  );
  for (var i = 0; i < 200; i++) {
    await database.transaction(() async {
      await database.select(database.blocks).get();
      await database.into(database.blocks).insert(
            BlocksCompanion.insert(
              id: '$writer-$i',
              shownName: writer,
              createdAt: DateTime.utc(2026, 12, 28),
            ),
          );
    });
  }
  await database.close();
}

class FileWrappedDatabaseKeyStore implements WrappedDatabaseKeyStore {
  FileWrappedDatabaseKeyStore(
    this.file, {
    this.peerLockingPath,
    this.missingPath,
    this.peerMissingPath,
  });

  final File file;
  final String? peerLockingPath;
  final String? missingPath;
  final String? peerMissingPath;

  @override
  Future<Uint8List?> readKey() async {
    final existing = await _readStoredKey();
    if (existing != null) {
      return existing;
    }
    final peerLocking = peerLockingPath;
    final ownMissing = missingPath;
    final peerMissing = peerMissingPath;
    if (peerLocking == null || ownMissing == null || peerMissing == null) {
      return null;
    }

    await File(ownMissing).writeAsString('1', flush: true);
    await _waitForFile(
      peerLocking,
      timeout: const Duration(seconds: 10),
      message: 'peer isolate did not reach the open lock',
    );
    await _waitForFile(
      peerMissing,
      timeout: const Duration(seconds: 10),
      message: null,
    );
    return _readStoredKey();
  }

  Future<Uint8List?> _readStoredKey() async {
    if (!file.existsSync()) {
      return null;
    }
    final stored = await file.readAsString();
    if (stored.isEmpty) {
      return null;
    }
    return Uint8List.fromList(base64Decode(stored));
  }

  @override
  Future<void> writeKey(Uint8List key) async {
    await file.writeAsString(base64Encode(key), flush: true);
    await File('${file.path}.writes').writeAsString(
      'write\n',
      mode: FileMode.append,
      flush: true,
    );
  }
}

Future<void> _waitForFile(
  String path, {
  required Duration timeout,
  required String? message,
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!File(path).existsSync()) {
    if (DateTime.now().isAfter(deadline)) {
      if (message != null) {
        throw StateError(message);
      }
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

class MemoryWrappedDatabaseKeyStore implements WrappedDatabaseKeyStore {
  Uint8List? _key;

  @override
  Future<Uint8List?> readKey() async =>
      _key == null ? null : Uint8List.fromList(_key!);

  @override
  Future<void> writeKey(Uint8List key) async {
    _key = Uint8List.fromList(key);
  }
}

bool _containsBytes(List<int> haystack, List<int> needle) {
  if (needle.isEmpty || haystack.length < needle.length) {
    return false;
  }
  for (var i = 0; i <= haystack.length - needle.length; i++) {
    var match = true;
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) {
        match = false;
        break;
      }
    }
    if (match) {
      return true;
    }
  }
  return false;
}
