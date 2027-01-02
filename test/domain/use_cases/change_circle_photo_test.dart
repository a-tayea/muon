import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/change_circle_photo.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';
import '../../helpers/fake_photos.dart';

void main() {
  late FakeMyAccountRepository account;
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late FakePhotoEncoder encoder;
  late FakePhotoFiles files;
  late ChangeCirclePhoto change;
  final png = Uint8List.fromList([1, 2, 3]);

  setUp(() {
    final accounts = FakeAccountRepository();
    account = FakeMyAccountRepository()..account = testAccount();
    server = FakeCircleRepository();
    phone = FakeMyCirclesRepository()
      ..circles = [
        starterCircle(
          StarterCircle.family,
          id: 'f',
          name: 'Family',
          isMain: true,
        ),
      ];
    encoder = FakePhotoEncoder();
    files = FakePhotoFiles();
    change = ChangeCirclePhoto(
      accounts: accounts,
      myAccount: account,
      circles: server,
      myCircles: phone,
      sync: SyncCircles(
        accounts: accounts,
        myAccount: account,
        circles: server,
        myCircles: phone,
      ),
      encoder: encoder,
      files: files,
    );
  });

  Circle family() => phone.circles.single;

  test('uploads without location data and keeps a copy', () async {
    await change('f', png);

    final name = family().photoPath!;
    // The name is the server's.
    expect(name, 'photo-1.jpg');
    expect(encoder.given, png);
    expect(server.photos, {name: cleanJpeg});
    expect(server.photoOf['f'], name);
    expect(files.saved, {family().photoLocalPath: cleanJpeg});
  });

  test('a new photo gets a new path and the old one goes', () async {
    await change('f', png);
    final first = family().photoPath;

    await change('f', png);

    expect(family().photoPath, isNot(first));
    expect(server.photos.keys, [family().photoPath]);
    expect(files.saved.keys, [family().photoLocalPath]);
  });

  test('without a connection nothing changes', () async {
    server.failures['upload'] = const Offline();

    await expectLater(change('f', png), throwsA(const Offline()));

    expect(family().photoPath, isNull);
    expect(files.saved, isEmpty);
  });

  test('uploads that never reach a circle do not pile up', () async {
    server.failures['photo Family'] = const Offline();

    for (var i = 0; i < 3; i++) {
      await expectLater(change('f', png), throwsA(const Offline()));
    }

    expect(server.photos, hasLength(1));
  });

  test('a failed tidy-up does not fail the change', () async {
    server.failures['remove unused'] = const Offline();

    await change('f', png);

    expect(family().photoPath, isNotNull);
  });

  test('a picture that cannot be checked is not sent', () async {
    encoder.result = png;

    await expectLater(change('f', png), throwsA(const Unknown()));

    expect(server.photos, isEmpty);
  });

  test('a phone that is not active sends nothing', () async {
    account.account = testAccount(phoneState: PhoneState.signedOut);

    await expectLater(change('f', png), throwsA(const NotAllowed()));

    expect(server.calls, isEmpty);
  });
}
