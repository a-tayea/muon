import 'package:flutter/material.dart';

import 'package:muon/design/screen_header.dart';
import 'package:muon/design/strings.dart';

class CirclesScreen extends StatelessWidget {
  const CirclesScreen({super.key});

  static const screenKey = Key('circles-screen');

  @override
  Widget build(BuildContext context) {
    return const KeyedSubtree(
      key: screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonScreenHeader(title: Strings.circles),
          Expanded(child: SizedBox.shrink()),
        ],
      ),
    );
  }
}
