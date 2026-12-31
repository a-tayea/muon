import 'dart:typed_data';

import 'package:collection/collection.dart';

const _bytes = ListEquality<int>();

/// Copies key bytes so a later change to the source list cannot mutate the entity.
Uint8List copyBytes(List<int> bytes) => Uint8List.fromList(bytes);

bool bytesEqual(List<int> a, List<int> b) => _bytes.equals(a, b);

int bytesHash(List<int> bytes) => _bytes.hash(bytes);
