import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';

/// A surface with 20 corners and no shadow.
class MuonCard extends StatelessWidget {
  const MuonCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Material(
      color: colours.surface,
      elevation: 0,
      shadowColor: colours.surface,
      surfaceTintColor: colours.surface,
      shape: const RoundedRectangleBorder(borderRadius: MuonShapes.card),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
