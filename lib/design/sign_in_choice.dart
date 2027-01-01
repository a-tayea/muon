import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

enum MuonSignInKind { google, email }

/// One of the two ways to sign in. Both have the same size and weight, and the
/// email one never stands out more than Google's. Pass the label from
/// [Strings].
class MuonSignInChoice extends StatelessWidget {
  const MuonSignInChoice({
    required this.kind,
    required this.label,
    this.onPressed,
    super.key,
  });

  final MuonSignInKind kind;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final google = kind == MuonSignInKind.google;
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.disabled)
                ? colours.textDim
                : colours.text;
          }),
          backgroundColor: WidgetStatePropertyAll(
            google ? colours.surface : colours.soft,
          ),
          side: google
              ? WidgetStatePropertyAll(BorderSide(color: colours.edge))
              : null,
          shape: const WidgetStatePropertyAll(MuonShapes.button),
          minimumSize: const WidgetStatePropertyAll(MuonShapes.buttonMinSize),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          tapTargetSize: MaterialTapTargetSize.padded,
          textStyle: WidgetStatePropertyAll(
            MuonTextStyles.message(colours).copyWith(
              fontWeight: MuonTextStyles.medium,
              height: 1.3,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (google)
              const MuonGoogleIcon()
            else
              MuonMailIcon(colour: colours.accent),
            const SizedBox(width: 12),
            Flexible(child: Text(label, textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}
