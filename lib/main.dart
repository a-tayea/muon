import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/app/routes.dart';
import 'package:muon/app/start_up.dart';
import 'package:muon/app/start_up_failed.dart';
import 'package:muon/app/wiring.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/theme.dart';
import 'package:muon/di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await startApp(
    wire: wiring,
    startServices: (container) {
      return startUp(handoff: container.read(syncHandoffProvider));
    },
  );
}

/// Shows the app as soon as the local database is open. Everything that may
/// need the network starts afterwards, so muon also opens offline.
Future<void> startApp({
  required Future<List<Override>> Function() wire,
  required Future<void> Function(ProviderContainer container) startServices,
  void Function(Widget app) show = runApp,
}) async {
  final List<Override> overrides;
  try {
    overrides = await wire();
  } catch (_) {
    // Never log the error. It could name a key or a file.
    debugPrint('start-up failed: local storage');
    show(
      StartUpFailedApp(
        onRetry: () => startApp(
          wire: wire,
          startServices: startServices,
          show: show,
        ),
      ),
    );
    return;
  }
  final container = ProviderContainer(overrides: overrides);
  show(
    UncontrolledProviderScope(
      container: container,
      child: const MuonApp(),
    ),
  );
  unawaited(startServices(container));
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
