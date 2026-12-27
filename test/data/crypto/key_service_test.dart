import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/data/crypto/mls_group_config.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:openmls/openmls.dart';

void main() {
  late Directory dir;
  late String dbPath;
  late MemoryWrappedDatabaseKeyStore keyStore;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_keys_');
    dbPath = '${dir.path}${Platform.pathSeparator}keys.db';
    keyStore = MemoryWrappedDatabaseKeyStore();
  });

  tearDown(() async {
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('work runs in order', () async {
    final service = MlsKeyService(dbPath: dbPath, keyStore: keyStore);
    await service.open();
    final order = <int>[];

    final first = service.enqueue(() async {
      await Future<void>.delayed(const Duration(milliseconds: 40));
      order.add(1);
    });
    final second = service.enqueue(() async {
      order.add(2);
    });
    final third = service.enqueue(() async {
      order.add(3);
    });

    await Future.wait([first, second, third]);
    expect(order, [1, 2, 3]);
    await service.close();
  });

  test('a second opener is refused by the real database lock', () async {
    final first = MlsKeyService(dbPath: dbPath, keyStore: keyStore);
    await first.open();
    final key = await keyStore.readKey();
    expect(key, isNotNull);

    final sw = Stopwatch()..start();
    final result = await Isolate.run(
      () => _openInOtherIsolate(dbPath, Uint8List.fromList(key!)),
    );
    final waited = sw.elapsedMilliseconds;

    expect(result, 'REFUSED');
    expect(waited, greaterThanOrEqualTo(4000));

    await first.close();
    final after = await Isolate.run(
      () => _openInOtherIsolate(dbPath, Uint8List.fromList(key!)),
    );
    expect(after, 'OPENED');
  }, timeout: const Timeout(Duration(seconds: 20)));

  test('a message opens after closing and reopening', () async {
    final prepared = await _prepareRecipient(dbPath, keyStore);
    final service = MlsKeyService(dbPath: dbPath, keyStore: keyStore);

    await service.open();
    final first = await service.openMessage(
      groupId: prepared.groupId,
      messageBytes: prepared.firstMessage,
    );
    expect(utf8.decode(first), 'first');
    await service.close();

    await service.open();
    final second = await service.openMessage(
      groupId: prepared.groupId,
      messageBytes: prepared.secondMessage,
    );
    expect(utf8.decode(second), 'second');
    await service.close();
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

    final service = MlsKeyService(dbPath: dbPath, keyStore: keyStore);
    await service.open();
    await service.close();

    final key = (await keyStore.readKey())!;
    final keyB64 = base64Encode(key);
    final keyHex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    final logText = logs.join('\n');
    expect(logText.contains(keyB64), isFalse);
    expect(logText.contains(keyHex), isFalse);
    expect(_containsBytes(utf8.encode(logText), key), isFalse);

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

class _PreparedChat {
  _PreparedChat({
    required this.groupId,
    required this.firstMessage,
    required this.secondMessage,
  });

  final Uint8List groupId;
  final Uint8List firstMessage;
  final Uint8List secondMessage;
}

Future<String> _openInOtherIsolate(String dbPath, Uint8List key) async {
  final store = MemoryWrappedDatabaseKeyStore();
  await store.writeKey(key);
  final service = MlsKeyService(dbPath: dbPath, keyStore: store);
  try {
    await service.open();
    await service.close();
    return 'OPENED';
  } on KeyDatabaseRefused {
    return 'REFUSED';
  }
}

Future<_PreparedChat> _prepareRecipient(
  String dbPath,
  MemoryWrappedDatabaseKeyStore keyStore,
) async {
  await Openmls.init();
  final key = Uint8List.fromList(
    List<int>.generate(32, (i) => i + 1),
  );
  await keyStore.writeKey(key);

  final suite = mlsCiphersuite;
  final config = muonMlsGroupConfig();
  final senderKeys = MlsSignatureKeyPair.generate(ciphersuite: suite);
  final recipientKeys = MlsSignatureKeyPair.generate(ciphersuite: suite);
  final senderSigner = serializeSigner(
    ciphersuite: suite,
    privateKey: senderKeys.privateKey(),
    publicKey: senderKeys.publicKey(),
  );
  final recipientSigner = serializeSigner(
    ciphersuite: suite,
    privateKey: recipientKeys.privateKey(),
    publicKey: recipientKeys.publicKey(),
  );

  final sender = await MlsEngine.create(
    dbPath: ':memory:',
    encryptionKey: List<int>.generate(32, (i) => 32 - i),
  );
  final recipient = await MlsEngine.create(
    dbPath: dbPath,
    encryptionKey: key,
  );

  final group = await sender.createGroup(
    config: config,
    signerBytes: senderSigner,
    credentialIdentity: utf8.encode('sender'),
    signerPublicKey: senderKeys.publicKey(),
  );
  final recipientPackage = await recipient.createKeyPackage(
    ciphersuite: suite,
    signerBytes: recipientSigner,
    credentialIdentity: utf8.encode('recipient'),
    signerPublicKey: recipientKeys.publicKey(),
  );
  final add = await sender.addMembers(
    groupIdBytes: group.groupId,
    signerBytes: senderSigner,
    keyPackagesBytes: [recipientPackage.keyPackageBytes],
  );
  await sender.mergePendingCommit(groupIdBytes: group.groupId);
  await recipient.joinGroupFromWelcome(
    config: config,
    welcomeBytes: add.welcome,
  );

  final first = await sender.createMessage(
    groupIdBytes: group.groupId,
    signerBytes: senderSigner,
    message: utf8.encode('first'),
  );
  final second = await sender.createMessage(
    groupIdBytes: group.groupId,
    signerBytes: senderSigner,
    message: utf8.encode('second'),
  );

  await recipient.close();
  await sender.close();

  return _PreparedChat(
    groupId: Uint8List.fromList(group.groupId),
    firstMessage: first.ciphertext,
    secondMessage: second.ciphertext,
  );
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
