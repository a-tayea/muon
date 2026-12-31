import 'package:flutter/material.dart';

import 'package:muon/design/screen_header.dart';
import 'package:muon/design/strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const screenKey = Key('home-screen');

  @override
  Widget build(BuildContext context) {
    return const KeyedSubtree(
      key: screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonScreenHeader(title: Strings.home),
          Expanded(child: SizedBox.shrink()),
        ],
      ),
    );
  }
}
