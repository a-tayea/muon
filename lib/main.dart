import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/app/routes.dart';
import 'package:muon/app/start_up.dart';
import 'package:muon/app/wiring.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/theme.dart';
import 'package:muon/di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer(overrides: await wiring());
  await startUp(handoff: container.read(syncHandoffProvider));
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const MuonApp(),
    ),
  );
}

class MuonApp extends StatefulWidget {
  const MuonApp({super.key});

  @override
  State<MuonApp> createState() => _MuonAppState();
}

class _MuonAppState extends State<MuonApp> {
  late final GoRouter _router = createMuonRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: Strings.appName,
      theme: MuonTheme.light(),
      darkTheme: MuonTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
