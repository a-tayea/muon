import 'dart:typed_data';

abstract class KeyService {
  Future<void> open();

  Future<void> close();

  Future<T> enqueue<T>(Future<T> Function() work);

  Future<Uint8List> openMessage({
    required List<int> groupId,
    required List<int> messageBytes,
  });

  Future<Uint8List> createKeyPackage();

  Future<void> joinGroup(List<int> welcomeBytes);
}
