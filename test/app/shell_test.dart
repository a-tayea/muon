import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/app/routes.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/screen_header.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';

import '../helpers/fake_sign_in_gateway.dart';
import '../helpers/pump_muon_app.dart';

void main() {
  Future<void> pumpApp(
    WidgetTester tester, {
    double textScale = 1,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
      textScale: textScale,
    );
    final context = tester.element(find.byType(Navigator).first);
    GoRouter.of(context).go(RoutePaths.home);
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(
        of: find.byKey(tabBarKey),
        matching: find.text(label),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens Home, Circles, Assistant and Settings', (tester) async {
    await pumpApp(tester);

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(tabBarKey), findsOneWidget);
    expect(find.byType(MuonTabIcon), findsNWidgets(4));
    expect(find.byIcon(Icons.home), findsNothing);
    expect(find.byIcon(Icons.home_outlined), findsNothing);
    expect(find.byIcon(Icons.settings), findsNothing);
    expect(find.byIcon(Icons.settings_outlined), findsNothing);

    final tabBar = tester.getRect(find.byKey(tabBarKey));
    expect(tabBar.height, MuonShapes.tabBarHeight);

    final selectedPill = find.descendant(
      of: find.byKey(tabBarKey),
      matching: find.byWidgetPredicate((widget) {
        return widget is SizedBox &&
            widget.width == MuonShapes.tabPillWidth &&
            widget.height == MuonShapes.tabPillHeight;
      }),
    );
    expect(selectedPill, findsNWidgets(4));
    final homePill = tester.getRect(selectedPill.first);
    expect(homePill.size, const Size(MuonShapes.tabPillWidth, MuonShapes.tabPillHeight));
    expect(homePill.top - tabBar.top, 10);

    final pillDecoration = tester
        .widget<DecoratedBox>(
          find.descendant(
            of: selectedPill.first,
            matching: find.byType(DecoratedBox),
          ),
        )
        .decoration as BoxDecoration;
    expect(pillDecoration.color, MuonColours.light.soft);
    expect(
      tester.getSize(find.byType(MuonTabIcon).first),
      const Size(MuonShapes.tabIconSize, MuonShapes.tabIconSize),
    );
    expect(
      tester.widget<MuonTabIcon>(find.byType(MuonTabIcon).first).colour,
      MuonColours.light.accent,
    );

    final homeLabel = tester.widget<Text>(
      find.descendant(
        of: find.byKey(tabBarKey),
        matching: find.text(Strings.home),
      ),
    );
    expect(homeLabel.style?.fontSize, 12);
    expect(homeLabel.style?.fontWeight, FontWeight.w500);
    expect(homeLabel.style?.color, MuonColours.light.text);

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
      expect(find.byKey(tabBarKey), findsOneWidget);

      final handled = await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(
        handled,
        isFalse,
        reason: 'back on the ${tab.$1} tab root should close the app',
      );
      expect(find.byKey(tab.$2), findsOneWidget);
      expect(find.byKey(tabBarKey), findsOneWidget);
    }

    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the selected tab is announced to screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpApp(tester);

    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byKey(tabBarKey),
          matching: find.bySemanticsLabel(Strings.home),
        ),
      ),
      matchesSemantics(
        label: Strings.home,
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );
    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byKey(tabBarKey),
          matching: find.bySemanticsLabel(Strings.circles),
        ),
      ),
      matchesSemantics(
        label: Strings.circles,
        isButton: true,
        isSelected: false,
        hasSelectedState: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );

    await openTab(tester, Strings.circles);
    expect(
      tester.getSemantics(
        find.descendant(
          of: find.byKey(tabBarKey),
          matching: find.bySemanticsLabel(Strings.circles),
        ),
      ),
      matchesSemantics(
        label: Strings.circles,
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );

    semantics.dispose();
  });

  testWidgets('titles and tab labels stay fully visible at 200% text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpApp(tester);
    final unscaledTitle = tester.getSize(find.byKey(screenTitleKey));
    final unscaledLabels = <String, Size>{
      for (final label in [
        Strings.home,
        Strings.circles,
        Strings.assistant,
        Strings.settings,
      ])
        label: tester.getSize(
          find.descendant(
            of: find.byKey(tabBarKey),
            matching: find.text(label),
          ),
        ),
    };

    await pumpApp(tester, textScale: 2);

    expect(tester.takeException(), isNull);

    final screen = tester.getRect(find.byType(MaterialApp));
    final tabBar = tester.getRect(find.byKey(tabBarKey));

    for (final tab in [
      Strings.home,
      Strings.circles,
      Strings.assistant,
      Strings.settings,
    ]) {
      await openTab(tester, tab);
      expect(tester.takeException(), isNull);

      final titleFinder = find.byKey(screenTitleKey);
      expect(titleFinder, findsOneWidget);
      final titleRect = tester.getRect(titleFinder);
      expect(screen.contains(titleRect.topLeft), isTrue);
      expect(
        screen.contains(titleRect.bottomRight - const Offset(0.1, 0.1)),
        isTrue,
      );
      expect(
        tester.getSize(titleFinder).height,
        greaterThan(unscaledTitle.height * 1.8),
      );

      final labelFinder = find.descendant(
        of: find.byKey(tabBarKey),
        matching: find.text(tab),
      );
      expect(labelFinder, findsOneWidget);
      final labelRect = tester.getRect(labelFinder);
      expect(tabBar.contains(labelRect.topLeft), isTrue);
      expect(
        tabBar.contains(labelRect.bottomRight - const Offset(0.1, 0.1)),
        isTrue,
      );
      expect(
        tester.getSize(labelFinder).height,
        greaterThan(unscaledLabels[tab]!.height * 1.8),
      );
    }
  });
}
