import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/motion.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/theme.dart';
import 'package:muon/main.dart';

void main() {
  test('light and dark themes carry the design tokens', () {
    final light = MuonTheme.light();
    final dark = MuonTheme.dark();

    expect(light.extension<MuonColours>(), MuonColours.light);
    expect(dark.extension<MuonColours>(), MuonColours.dark);
    expect(light.scaffoldBackgroundColor, MuonColours.light.background);
    expect(dark.scaffoldBackgroundColor, MuonColours.dark.background);
    expect(light.colorScheme.surfaceTint, MuonColours.light.surface);
    expect(dark.colorScheme.surfaceTint, MuonColours.dark.surface);
    expect(
      light.pageTransitionsTheme.builders[TargetPlatform.android]
          ?.transitionDuration,
      MuonMotion.max,
    );
    _expectTextTokens(light);
    _expectTextTokens(dark);
    expect(light.textTheme.titleMedium?.fontWeight, MuonTextStyles.regular);
    expect(
      light.textTheme.headlineMedium?.fontWeight,
      MuonTextStyles.medium,
    );
    expect(light.textTheme.bodyLarge?.fontFamily, MuonTextStyles.fontFamily);
    expect(light.cardTheme.elevation, 0);
    expect(
      light.filledButtonTheme.style?.minimumSize?.resolve({}),
      MuonShapes.buttonMinSize,
    );
    expect(
      MuonTextStyles.unreadName(MuonColours.light).fontWeight,
      MuonTextStyles.unread,
    );
    expect(MuonSpacing.cardEdge, 12);
    expect(MuonSpacing.titleEdge, 20);
    expect(MuonShapes.cardRadius, 20);
    expect(MuonShapes.buttonHeight, 50);
    expect(MuonShapes.minTouch, 48);
    expect(MuonShapes.tabBarHeight, 72);
    expect(MuonShapes.tabIconSize, 23);
    expect(MuonShapes.tabPillWidth, 56);
    expect(MuonShapes.tabPillHeight, 30);
    expect(MuonColours.light.ochre, const Color(0xFF9A6B2F));
    expect(MuonColours.light.blue, const Color(0xFF3F6F94));
    expect(MuonColours.light.violet, const Color(0xFF66639A));
    expect(MuonColours.light.rose, const Color(0xFF965468));
    expect(MuonColours.light.grey, const Color(0xFF6C7672));
    expect(
      MuonTextStyles.screenTitle(MuonColours.light).letterSpacing,
      MuonTextStyles.titleTracking,
    );
    expect(MuonTextStyles.tabLabelSize, 12);
    expect(MuonTextStyles.avatarInitialSize, 15);
    expect(MuonMotion.max, const Duration(milliseconds: 200));
  });

  testWidgets('the app follows the phone theme by default', (tester) async {
    await tester.pumpWidget(const MuonApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.system);
    expect(app.theme?.extension<MuonColours>(), MuonColours.light);
    expect(app.darkTheme?.extension<MuonColours>(), MuonColours.dark);
  });

  testWidgets('motion drops to zero when animations are removed', (tester) async {
    late Duration duration;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Builder(
          builder: (context) {
            duration = MuonMotion.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(duration, Duration.zero);
  });
}

void _expectTextTokens(ThemeData theme) {
  expect(
    theme.textTheme.headlineMedium?.fontSize,
    MuonTextStyles.screenTitleSize,
  );
  expect(
    theme.textTheme.headlineSmall?.fontSize,
    MuonTextStyles.largeQuestionSize,
  );
  expect(theme.textTheme.titleMedium?.fontSize, MuonTextStyles.itemTitleSize);
  expect(theme.textTheme.bodyLarge?.fontSize, MuonTextStyles.messageSize);
  expect(theme.textTheme.bodyMedium?.fontSize, MuonTextStyles.secondarySize);
  expect(theme.textTheme.bodySmall?.fontSize, MuonTextStyles.smallSize);
}
