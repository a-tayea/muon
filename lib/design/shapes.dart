import 'package:flutter/material.dart';

/// Card, button and touch shapes from design.md.
abstract final class MuonShapes {
  static const cardRadius = 20.0;
  static const buttonHeight = 50.0;
  static const minTouch = 48.0;
  static const tabBarHeight = 72.0;
  static const tabIconSize = 23.0;
  static const tabPillWidth = 56.0;
  static const tabPillHeight = 30.0;
  static const tabPillRadius = 15.0;

  static const card = BorderRadius.all(Radius.circular(cardRadius));

  static const codeBox = BorderRadius.all(Radius.circular(14));
  static const codeBoxHeight = 56.0;
  static const codeBoxGap = 8.0;

  /// A form field has the same shape as a code box.
  static const field = codeBox;
  static const fieldHeight = codeBoxHeight;

  static const noteIconSize = 18.0;

  static const backIconSize = 26.0;

  /// Fully round ends on a 50-high button.
  static const button = StadiumBorder();

  static const minTouchSize = Size(minTouch, minTouch);
  static const buttonMinSize = Size(minTouch, buttonHeight);
}
