import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/create_starter_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

const _names = {
  StarterCircle.family: 'Family',
  StarterCircle.friends: 'Friends',
  StarterCircle.work: 'Work',
  StarterCircle.others: 'Others',
};

void main() {
  late FakeMyAccountRepository account;
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late CreateStarterCircles create;

  setUp(() {
    account = FakeMyAccountRepository()..account = testAccount();
    server = FakeCircleRepository();
    phone = FakeMyCirclesRepository();
    create = CreateStarterCircles(
      myAccount: account,
      circles: server,
      myCircles: phone,
    );
  });

  Map<StarterCircle, String> chosen(List<StarterCircle> kinds) {
    return {for (final kind in kinds) kind: _names[kind]!};
  }

  Circle onPhone(String name) {
    return phone.circles.singleWhere((circle) => circle.name == name);
  }

  test('creates the chosen circles and makes the chosen one main', () async {
    await create(
      chosen([
        StarterCircle.family,
        StarterCircle.friends,
        StarterCircle.work,
      ]),
      main: StarterCircle.friends,
    );

    expect(server.names, ['Family', 'Friends', 'Work']);
    expect(server.mainName, 'Friends');
    expect([for (final c in phone.circles) c.name], server.names);
    expect([
      for (final c in phone.circles)
        if (c.isMain) c.name,
    ], ['Friends']);
    expect([for (final c in phone.circles) c.id], server.saved.keys);
  });

  test('each circle starts with the R-TYPE-4 types and shows nothing',
      () async {
    await create(chosen(StarterCircle.values), main: StarterCircle.family);

    expect(
      [
        for (final c in server.saved.values)
          (c.name, c.allowVoice, c.allowImage, c.allowFile, c.colour),
      ],
      [
        ('Family', true, true, true, 'ochre'),
        ('Friends', false, true, true, 'blue'),
        ('Work', false, true, true, 'violet'),
        ('Others', false, false, false, 'grey'),
      ],
    );
    for (final c in server.saved.values) {
      expect(
        [
          c.photoPublic,
          c.showPhone,
          c.showLastSeen,
          c.showTyping,
          c.showReadReceipts,
          c.showHoldUntil,
          c.autoDownloadImages,
          c.autoDownloadFiles,
        ],
        everyElement(isFalse),
        reason: c.name,
      );
      expect(c.bio, isNull);
      expect(c.mode, Mode.available);
      // Version 7: time-ordered, made on the phone.
      expect(c.id, matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-7')));
    }
  });

  test('one circle is enough, and it is the main one', () async {
    await create(
      chosen([StarterCircle.work]),
      main: StarterCircle.work,
    );

    expect(server.names, ['Work']);
    expect(server.mainName, 'Work');
    expect(onPhone('Work').isMain, isTrue);
  });

  test('no circle is refused, and nothing is sent', () async {
    await expectLater(
      create({}, main: StarterCircle.family),
      throwsArgumentError,
    );

    expect(server.calls, isEmpty);
    expect(phone.circles, isEmpty);
  });

  test('the main circle has to be one of the chosen ones', () async {
    await expectLater(
      create(chosen([StarterCircle.family]), main: StarterCircle.work),
      throwsArgumentError,
    );

    expect(server.calls, isEmpty);
  });

  for (final state in [PhoneState.waiting, PhoneState.signedOut]) {
    test('a ${state.name} phone creates nothing', () async {
      account.account = testAccount(phoneState: state);

      await expectLater(
        create(chosen([StarterCircle.family]), main: StarterCircle.family),
        throwsA(const NotAllowed()),
      );

      expect(server.calls, isEmpty);
    });
  }

  test('without an account nothing is created', () async {
    account.account = null;

    await expectLater(
      create(chosen([StarterCircle.family]), main: StarterCircle.family),
      throwsA(const NotAllowed()),
    );

    expect(server.calls, isEmpty);
  });

  test('cut off midway, no circle is main and trying again adds none twice',
      () async {
    final all = chosen([
      StarterCircle.family,
      StarterCircle.friends,
      StarterCircle.work,
    ]);
    server.failures['create Work'] = const Offline();

    await expectLater(
      create(all, main: StarterCircle.friends),
      throwsA(const Offline()),
    );

    // The step is not done, and the IDs are kept for next time.
    expect(phone.circles.where((c) => c.isMain), isEmpty);
    final ids = [for (final c in phone.circles) c.id];
    expect(ids, hasLength(3));

    server.failures.clear();
    await create(all, main: StarterCircle.friends);

    expect(server.saved.keys, ids);
    expect([for (final c in phone.circles) c.id], ids);
    expect(server.mainName, 'Friends');
  });

  test('a lost answer for the main circle is finished by trying again',
      () async {
    final both = chosen([StarterCircle.family, StarterCircle.friends]);
    server.failures['main Friends'] = const Offline();
    await expectLater(
      create(both, main: StarterCircle.friends),
      throwsA(const Offline()),
    );
    expect(phone.circles.where((c) => c.isMain), isEmpty);

    server.failures.clear();
    await create(both, main: StarterCircle.friends);

    expect(server.saved, hasLength(2));
    expect(onPhone('Friends').isMain, isTrue);
  });

  test('a circle no longer chosen is removed from the server and the phone',
      () async {
    server.failures['create Work'] = const Offline();
    await expectLater(
      create(
        chosen([
          StarterCircle.family,
          StarterCircle.friends,
          StarterCircle.work,
        ]),
        main: StarterCircle.friends,
      ),
      throwsA(const Offline()),
    );
    server.failures.clear();
    // Family was created first, so the server holds it as the main circle.
    expect(server.mainName, 'Family');

    await create(
      chosen([StarterCircle.friends]),
      main: StarterCircle.friends,
    );

    expect(server.names, ['Friends']);
    expect(server.mainName, 'Friends');
    expect([for (final c in phone.circles) c.name], ['Friends']);
  });

  test('when removing fails, it is still removed the next time', () async {
    server.failures['create Friends'] = const Offline();
    await expectLater(
      create(
        chosen([StarterCircle.family, StarterCircle.friends]),
        main: StarterCircle.friends,
      ),
      throwsA(const Offline()),
    );
    server.failures
      ..clear()
      ..['delete Family'] = const Offline();

    await expectLater(
      create(chosen([StarterCircle.work]), main: StarterCircle.work),
      throwsA(const Offline()),
    );
    expect(phone.circles.where((c) => c.isMain), isEmpty);
    server.failures.clear();
    await create(chosen([StarterCircle.work]), main: StarterCircle.work);

    expect(server.names, ['Work']);
    expect([for (final c in phone.circles) c.name], ['Work']);
  });

  test('once there is a main circle, nothing more is created', () async {
    await create(
      chosen([StarterCircle.family]),
      main: StarterCircle.family,
    );
    server.calls.clear();

    await create(chosen([StarterCircle.work]), main: StarterCircle.work);

    expect(server.calls, isEmpty);
    expect([for (final c in phone.circles) c.name], ['Family']);
  });
}
