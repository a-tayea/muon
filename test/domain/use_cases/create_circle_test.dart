import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/change_circle.dart';
import 'package:muon/domain/use_cases/create_circle.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

void main() {
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late SyncCircles sync;
  late CreateCircle create;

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
        starterCircle(StarterCircle.work, id: 'w', name: 'Work'),
      ];
    sync = SyncCircles(
      accounts: FakeAccountRepository(),
      myAccount: FakeMyAccountRepository()..account = testAccount(),
      circles: server,
      myCircles: phone,
    );
    create = CreateCircle(
      myCircles: phone,
      changeCircle: ChangeCircle(myCircles: phone, sync: sync),
    );
  });

  Future<String> study() {
    return create(
      name: 'Study',
      colour: 'rose',
      allowImage: true,
      allowFile: true,
      allowVoice: false,
    );
  }

  test('the circle is saved last and then sent', () async {
    final id = await study();

    final saved = await phone.read();
    expect(saved.map((c) => c.name), ['Family', 'Work', 'Study']);
    expect(saved.last.id, id);
    await pumpEventQueue();
    expect(server.names, ['Family', 'Work', 'Study']);
    expect(server.mainName, 'Family');
  });

  test('offline it is saved at once and sent by a later run', () async {
    server.failures['create Family'] = const Offline();

    await study();
    await pumpEventQueue();

    expect((await phone.read()).last.name, 'Study');
    expect(server.saved, isEmpty);

    server.failures.clear();
    await sync();
    expect(server.names, ['Family', 'Work', 'Study']);
  });

  test('two circles get different IDs', () async {
    expect(await study(), isNot(await study()));
  });
}
