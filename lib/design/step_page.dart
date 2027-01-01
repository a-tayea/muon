import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';

/// One step of sign-in: optional back, content at the top, buttons at the
/// bottom. It scrolls when the keyboard or large text leaves too little room.
class MuonStepPage extends StatelessWidget {
  const MuonStepPage({
    required this.children,
    required this.actions,
    this.onBack,
    super.key,
  });

  final List<Widget> children;
  final List<Widget> actions;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final back = onBack;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (back == null)
                    const SizedBox(height: MuonSpacing.stepEdgeTop)
                  else
                    Padding(
                      // Places the 26 icon where the picture has it, inside
                      // a 48 touch area.
                      padding:
                          const EdgeInsetsDirectional.fromSTEB(7, 9, 0, 15),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: IconButton(
                          tooltip: Strings.back,
                          onPressed: back,
                          icon: MuonBackIcon(colour: colours.textDim),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: MuonSpacing.stepEdge,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: children,
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      MuonSpacing.stepEdge,
                      16,
                      MuonSpacing.stepEdge,
                      MuonSpacing.stepEdgeTop,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: actions,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
