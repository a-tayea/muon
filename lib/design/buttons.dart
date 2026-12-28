import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// The accent button. Pass the label from [Strings].
class MuonMainButton extends StatelessWidget {
  const MuonMainButton({required this.label, this.onPressed, super.key});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: _style(
          colours: colours,
          foreground: colours.onAccent,
          background: colours.accent,
        ),
        child: Text(label, textAlign: TextAlign.center),
      ),
    );
  }
}

/// A text button in the accent colour. Pass the label from [Strings].
class MuonPlainButton extends StatelessWidget {
  const MuonPlainButton({required this.label, this.onPressed, super.key});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: _style(
          colours: colours,
          foreground: colours.accent,
        ),
        child: Text(label, textAlign: TextAlign.center),
      ),
    );
  }
}

ButtonStyle _style({
  required MuonColours colours,
  required Color foreground,
  Color? background,
}) {
  return ButtonStyle(
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return colours.textDim;
      }
      return foreground;
    }),
    backgroundColor: background == null
        ? null
        : WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colours.line;
            }
            return background;
          }),
    minimumSize: const WidgetStatePropertyAll(
      Size(MuonShapes.minTouch, MuonShapes.buttonHeight),
    ),
    tapTargetSize: MaterialTapTargetSize.padded,
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    ),
    textStyle: WidgetStatePropertyAll(
      MuonTextStyles.message(colours).copyWith(
        fontWeight: MuonTextStyles.medium,
      ),
    ),
    shape: const WidgetStatePropertyAll(MuonShapes.button),
  );
}
