import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/text_styles.dart';

/// Initials on the circle fill. An empty [initials] is a blank avatar.
class MuonAvatar extends StatelessWidget {
  const MuonAvatar({
    required this.colour,
    this.initials,
    this.size = defaultSize,
    this.initialSize = MuonTextStyles.avatarInitialSize,
    this.photo,
    super.key,
  });

  final Color colour;
  final String? initials;
  final double size;
  final double initialSize;

  /// Shown instead of the initials, which stay if it cannot be read.
  final ImageProvider? photo;

  /// Home list size from the mockups.
  static const defaultSize = 44.0;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final fill = colours.avatarFill(colour);
    final letters = initials?.trim() ?? '';
    final Widget? initialsText = letters.isEmpty
        ? null
        : Center(
            child: Text(
              letters,
              style: MuonTextStyles.avatarInitial(
                colours.avatarInitial(colour),
              ).copyWith(fontSize: initialSize),
            ),
          );
    final picture = photo;
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          shape: BoxShape.circle,
        ),
        child: picture == null
            ? initialsText
            : ClipOval(
                child: Image(
                  image: picture,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  errorBuilder: (_, _, _) =>
                      initialsText ?? const SizedBox.shrink(),
                ),
              ),
      ),
    );
  }
}
