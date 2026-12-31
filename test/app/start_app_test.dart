import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/start_up.dart';
import 'package:muon/app/start_up_failed.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';
import 'package:muon/main.dart';

import '../helpers/fake_sign_in_gateway.dart';

void main() {
  testWidgets('the app shows while push registration never finishes', (
    tester,
  ) async {
    final never = Completer<void>();
    Widget? shown;

    final gateway = FakeSignInGateway();
    addTearDown(gateway.close);
    await startApp(
      wire: () async => [
        signInGatewayProvider.overrideWithValue(gateway),
      ],
      startServices: (_) => never.future,
      show: (app) => shown = app,
    );
    await tester.pumpWidget(shown!);
    await tester.pumpAndSettle();

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
  });

  testWidgets('a database that cannot open shows a screen with Try again', (
    tester,
  ) async {
    var attempts = 0;
    var servicesStarted = 0;
    Widget? shown;

    final gateway = FakeSignInGateway();
    addTearDown(gateway.close);
    await startApp(
      wire: () async {
        attempts++;
        if (attempts == 1) {
          throw StateError('cannot open');
        }
        return [
          signInGatewayProvider.overrideWithValue(gateway),
        ];
      },
      startServices: (_) async => servicesStarted++,
      show: (app) => shown = app,
    );
    await tester.pumpWidget(shown!);
    await tester.pumpAndSettle();

    expect(find.byKey(StartUpFailedApp.screenKey), findsOneWidget);
    expect(find.text(Strings.startUpFailedTitle), findsOneWidget);
    expect(servicesStarted, 0);

    await tester.tap(find.text(Strings.tryAgain));
    await tester.pump();
    await tester.pumpWidget(shown!);
    await tester.pumpAndSettle();

    expect(attempts, 2);
    expect(servicesStarted, 1);
    expect(find.byKey(StartUpFailedApp.screenKey), findsNothing);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
  });

  test('a failed start-up step does not stop the next one', () async {
    var second = false;
    await runStartUpStep('first', () async => throw StateError('offline'));
    await runStartUpStep('second', () async => second = true);
    expect(second, isTrue);
  });
}
