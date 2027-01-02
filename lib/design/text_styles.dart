import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';

/// Type sizes and weights from design.md. Roboto is the Android system font.
abstract final class MuonTextStyles {
  static const fontFamily = 'Roboto';

  static const screenTitleSize = 26.0;
  static const largeQuestionSize = 24.0;
  static const itemTitleSize = 16.0;
  static const messageSize = 15.5;
  static const secondarySize = 14.0;
  static const smallSize = 12.5;
  static const tabLabelSize = 12.0;
  static const codeDigitSize = 22.0;
  static const stepBodySize = 15.0;
  static const supportingSize = 13.5;
  static const fieldTextSize = 16.0;
  static const avatarInitialSize = 15.0;
  static const titleTracking = -0.2;
  static const nestedTitleSize = 22.0;
  static const barTitleSize = 18.0;
  static const modeNameSize = 15.0;
  static const profileInitialSize = 30.0;

  /// Roboto's own line height.
  static const normalHeight = 1.17;
  static const appNameSize = 40.0;
  static const appNameTracking = -1.2;
  static const taglineSize = 17.0;
  static const ringNameSize = 13.0;

  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const unread = FontWeight.w600;

  static TextStyle screenTitle(MuonColours colours) {
    return _style(
      colours.text,
      screenTitleSize,
      medium,
      letterSpacing: titleTracking,
    );
  }

  static TextStyle largeQuestion(MuonColours colours) {
    return _style(
      colours.text,
      largeQuestionSize,
      medium,
      letterSpacing: titleTracking,
    );
  }

  static TextStyle codeDigit(MuonColours colours) {
    return _style(
      colours.text,
      codeDigitSize,
      regular,
    );
  }

  /// The line under a large question.
  static TextStyle stepBody(MuonColours colours) {
    return _style(
      colours.textDim,
      stepBodySize,
      regular,
      height: 1.45,
    );
  }

  static TextStyle supporting(MuonColours colours) {
    return _style(
      colours.textDim,
      supportingSize,
      regular,
      height: 1.45,
    );
  }

  static TextStyle fieldLabel(MuonColours colours) {
    return _style(
      colours.textDim,
      supportingSize,
      medium,
    );
  }

  static TextStyle fieldText(MuonColours colours) {
    return _style(
      colours.text,
      fieldTextSize,
      regular,
      height: 1.25,
    );
  }

  static TextStyle fieldError(MuonColours colours) {
    return _style(
      colours.text,
      secondarySize,
      regular,
      height: 1.45,
    );
  }

  static TextStyle textLink(MuonColours colours) {
    return _style(
      colours.accent,
      secondarySize,
      medium,
    );
  }

  /// "muon" on Welcome.
  static TextStyle appName(MuonColours colours) {
    return _style(
      colours.text,
      appNameSize,
      medium,
      height: 1.1,
      letterSpacing: appNameTracking,
    );
  }

  /// The line under "muon" on Welcome.
  static TextStyle tagline(MuonColours colours) {
    return _style(
      colours.textDim,
      taglineSize,
      regular,
      height: 1.45,
    );
  }

  /// A circle's name in the Welcome picture. It is 22 high.
  static TextStyle ringName(MuonColours colours) {
    return _style(
      colours.text,
      ringNameSize,
      medium,
      height: 22 / ringNameSize,
    );
  }

  /// A choice in a card, and the line under it. Their line height is the
  /// font's own, as in the pictures.
  static TextStyle choiceTitle(MuonColours colours) {
    return _style(
      colours.text,
      itemTitleSize,
      regular,
      height: normalHeight,
    );
  }

  static TextStyle choiceDetail(MuonColours colours) {
    return _style(
      colours.textDim,
      secondarySize,
      regular,
      height: normalHeight,
    );
  }

  /// The title of a screen without tabs, next to its back icon.
  static TextStyle nestedTitle(MuonColours colours) {
    return _style(
      colours.text,
      nestedTitleSize,
      medium,
      height: normalHeight,
    );
  }

  /// A circle's name in the bar of its own screen.
  static TextStyle barTitle(MuonColours colours) {
    return _style(
      colours.text,
      barTitleSize,
      medium,
      height: normalHeight,
    );
  }

  /// The label of a row with a switch or a value.
  static TextStyle setting(MuonColours colours) {
    return _style(
      colours.text,
      messageSize,
      regular,
      height: normalHeight,
    );
  }

  static TextStyle itemTitle(MuonColours colours) {
    return _style(
      colours.text,
      itemTitleSize,
      regular,
    );
  }

  static TextStyle unreadName(MuonColours colours) {
    return _style(
      colours.text,
      itemTitleSize,
      unread,
    );
  }

  static TextStyle message(MuonColours colours) {
    return _style(
      colours.text,
      messageSize,
      regular,
      height: 1.4,
    );
  }

  static TextStyle secondary(MuonColours colours) {
    return _style(
      colours.textDim,
      secondarySize,
      regular,
    );
  }

  static TextStyle small(MuonColours colours) {
    return _style(
      colours.textDim,
      smallSize,
      regular,
    );
  }

  static TextStyle tabLabel(MuonColours colours) {
    return _style(
      colours.textDim,
      tabLabelSize,
      regular,
    );
  }

  static TextStyle avatarInitial(Color colour) {
    return _style(
      colour,
      avatarInitialSize,
      medium,
      height: 1,
    );
  }

  static TextTheme textTheme(MuonColours colours) {
    return TextTheme(
      headlineMedium: screenTitle(colours),
      headlineSmall: largeQuestion(colours),
      titleMedium: itemTitle(colours),
      bodyLarge: message(colours),
      bodyMedium: secondary(colours),
      bodySmall: small(colours),
      labelLarge: _style(colours.text, messageSize, medium),
      labelMedium: _style(colours.text, secondarySize, medium),
      labelSmall: small(colours),
    );
  }

  static TextStyle _style(
    Color colour,
    double size,
    FontWeight weight, {
    double height = 1.3,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: colour,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
