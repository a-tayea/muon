import 'package:flutter/material.dart';

import 'package:muon/design/screen_header.dart';
import 'package:muon/design/strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const screenKey = Key('settings-screen');

  @override
  Widget build(BuildContext context) {
    return const KeyedSubtree(
      key: screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonScreenHeader(title: Strings.settings),
          Expanded(child: SizedBox.shrink()),
        ],
      ),
    );
  }
}
