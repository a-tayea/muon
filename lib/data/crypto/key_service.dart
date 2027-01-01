import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:muon/data/crypto/mls_group_config.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:openmls/openmls.dart';

/// Each try already waits about five seconds on the database lock.
const _openAttempts = 6;

class MlsKeyService implements KeyService {
  MlsKeyService({
    required this.dbPath,
    required this.keyStore,
  });

  final String dbPath;
  final WrappedDatabaseKeyStore keyStore;

  MlsEngine? _engine;
  Future<void> _tail = Future<void>.value();

  @override
  Future<void> open() => _enqueue(_openUnlocked);

  @override
  Future<void> ensureOpen() {
    return _enqueue(() async {
      if (_engine != null) {
        return;
      }
      for (var attempt = 1; ; attempt++) {
        try {
          return await _openUnlocked();
        } on KeyDatabaseRefused {
          if (attempt == _openAttempts) {
            rethrow;
          }
        }
      }
    });
  }

  @override
  Future<void> close() => _enqueue(_closeUnlocked);

  @override
  Future<T> enqueue<T>(Future<T> Function() work) {
    return _enqueue(() async {
      _requireOpen();
      return work();
    });
  }

  @override
  Future<Uint8List> openMessage({
    required List<int> groupId,
    required List<int> messageBytes,
  }) {
    return enqueue(() async {
      final result = await _engine!.processMessage(
        groupIdBytes: groupId,
        messageBytes: messageBytes,
      );
      return Uint8List.fromList(result.applicationMessage ?? const []);
    });
  }

  @override
  Future<AccountKeys> createAccountKeys() {
    return enqueue(() async {
      final pair = MlsSignatureKeyPair.generate(ciphersuite: mlsCiphersuite);
      return AccountKeys(
        identityPrivateKey: pair.privateKey(),
        identityPublicKey: pair.publicKey(),
        circleDataKey: _randomKey(),
      );
    });
  }

  @override
  Future<NewKeyPackages> createKeyPackages({
    required String accountId,
    required AccountKeys keys,
    required int singleUse,
    required bool lastResort,
  }) {
    return enqueue(() async {
      final signer = serializeSigner(
        ciphersuite: mlsCiphersuite,
        privateKey: keys.identityPrivateKey,
        publicKey: keys.identityPublicKey,
      );
      Future<Uint8List> create({required bool isLastResort}) async {
        final created = await _engine!.createKeyPackageWithOptions(
          ciphersuite: mlsCiphersuite,
          signerBytes: signer,
          credentialIdentity: utf8.encode(accountId),
          signerPublicKey: keys.identityPublicKey,
          // A last resort keeps its private part after it is used.
          options: KeyPackageOptions(lastResort: isLastResort),
        );
        return created.keyPackageBytes;
      }

      try {
        return NewKeyPackages(
          singleUse: [
            for (var i = 0; i < singleUse; i++)
              await create(isLastResort: false),
          ],
          lastResort: lastResort ? await create(isLastResort: true) : null,
        );
      } finally {
        signer.fillRange(0, signer.length, 0);
      }
    });
  }

  @override
  Future<void> joinGroup(List<int> welcomeBytes) {
    return enqueue(() async {
      await _engine!.joinGroupFromWelcome(
        config: muonMlsGroupConfig(),
        welcomeBytes: welcomeBytes,
      );
    });
  }

  Future<void> _openUnlocked() async {
    if (_engine != null) {
      throw const KeyDatabaseRefused();
    }
    await Openmls.init();
    final key = await _loadOrCreateKey();
    try {
      _engine = await MlsEngine.create(dbPath: dbPath, encryptionKey: key);
    } catch (error) {
      if (_isLockRefusal(error)) {
        throw const KeyDatabaseRefused();
      }
      rethrow;
    }
  }

  Future<void> _closeUnlocked() async {
    final engine = _engine;
    _engine = null;
    if (engine != null) {
      await engine.close();
    }
  }

  Future<Uint8List> _loadOrCreateKey() async {
    final existing = await keyStore.readKey();
    if (existing != null) {
      if (existing.length != 32) {
        throw StateError('The wrapped database key must be 32 bytes.');
      }
      return existing;
    }
    final created = _randomKey();
    await keyStore.writeKey(created);
    return created;
  }

  void _requireOpen() {
    if (_engine == null) {
      throw const KeyServiceClosed();
    }
  }

  Future<T> _enqueue<T>(Future<T> Function() work) {
    final result = _tail.then((_) => work());
    _tail = result.then((_) {}, onError: (_) {});
    return result;
  }
}

Uint8List _randomKey() {
  final random = Random.secure();
  return Uint8List.fromList(List<int>.generate(32, (_) => random.nextInt(256)));
}

bool _isLockRefusal(Object error) {
  final text = error.toString().toLowerCase();
  return text.contains('already open') || text.contains('busy');
}
