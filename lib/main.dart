import 'package:flutter/material.dart';

import 'package:muon/app/start_up.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await startUp();
  runApp(const MuonApp());
}

class MuonApp extends StatelessWidget {
  const MuonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Strings.appName,
      theme: MuonTheme.light(),
      darkTheme: MuonTheme.dark(),
      themeMode: ThemeMode.system,
      home: const Scaffold(),
    );
  }
}
