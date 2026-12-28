import 'package:flutter/material.dart';

import 'package:muon/design/strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const screenKey = Key('settings-screen');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: screenKey,
      appBar: AppBar(title: const Text(Strings.settings)),
    );
  }
}
