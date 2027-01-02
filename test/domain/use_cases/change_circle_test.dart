import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/change_circle.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

void main() {
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late ChangeCircle change;

  setUp(() {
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
    change = ChangeCircle(
      myCircles: phone,
      sync: SyncCircles(
        accounts: FakeAccountRepository(),
        myAccount: FakeMyAccountRepository()..account = testAccount(),
        circles: server,
        myCircles: phone,
      ),
    );
  });

  test('saves on the phone, then sends', () async {
    await change('f', (circle) => circle.copyWith(showPhone: true));

    expect(phone.circles.single.showPhone, isTrue);
    await pumpEventQueue();
    expect(server.saved['f']!.showPhone, isTrue);
  });

  test('is saved while offline, without an error', () async {
    server.failures['create Family'] = const Offline();

    await change('f', (circle) => circle.copyWith(allowVoice: false));
    await pumpEventQueue();

    expect(phone.circles.single.allowVoice, isFalse);
    expect(server.saved, isEmpty);
  });

  test('can save now and send later', () async {
    await change('f', (circle) => circle.copyWith(bio: 'Home'), send: false);
    await pumpEventQueue();

    expect(phone.circles.single.bio, 'Home');
    expect(server.calls, isEmpty);

    change.send();
    await pumpEventQueue();

    expect(server.saved['f']!.bio, 'Home');
  });

  test('an emptied bio is removed', () async {
    await change('f', (circle) => circle.copyWith(bio: 'Home'));

    await change('f', (circle) => circle.copyWith(bio: ''));

    expect(phone.circles.single.bio, isNull);
  });
}
