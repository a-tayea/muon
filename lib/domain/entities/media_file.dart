import 'dart:typed_data';

import 'package:meta/meta.dart';

import 'package:muon/domain/entities/bytes.dart';

enum MediaState { remote, downloading, ready, uploading, expired }

@immutable
class MediaFile {
  MediaFile({
    required this.mediaId,
    required List<int> fileKey,
    required List<int> fileHash,
    required this.mimeType,
    required this.sizeBytes,
    required this.state,
    required this.expiresAt,
    this.fileName,
    this.durationMs,
    this.width,
    this.height,
    this.localPath,
  })  : _fileKey = copyBytes(fileKey),
        _fileHash = copyBytes(fileHash);

  final String mediaId;
  final Uint8List _fileKey;
  final Uint8List _fileHash;
  final String mimeType;
  final String? fileName;
  final int sizeBytes;
  final int? durationMs;
  final int? width;
  final int? height;
  final String? localPath;
  final MediaState state;
  final DateTime expiresAt;

  Uint8List get fileKey => copyBytes(_fileKey);

  Uint8List get fileHash => copyBytes(_fileHash);

  @override
  bool operator ==(Object other) {
    return other is MediaFile &&
        other.mediaId == mediaId &&
        bytesEqual(other._fileKey, _fileKey) &&
        bytesEqual(other._fileHash, _fileHash) &&
        other.mimeType == mimeType &&
        other.fileName == fileName &&
        other.sizeBytes == sizeBytes &&
        other.durationMs == durationMs &&
        other.width == width &&
        other.height == height &&
        other.localPath == localPath &&
        other.state == state &&
        other.expiresAt == expiresAt;
  }

  @override
  int get hashCode => Object.hash(
        mediaId,
        bytesHash(_fileKey),
        bytesHash(_fileHash),
        mimeType,
        fileName,
        sizeBytes,
        durationMs,
        width,
        height,
        localPath,
        state,
        expiresAt,
      );
}
