import 'package:flutter/material.dart';

import 'package:muon/app/start_up.dart';
import 'package:muon/dev/bench_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await startUp();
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
