import 'package:flutter/material.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/theme.dart';

/// Shown when the encrypted database cannot be opened. Nothing is deleted, and
/// muon never falls back to an unencrypted file.
class StartUpFailedApp extends StatelessWidget {
  const StartUpFailedApp({required this.onRetry, super.key});

  static const screenKey = Key('start-up-failed-screen');

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Strings.appName,
      theme: MuonTheme.light(),
      darkTheme: MuonTheme.dark(),
      home: _StartUpFailedScreen(onRetry: onRetry),
    );
  }
}

class _StartUpFailedScreen extends StatelessWidget {
  const _StartUpFailedScreen({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Scaffold(
      key: StartUpFailedApp.screenKey,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(MuonSpacing.titleEdge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Strings.startUpFailedTitle,
                  textAlign: TextAlign.center,
                  style: MuonTextStyles.largeQuestion(colours),
                ),
                const SizedBox(height: 12),
                Text(
                  Strings.startUpFailedBody,
                  textAlign: TextAlign.center,
                  style: MuonTextStyles.message(colours),
                ),
                const SizedBox(height: 24),
                MuonMainButton(
                  label: Strings.tryAgain,
                  onPressed: onRetry,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
