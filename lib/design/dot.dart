import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/strings.dart';

/// The accent dot that means new messages, never how many.
class MuonDot extends StatelessWidget {
  const MuonDot({super.key});

  static const size = 8.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: Strings.newMessages,
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: MuonColours.of(context).accent,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
