import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/circle_data_cipher.dart';
import 'package:muon/domain/failures.dart';

void main() {
  const cipher = CircleDataCipher();
  final key = Uint8List.fromList(List<int>.generate(32, (i) => i));
  const circleId = '01890000-0000-7000-8000-000000000001';
  const otherId = '01890000-0000-7000-8000-000000000002';

  CircleData data({String name = 'Family'}) {
    return CircleData(
      name: name,
      colour: 'ochre',
      icon: 'people',
      sortOrder: 2,
      autoDownloadImages: true,
      autoDownloadFiles: false,
    );
  }

  Future<Uint8List> seal(CircleData data, {String id = circleId}) {
    return cipher.seal(key: key, circleId: id, data: data);
  }

  Matcher fails() => throwsA(const Unknown());

  test('what is sealed opens again', () async {
    final sealed = await seal(data(name: 'Café 家族'));

    final opened = await cipher.open(
      key: key,
      circleId: circleId,
      sealed: sealed,
    );

    expect(opened, data(name: 'Café 家族'));
  });

  test('the case of the circle ID does not matter', () async {
    const id = '01890000-0000-7000-8000-0000000000ab';
    final sealed = await seal(data(), id: id.toUpperCase());

    expect(await cipher.open(key: key, circleId: id, sealed: sealed), data());
  });

  test('neither the name nor the colour can be read in the result', () async {
    final sealed = await seal(data(name: 'Secret society'));
    final text = latin1.decode(sealed);

    for (final hidden in ['Secret', 'society', 'ochre', 'people', 'name']) {
      expect(text, isNot(contains(hidden)));
    }
  });

  test('the same circle is sealed differently every time', () async {
    final first = await seal(data());
    final second = await seal(data());

    expect(first, isNot(second));
    // A new nonce each time, not only a new ending.
    expect(first.sublist(1, 13), isNot(second.sublist(1, 13)));
  });

  test('the length does not show how long the name is', () async {
    final short = await seal(data(name: 'A'));
    final long = await seal(data(name: 'A much longer circle name'));

    expect(short.length, long.length);
  });

  test('a long name still fits in what the server accepts', () async {
    final sealed = await seal(data(name: '家' * 500));

    expect(sealed.length, lessThanOrEqualTo(4096));
    final opened = await cipher.open(
      key: key,
      circleId: circleId,
      sealed: sealed,
    );
    expect(opened.name, '家' * 500);
  });

  test('thirty of the longest emoji fit in what the server accepts', () async {
    for (final emoji in ['👨‍👩‍👧‍👦', '👩🏽‍❤️‍💋‍👨🏿']) {
      final sealed = await seal(data(name: emoji * 30));

      expect(sealed.length, lessThanOrEqualTo(4096), reason: emoji);
    }
  });

  test('data moved to another circle does not open', () async {
    final sealed = await seal(data());

    expect(
      cipher.open(key: key, circleId: otherId, sealed: sealed),
      fails(),
    );
  });

  test('another key does not open it', () async {
    final sealed = await seal(data());

    expect(
      cipher.open(key: Uint8List(32), circleId: circleId, sealed: sealed),
      fails(),
    );
  });

  test('changed, shortened or unknown data does not open', () async {
    final sealed = await seal(data());
    final changed = Uint8List.fromList(sealed);
    changed[20] ^= 1;
    final unknownVersion = Uint8List.fromList(sealed)..[0] = 9;

    for (final bad in [
      changed,
      unknownVersion,
      sealed.sublist(0, sealed.length - 1),
      Uint8List.fromList([1, 2, 3]),
      Uint8List(0),
    ]) {
      await expectLater(
        cipher.open(key: key, circleId: circleId, sealed: bad),
        fails(),
      );
    }
  });

  test('a key of the wrong size is refused', () async {
    await expectLater(
      cipher.seal(key: Uint8List(16), circleId: circleId, data: data()),
      fails(),
    );
    await expectLater(
      cipher.seal(key: Uint8List(0), circleId: circleId, data: data()),
      fails(),
    );
  });
}
