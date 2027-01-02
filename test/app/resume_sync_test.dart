import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';

import '../helpers/fake_account.dart';
import '../helpers/fake_phone.dart';
import '../helpers/fake_sign_in_gateway.dart';
import '../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  setUp(() {
    phone = FakePhone()
      ..store.account = testAccount()
      ..circles.circles = [
        starterCircle(
          StarterCircle.family,
          id: 'family',
          name: 'Family',
          isMain: true,
        ),
      ];
  });

  Future<void> open(WidgetTester tester) {
    return pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
      phone: phone,
    );
  }

  Future<void> leaveAndReturn(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
  }

  testWidgets('coming back to muon sends a change made without a connection', (
    tester,
  ) async {
    await open(tester);
    expect(phone.circleServer.names, isEmpty);

    await leaveAndReturn(tester);

    expect(phone.circleServer.names, ['Family']);
  });

  testWidgets('coming back while still offline changes nothing and no more', (
    tester,
  ) async {
    phone.circleServer.failures['create Family'] = const Offline();
    await open(tester);

    await leaveAndReturn(tester);

    expect(tester.takeException(), isNull);
    expect(phone.circleServer.names, isEmpty);

    phone.circleServer.failures.clear();
    await leaveAndReturn(tester);

    expect(phone.circleServer.names, ['Family']);
  });
}
