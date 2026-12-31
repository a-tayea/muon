import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/features/onboarding/welcome_screen.dart';

import 'helpers/pump_muon_app.dart';

void main() {
  testWidgets('shows the app', (WidgetTester tester) async {
    await pumpMuonApp(tester);

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
  });
}
