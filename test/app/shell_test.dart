import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';
import 'package:muon/main.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuonApp()));
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(label),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens Home, Circles, Assistant and Settings', (tester) async {
    await pumpApp(tester);

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await openTab(tester, Strings.circles);
    expect(find.byKey(CirclesScreen.screenKey), findsOneWidget);
    expect(find.byKey(HomeScreen.screenKey), findsNothing);

    await openTab(tester, Strings.assistant);
    expect(find.byKey(AssistantScreen.screenKey), findsOneWidget);

    await openTab(tester, Strings.settings);
    expect(find.byKey(SettingsScreen.screenKey), findsOneWidget);

    await openTab(tester, Strings.home);
    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
  });

  testWidgets('Android back on a tab root is left for the system', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
    });

    await pumpApp(tester);

    const tabs = <(String, Key)>[
      (Strings.home, HomeScreen.screenKey),
      (Strings.circles, CirclesScreen.screenKey),
      (Strings.assistant, AssistantScreen.screenKey),
      (Strings.settings, SettingsScreen.screenKey),
    ];

    for (final tab in tabs) {
      await openTab(tester, tab.$1);
      expect(find.byKey(tab.$2), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);

      final handled = await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(
        handled,
        isFalse,
        reason: 'back on the ${tab.$1} tab root should close the app',
      );
      expect(find.byKey(tab.$2), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);
    }

    debugDefaultTargetPlatformOverride = null;
  });
}
