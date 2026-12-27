import 'package:flutter/material.dart';

import 'package:muon/dev/bench_screen.dart';

void main() {
  runApp(const MuonApp());
}

class MuonApp extends StatelessWidget {
  const MuonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BenchScreen(),
    );
  }
}
