import 'package:flutter/material.dart';

import 'package:muon/design/strings.dart';

class CirclesScreen extends StatelessWidget {
  const CirclesScreen({super.key});

  static const screenKey = Key('circles-screen');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: screenKey,
      appBar: AppBar(title: const Text(Strings.circles)),
    );
  }
}
