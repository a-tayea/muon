import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/main.dart';

import 'fake_clock.dart';
import 'fake_phone.dart';
import 'fake_sign_in_gateway.dart';

/// Opens muon. Pumping again with the same [phone] and [gateway] is closing it
/// and opening it again.
Future<FakeSignInGateway> pumpMuonApp(
  WidgetTester tester, {
  FakeSignInGateway? gateway,
  FakeClock? clock,
  FakePhone? phone,
  double textScale = 1,
}) async {
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final fake = gateway ?? FakeSignInGateway();
  addTearDown(fake.close);
  final device = phone ?? FakePhone();
  await tester.pumpWidget(
    ProviderScope(
      // A new key each time, so nothing in memory survives.
      key: UniqueKey(),
      overrides: [
        signInGatewayProvider.overrideWithValue(fake),
        clockProvider.overrideWithValue(clock ?? FakeClock()),
        accountRepositoryProvider.overrideWithValue(device.server),
        myAccountRepositoryProvider.overrideWithValue(device.store),
        circleRepositoryProvider.overrideWithValue(device.circleServer),
        myCirclesRepositoryProvider.overrideWithValue(device.circles),
        keyServiceProvider.overrideWithValue(device.keys),
        deviceTimeZoneProvider.overrideWithValue(device.timeZone),
        photoSourceProvider.overrideWithValue(device.photoSource),
        photoEncoderProvider.overrideWithValue(device.photoEncoder),
        photoFilesProvider.overrideWithValue(device.photoFiles),
      ],
      child: const MuonApp(),
    ),
  );
  await tester.pumpAndSettle();
  return fake;
}
