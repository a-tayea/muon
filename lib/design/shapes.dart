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
  static const mailIconSize = 22.0;
  static const googleIconSize = 20.0;

  /// The logo tile on Welcome. Its corners are 30% of its width, and the mark
  /// is 86% of it.
  static const logoTileSize = 80.0;
  static const logoTileCorner = 0.3;
  static const logoMarkShare = 0.86;

  static const backIconSize = 26.0;
  static const chevronSize = 22.0;

  /// A mode ring in the list of circles, in a column as wide as an avatar.
  static const listRingSize = 36.0;
  static const listRingColumn = 44.0;

  static const moreIconSize = 24.0;

  /// A mode ring in the bar of one circle, and on a mode tile.
  static const barRingSize = 28.0;
  static const tileRingSize = 24.0;
  static const modeTile = BorderRadius.all(Radius.circular(18));

  /// A tile that cannot be used yet.
  static const dimmed = 0.5;

  /// A colour to choose, with room around it for the ring that marks it: a 32
  /// fill, a 4 gap and a 2 ring.
  static const swatchSize = 44.0;
  static const swatchFill = 32.0;
  static const swatchRing = 2.0;
  static const swatchColumn = 52.0;

  static const textAreaHeight = 92.0;
  static const profileAvatarSize = 84.0;

  /// The checkbox and the radio of a choice row.
  static const choiceMarkSize = 22.0;
  static const checkCorner = 7.0;
  static const markBorder = 2.0;
  static const radioChosenBorder = 7.0;
  static const tickSize = 16.0;

  /// Fully round ends on a 50-high button.
  static const button = StadiumBorder();

  static const minTouchSize = Size(minTouch, minTouch);
  static const buttonMinSize = Size(minTouch, buttonHeight);
}
