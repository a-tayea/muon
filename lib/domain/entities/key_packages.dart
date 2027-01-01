import 'dart:typed_data';

import 'package:meta/meta.dart';

/// Public key packages ready to publish. Their private parts stay in the key
/// database.
@immutable
class NewKeyPackages {
  const NewKeyPackages({required this.singleUse, this.lastResort});

  final List<Uint8List> singleUse;

  /// The reusable one, given out when no single-use package is left.
  final Uint8List? lastResort;
}

/// What the server still holds for this phone.
@immutable
class KeyPackageStatus {
  const KeyPackageStatus({
    required this.singleUse,
    required this.hasLastResort,
  });

  final int singleUse;
  final bool hasLastResort;
}
