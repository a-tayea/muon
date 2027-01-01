import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/text_styles.dart';

/// What went wrong and what to do next, with the note icon. Never red. It is
/// read out as soon as it appears.
class MuonErrorLine extends StatelessWidget {
  const MuonErrorLine(this.message, {super.key});

  /// Pass it from [Strings].
  final String message;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Semantics(
      liveRegion: true,
      container: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: MuonNoteIcon(colour: colours.text),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(message, style: MuonTextStyles.fieldError(colours)),
            ),
          ],
        ),
      ),
    );
  }
}
