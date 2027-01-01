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
