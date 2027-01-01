import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/main.dart';

import 'fake_clock.dart';
import 'fake_sign_in_gateway.dart';

Future<FakeSignInGateway> pumpMuonApp(
  WidgetTester tester, {
  FakeSignInGateway? gateway,
  FakeClock? clock,
  double textScale = 1,
}) async {
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final fake = gateway ?? FakeSignInGateway();
  addTearDown(fake.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        signInGatewayProvider.overrideWithValue(fake),
        clockProvider.overrideWithValue(clock ?? FakeClock()),
      ],
      child: const MuonApp(),
    ),
  );
  await tester.pumpAndSettle();
  return fake;
}
