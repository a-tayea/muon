import 'dart:typed_data';

import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/key_packages.dart';

abstract class KeyService {
  Future<void> open();

  /// Opens the keys unless they are already open, waiting for another holder
  /// to let go.
  Future<void> ensureOpen();

  Future<void> close();

  Future<T> enqueue<T>(Future<T> Function() work);

  Future<Uint8List> openMessage({
    required List<int> groupId,
    required List<int> messageBytes,
  });

  /// A new identity key and circle data key. Nothing is stored.
  Future<AccountKeys> createAccountKeys();

  /// Key packages signed with the identity key and named with the account ID.
  /// Their private parts are kept in the key database.
  Future<NewKeyPackages> createKeyPackages({
    required String accountId,
    required AccountKeys keys,
    required int singleUse,
    required bool lastResort,
  });

  Future<void> joinGroup(List<int> welcomeBytes);
}
