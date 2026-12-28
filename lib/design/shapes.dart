import 'package:flutter/material.dart';

/// Card, button and touch shapes from design.md.
abstract final class MuonShapes {
  static const cardRadius = 20.0;
  static const buttonHeight = 50.0;
  static const minTouch = 48.0;

  static const card = BorderRadius.all(Radius.circular(cardRadius));

  /// Fully round ends on a 50-high button.
  static const button = StadiumBorder();

  static const minTouchSize = Size(minTouch, minTouch);
  static const buttonMinSize = Size(minTouch, buttonHeight);
}
