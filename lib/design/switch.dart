import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/motion.dart';
import 'package:muon/design/shapes.dart';

/// The 44 by 26 switch from the mockups. [label] is spoken, not drawn.
class MuonSwitch extends StatelessWidget {
  const MuonSwitch({
    required this.value,
    required this.label,
    this.onChanged,
    super.key,
  });

  final bool value;
  final String label;
  final ValueChanged<bool>? onChanged;

  static const trackWidth = 44.0;
  static const trackHeight = 26.0;
  static const thumb = 20.0;
  static const inset = 3.0;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final duration = MuonMotion.of(context);
    final enabled = onChanged != null;

    final track = !enabled
        ? colours.line
        : value
            ? colours.accent
            : colours.line;
    final thumbColour = !enabled
        ? colours.textDim
        : value
            ? colours.onAccent
            : colours.textDim;

    return Semantics(
      enabled: enabled,
      toggled: value,
      label: label,
      excludeSemantics: true,
      onTap: enabled ? () => onChanged!(!value) : null,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: enabled ? () => onChanged!(!value) : null,
          customBorder: const StadiumBorder(),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: MuonShapes.minTouch,
              minHeight: MuonShapes.minTouch,
            ),
            child: Center(
              child: AnimatedContainer(
                duration: duration,
                width: trackWidth,
                height: trackHeight,
                decoration: BoxDecoration(
                  color: track,
                  borderRadius: BorderRadius.circular(trackHeight / 2),
                ),
                child: AnimatedAlign(
                  duration: duration,
                  curve: Curves.easeOut,
                  alignment: value
                      ? AlignmentDirectional.centerEnd
                      : AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.all(inset),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: thumbColour,
                        shape: BoxShape.circle,
                      ),
                      child: const SizedBox.square(dimension: thumb),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
