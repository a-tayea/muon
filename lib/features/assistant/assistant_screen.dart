import 'package:flutter/material.dart';

import 'package:muon/design/strings.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  static const screenKey = Key('assistant-screen');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: screenKey,
      appBar: AppBar(title: const Text(Strings.assistant)),
    );
  }
}
