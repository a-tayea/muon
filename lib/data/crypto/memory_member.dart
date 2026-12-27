import 'dart:math';
import 'dart:typed_data';

import 'package:muon/data/crypto/mls_group_config.dart';
import 'package:openmls/openmls.dart';

class MemoryMember {
  MemoryMember._(this.engine, this.signer, this.publicKey, this.name);

  final MlsEngine engine;
  final Uint8List signer;
  final Uint8List publicKey;
  final String name;

  static Future<MemoryMember> create(String name) async {
    await Openmls.init();
    final pair = MlsSignatureKeyPair.generate(ciphersuite: mlsCiphersuite);
    final publicKey = pair.publicKey();
    return MemoryMember._(
      await MlsEngine.create(
        dbPath: ':memory:',
        encryptionKey: _randomKey(),
      ),
      serializeSigner(
        ciphersuite: mlsCiphersuite,
        privateKey: pair.privateKey(),
        publicKey: publicKey,
      ),
      publicKey,
      name,
    );
  }

  Future<Uint8List> createGroup() async {
    final group = await engine.createGroup(
      config: muonMlsGroupConfig(),
      signerBytes: signer,
      credentialIdentity: name.codeUnits,
      signerPublicKey: publicKey,
    );
    return group.groupId;
  }

  Future<Uint8List> addMember({
    required List<int> groupId,
    required List<int> keyPackageBytes,
  }) async {
    final add = await engine.addMembers(
      groupIdBytes: groupId,
      signerBytes: signer,
      keyPackagesBytes: [Uint8List.fromList(keyPackageBytes)],
    );
    await engine.mergePendingCommit(groupIdBytes: groupId);
    return add.welcome;
  }

  Future<Uint8List> encrypt({
    required List<int> groupId,
    required List<int> message,
  }) async {
    final created = await engine.createMessage(
      groupIdBytes: groupId,
      signerBytes: signer,
      message: message,
    );
    return created.ciphertext;
  }

  Future<void> close() => engine.close();
}

Uint8List _randomKey() {
  final random = Random.secure();
  return Uint8List.fromList(List<int>.generate(32, (_) => random.nextInt(256)));
}
