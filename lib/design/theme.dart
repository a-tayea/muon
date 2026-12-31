import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/motion.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// Light and dark [ThemeData] built from the design tokens.
abstract final class MuonTheme {
  static ThemeData light() => _build(MuonColours.light, Brightness.light);

  static ThemeData dark() => _build(MuonColours.dark, Brightness.dark);

  static ThemeData _build(MuonColours colours, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: colours.accent,
      onPrimary: colours.onAccent,
      primaryContainer: colours.soft,
      onPrimaryContainer: colours.text,
      secondary: colours.accent,
      onSecondary: colours.onAccent,
      secondaryContainer: colours.soft,
      onSecondaryContainer: colours.text,
      tertiary: colours.accent,
      onTertiary: colours.onAccent,
      error: colours.text,
      onError: colours.background,
      surface: colours.surface,
      onSurface: colours.text,
      onSurfaceVariant: colours.textDim,
      outline: colours.line,
      outlineVariant: colours.line,
      surfaceTint: colours.surface,
      surfaceContainerLowest: colours.background,
      surfaceContainerLow: colours.surface,
      surfaceContainer: colours.surface,
      surfaceContainerHigh: colours.surface,
      surfaceContainerHighest: colours.soft,
    );

    final textTheme = MuonTextStyles.textTheme(colours);

    return ThemeData(
      useMaterial3: true,
      applyElevationOverlayColor: false,
      brightness: brightness,
      colorScheme: scheme,
      extensions: [colours],
      fontFamily: MuonTextStyles.fontFamily,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: MuonPageTransitionsBuilder(),
          TargetPlatform.iOS: MuonPageTransitionsBuilder(),
          TargetPlatform.windows: MuonPageTransitionsBuilder(),
          TargetPlatform.macOS: MuonPageTransitionsBuilder(),
          TargetPlatform.linux: MuonPageTransitionsBuilder(),
          TargetPlatform.fuchsia: MuonPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: colours.background,
      canvasColor: colours.background,
      cardColor: colours.surface,
      dividerColor: colours.line,
      hintColor: colours.textDim,
      disabledColor: colours.textDim,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: colours.textDim),
      appBarTheme: AppBarTheme(
        backgroundColor: colours.background,
        foregroundColor: colours.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: MuonTextStyles.screenTitle(colours),
      ),
      cardTheme: CardThemeData(
        color: colours.surface,
        elevation: 0,
        shadowColor: colours.surface,
        surfaceTintColor: colours.surface,
        shape: const RoundedRectangleBorder(borderRadius: MuonShapes.card),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: DividerThemeData(
        color: colours.line,
        space: 1,
        thickness: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colours.accent,
          foregroundColor: colours.onAccent,
          minimumSize: MuonShapes.buttonMinSize,
          shape: MuonShapes.button,
          textStyle: MuonTextStyles.message(colours).copyWith(
            fontWeight: MuonTextStyles.medium,
            color: colours.onAccent,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colours.accent,
          minimumSize: MuonShapes.buttonMinSize,
          shape: MuonShapes.button,
          textStyle: MuonTextStyles.message(colours).copyWith(
            fontWeight: MuonTextStyles.medium,
            color: colours.accent,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: colours.textDim,
          minimumSize: MuonShapes.minTouchSize,
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colours.surface,
        hintStyle: MuonTextStyles.message(colours).copyWith(
          color: colours.textDim,
        ),
        border: OutlineInputBorder(
          borderRadius: MuonShapes.card,
          borderSide: BorderSide(color: colours.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: MuonShapes.card,
          borderSide: BorderSide(color: colours.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: MuonShapes.card,
          borderSide: BorderSide(color: colours.accent),
        ),
      ),
    );
  }
}

/// Fade and short slide, capped at 200 ms. Instant when animations are removed.
class MuonPageTransitionsBuilder extends PageTransitionsBuilder {
  const MuonPageTransitionsBuilder();

  @override
  Duration get transitionDuration => MuonMotion.max;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    final offset = Tween<Offset>(
      begin: const Offset(0.04, 0),
      end: Offset.zero,
    ).animate(animation);
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: offset,
        child: child,
      ),
    );
  }
}
