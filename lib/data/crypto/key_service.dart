import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:muon/data/crypto/mls_group_config.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:openmls/openmls.dart';

class MlsKeyService implements KeyService {
  MlsKeyService({
    required this.dbPath,
    required this.keyStore,
  });

  final String dbPath;
  final WrappedDatabaseKeyStore keyStore;

  MlsEngine? _engine;
  Uint8List? _signer;
  Uint8List? _publicKey;
  Future<void> _tail = Future<void>.value();

  @override
  Future<void> open() => _enqueue(_openUnlocked);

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
  Future<Uint8List> createKeyPackage() {
    return enqueue(() async {
      _ensureIdentity();
      final created = await _engine!.createKeyPackage(
        ciphersuite: mlsCiphersuite,
        signerBytes: _signer!,
        credentialIdentity: 'local'.codeUnits,
        signerPublicKey: _publicKey!,
      );
      return created.keyPackageBytes;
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

  void _ensureIdentity() {
    if (_signer != null) {
      return;
    }
    final pair = MlsSignatureKeyPair.generate(ciphersuite: mlsCiphersuite);
    _publicKey = pair.publicKey();
    _signer = serializeSigner(
      ciphersuite: mlsCiphersuite,
      privateKey: pair.privateKey(),
      publicKey: _publicKey!,
    );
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
    _signer = null;
    _publicKey = null;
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
