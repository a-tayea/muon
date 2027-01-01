import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:meta/meta.dart';
import 'package:muon/domain/failures.dart';

/// The part of a circle the server must not read.
@immutable
class CircleData {
  const CircleData({
    required this.name,
    required this.colour,
    required this.icon,
    required this.sortOrder,
    required this.autoDownloadImages,
    required this.autoDownloadFiles,
  });

  final String name;
  final String colour;
  final String icon;
  final int sortOrder;
  final bool autoDownloadImages;
  final bool autoDownloadFiles;

  @override
  bool operator ==(Object other) {
    return other is CircleData &&
        other.name == name &&
        other.colour == colour &&
        other.icon == icon &&
        other.sortOrder == sortOrder &&
        other.autoDownloadImages == autoDownloadImages &&
        other.autoDownloadFiles == autoDownloadFiles;
  }

  @override
  int get hashCode => Object.hash(
    name,
    colour,
    icon,
    sortOrder,
    autoDownloadImages,
    autoDownloadFiles,
  );
}

const _version = 1;
const _nonceBytes = 12;
const _tagBytes = 16;

/// The text is filled up to a multiple of this, so the length of the result
/// does not show how long the name is.
const _blockBytes = 256;

/// Encrypts a [CircleData] with the account's circle data key, using
/// AES-256-GCM: one version byte, the nonce, the encrypted text and the tag.
///
/// The circle ID is authenticated with it, so the data of one circle cannot be
/// passed off as another's. Throws [Unknown] for anything that does not open.
class CircleDataCipher {
  const CircleDataCipher();

  Future<Uint8List> seal({
    required Uint8List key,
    required String circleId,
    required CircleData data,
  }) async {
    try {
      // Every call picks a new random nonce.
      final box = await AesGcm.with256bits().encrypt(
        _padded(data),
        secretKey: SecretKey(key),
        aad: _boundTo(circleId),
      );
      return Uint8List.fromList([_version, ...box.concatenation()]);
    } catch (_) {
      throw const Unknown();
    }
  }

  Future<CircleData> open({
    required Uint8List key,
    required String circleId,
    required Uint8List sealed,
  }) async {
    if (sealed.length <= 1 + _nonceBytes + _tagBytes || sealed[0] != _version) {
      throw const Unknown();
    }
    final Object? json;
    try {
      final clear = await AesGcm.with256bits().decrypt(
        SecretBox.fromConcatenation(
          sealed.sublist(1),
          nonceLength: _nonceBytes,
          macLength: _tagBytes,
        ),
        secretKey: SecretKey(key),
        aad: _boundTo(circleId),
      );
      json = jsonDecode(utf8.decode(clear));
    } catch (_) {
      throw const Unknown();
    }
    if (json case {
      'name': final String name,
      'colour': final String colour,
      'icon': final String icon,
      'sort_order': final int sortOrder,
      'auto_download_images': final bool autoDownloadImages,
      'auto_download_files': final bool autoDownloadFiles,
    }) {
      return CircleData(
        name: name,
        colour: colour,
        icon: icon,
        sortOrder: sortOrder,
        autoDownloadImages: autoDownloadImages,
        autoDownloadFiles: autoDownloadFiles,
      );
    }
    throw const Unknown();
  }
}

List<int> _boundTo(String circleId) => utf8.encode(circleId.toLowerCase());

/// JSON allows spaces after the value, so they serve as the filling.
List<int> _padded(CircleData data) {
  final text = utf8.encode(
    jsonEncode({
      'name': data.name,
      'colour': data.colour,
      'icon': data.icon,
      'sort_order': data.sortOrder,
      'auto_download_images': data.autoDownloadImages,
      'auto_download_files': data.autoDownloadFiles,
    }),
  );
  final length = (text.length + _blockBytes - 1) ~/ _blockBytes * _blockBytes;
  return Uint8List(length)
    ..fillRange(0, length, 0x20)
    ..setAll(0, text);
}
