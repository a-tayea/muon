import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/text_styles.dart';

const screenTitleKey = Key('screen-title');

/// Growing screen title. Height follows the text scale.
class MuonScreenHeader extends StatelessWidget {
  const MuonScreenHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          MuonSpacing.titleEdge,
          14,
          MuonSpacing.titleEdge,
          10,
        ),
        child: Text(
          title,
          key: screenTitleKey,
          style: MuonTextStyles.screenTitle(colours),
        ),
      ),
    );
  }
}
