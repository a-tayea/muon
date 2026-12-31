import 'package:flutter/material.dart';

import 'package:muon/design/screen_header.dart';
import 'package:muon/design/strings.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  static const screenKey = Key('assistant-screen');

  @override
  Widget build(BuildContext context) {
    return const KeyedSubtree(
      key: screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonScreenHeader(title: Strings.assistant),
          Expanded(child: SizedBox.shrink()),
        ],
      ),
    );
  }
}
