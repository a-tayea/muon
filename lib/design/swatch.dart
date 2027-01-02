import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// One colour to choose, with its name below. A ring marks the chosen one.
class MuonSwatch extends StatelessWidget {
  const MuonSwatch({
    required this.colour,
    required this.name,
    required this.chosen,
    required this.onTap,
    super.key,
  });

  final Color colour;

  /// Pass it from [Strings].
  final String name;
  final bool chosen;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return MergeSemantics(
      child: Semantics(
        checked: chosen,
        inMutuallyExclusiveGroup: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: MuonShapes.field,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: MuonShapes.swatchColumn,
                minHeight: MuonShapes.minTouch,
              ),
              child: IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: MuonShapes.swatchSize,
                      height: MuonShapes.swatchSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: chosen
                            ? Border.all(
                                color: colours.accent,
                                width: MuonShapes.swatchRing,
                              )
                            : null,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colour,
                          shape: BoxShape.circle,
                        ),
                        child: const SizedBox.square(
                          dimension: MuonShapes.swatchFill,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      name,
                      style: chosen
                          ? MuonTextStyles.small(colours).copyWith(
                              color: colours.text,
                              fontWeight: MuonTextStyles.medium,
                            )
                          : MuonTextStyles.small(colours),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
