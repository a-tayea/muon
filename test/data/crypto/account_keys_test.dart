import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/data/crypto/mls_group_config.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/failures.dart';
import 'package:openmls/openmls.dart';

import '../../helpers/memory_key_store.dart';

const _account = '00000000-0000-4000-8000-000000000001';

void main() {
  late Directory dir;
  late String dbPath;
  late MemoryKeyStore keyStore;
  late MlsKeyService service;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_account_keys_');
    dbPath = '${dir.path}${Platform.pathSeparator}keys.db';
    keyStore = MemoryKeyStore();
    service = MlsKeyService(dbPath: dbPath, keyStore: keyStore);
    await service.ensureOpen();
  });

  tearDown(() async {
    await service.close();
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  Future<NewKeyPackages> packages(
    AccountKeys keys, {
    int singleUse = 0,
    bool lastResort = false,
  }) {
    return service.createKeyPackages(
      accountId: _account,
      keys: keys,
      singleUse: singleUse,
      lastResort: lastResort,
    );
  }

  test('account keys are new every time', () async {
    final first = await service.createAccountKeys();
    final second = await service.createAccountKeys();

    expect(first.identityPrivateKey, hasLength(32));
    expect(first.identityPublicKey, hasLength(32));
    expect(first.circleDataKey, hasLength(32));
    expect(second.identityPrivateKey, isNot(first.identityPrivateKey));
    expect(second.circleDataKey, isNot(first.circleDataKey));
  });

  test('20 packages and a last resort are made, all different', () async {
    final keys = await service.createAccountKeys();

    final made = await packages(keys, singleUse: 20, lastResort: true);

    final all = [...made.singleUse, made.lastResort!];
    expect(made.singleUse, hasLength(20));
    expect({for (final one in all) base64Encode(one)}, hasLength(21));
    for (final one in all) {
      expect(_contains(one, keys.identityPrivateKey), isFalse);
      expect(_contains(one, keys.circleDataKey), isFalse);
    }
  });

  test('none are made when none are asked for', () async {
    final keys = await service.createAccountKeys();

    final made = await packages(keys);

    expect(made.singleUse, isEmpty);
    expect(made.lastResort, isNull);
  });

  test(
    'a package starts a chat under the account ID and the identity key',
    () async {
      final keys = await service.createAccountKeys();
      final made = await packages(keys, singleUse: 1);
      final sender = await _Sender.create();
      addTearDown(sender.close);

      final welcome = await sender.invite(made.singleUse.single);
      await service.joinGroup(welcome.welcome);

      final members = await sender.engine.groupMembers(
        groupIdBytes: welcome.groupId,
      );
      final recipient = members.singleWhere((member) => member.index != 0);
      expect(recipient.signatureKey, keys.identityPublicKey);
      expect(
        utf8.decode(
          MlsCredential.deserialize(bytes: recipient.credential).identity(),
        ),
        _account,
      );
    },
  );

  test('the private part of a single-use package works once', () async {
    final keys = await service.createAccountKeys();
    final made = await packages(keys, singleUse: 1);
    final sender = await _Sender.create();
    addTearDown(sender.close);

    await service.joinGroup(
      (await sender.invite(made.singleUse.single)).welcome,
    );
    final again = await sender.invite(made.singleUse.single);

    await expectLater(service.joinGroup(again.welcome), throwsA(anything));
  });

  test('the last resort keeps working', () async {
    final keys = await service.createAccountKeys();
    final made = await packages(keys, lastResort: true);
    final sender = await _Sender.create();
    addTearDown(sender.close);

    await service.joinGroup((await sender.invite(made.lastResort!)).welcome);
    final again = await sender.invite(made.lastResort!);

    await expectLater(service.joinGroup(again.welcome), completes);
  });

  test('ensureOpen on an open service does nothing', () async {
    await expectLater(service.ensureOpen(), completes);
    await expectLater(service.createAccountKeys(), completes);
  });

  test('a closed service refuses to make keys', () async {
    final closed = MlsKeyService(dbPath: dbPath, keyStore: keyStore);

    await expectLater(
      closed.createAccountKeys(),
      throwsA(isA<KeyServiceClosed>()),
    );
  });

  test('ensureOpen waits for another holder to let go', () async {
    final other = _openElsewhere(dbPath, (await keyStore.readKey())!);
    // Longer than one refusal, so a single try would fail.
    await Future<void>.delayed(const Duration(seconds: 7));
    await service.close();

    expect(await other, 'OPENED');
  }, timeout: const Timeout(Duration(seconds: 40)));
}

/// Kept outside the test so the isolate is sent only the path and the key.
Future<String> _openElsewhere(String dbPath, Uint8List key) {
  return Isolate.run(() => _openFromAnotherIsolate(dbPath, key));
}

Future<String> _openFromAnotherIsolate(String dbPath, Uint8List key) async {
  final store = MemoryKeyStore();
  await store.writeKey(key);
  final service = MlsKeyService(dbPath: dbPath, keyStore: store);
  try {
    await service.ensureOpen();
    await service.close();
    return 'OPENED';
  } on KeyDatabaseRefused {
    return 'REFUSED';
  }
}

/// Someone else, who claims a package and starts a chat with it.
class _Sender {
  _Sender._(this.engine, this._signer, this._publicKey);

  final MlsEngine engine;
  final Uint8List _signer;
  final Uint8List _publicKey;

  static Future<_Sender> create() async {
    final pair = MlsSignatureKeyPair.generate(ciphersuite: mlsCiphersuite);
    final engine = await MlsEngine.create(
      dbPath: ':memory:',
      encryptionKey: List<int>.generate(32, (i) => i),
    );
    return _Sender._(
      engine,
      serializeSigner(
        ciphersuite: mlsCiphersuite,
        privateKey: pair.privateKey(),
        publicKey: pair.publicKey(),
      ),
      pair.publicKey(),
    );
  }

  Future<({Uint8List groupId, Uint8List welcome})> invite(
    Uint8List keyPackage,
  ) async {
    final group = await engine.createGroup(
      config: muonMlsGroupConfig(),
      signerBytes: _signer,
      credentialIdentity: utf8.encode('sender'),
      signerPublicKey: _publicKey,
    );
    final added = await engine.addMembers(
      groupIdBytes: group.groupId,
      signerBytes: _signer,
      keyPackagesBytes: [keyPackage],
    );
    await engine.mergePendingCommit(groupIdBytes: group.groupId);
    return (groupId: group.groupId, welcome: added.welcome);
  }

  Future<void> close() => engine.close();
}

bool _contains(List<int> haystack, List<int> needle) {
  for (var i = 0; i <= haystack.length - needle.length; i++) {
    var j = 0;
    while (j < needle.length && haystack[i + j] == needle[j]) {
      j++;
    }
    if (j == needle.length) {
      return true;
    }
  }
  return false;
}
