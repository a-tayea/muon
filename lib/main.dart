import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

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
      return startUp(
        handoff: container.read(syncHandoffProvider),
        topUpKeyPackages: container.read(topUpKeyPackagesProvider).call,
        syncCircles: container.read(syncCirclesProvider).call,
      );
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

class MuonApp extends ConsumerStatefulWidget {
  const MuonApp({super.key});

  @override
  ConsumerState<MuonApp> createState() => _MuonAppState();
}

class _MuonAppState extends ConsumerState<MuonApp> {
  late final MuonRouter _muonRouter;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // A circle change made offline waits for the next sync. Others see what
    // the server holds, so a switch turned off must not wait for a restart.
    _lifecycle = AppLifecycleListener(
      onShow: () => unawaited(
        runStartUpStep(
          'circles',
          () => ref.read(syncCirclesProvider).call(),
        ),
      ),
    );
    _muonRouter = MuonRouter(
      signInGateway: ref.read(signInGatewayProvider),
      readOnboardingStep: () => ref.read(readOnboardingStepProvider).call(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _muonRouter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: Strings.appName,
      theme: MuonTheme.light(),
      darkTheme: MuonTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: _muonRouter.router,
    );
  }
}
