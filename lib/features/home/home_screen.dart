import 'package:flutter/material.dart';

import 'package:muon/design/strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const screenKey = Key('home-screen');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: screenKey,
      appBar: AppBar(title: const Text(Strings.home)),
    );
  }
}
