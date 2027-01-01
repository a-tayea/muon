import 'dart:typed_data';

import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';

/// Used when the build has no Supabase settings. Nobody is ever signed in.
class UnconfiguredAccountRepository implements AccountRepository {
  const UnconfiguredAccountRepository();

  @override
  Future<String?> signedInAccountId() async => null;

  @override
  Future<CreateAccountResult> createAccount({
    required String username,
    required String displayName,
    required String timeZone,
    required Uint8List identityPublicKey,
    required String deviceId,
    required String appVersion,
    String? phone,
  }) async {
    throw const Unknown();
  }

  @override
  Future<KeyPackageStatus> keyPackageStatus(String deviceId) async {
    throw const Unknown();
  }

  @override
  Future<void> publishKeyPackages(
    String deviceId,
    NewKeyPackages packages,
  ) async {
    throw const Unknown();
  }
}
