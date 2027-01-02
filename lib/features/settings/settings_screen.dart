import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/row.dart';
import 'package:muon/design/screen_header.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/features/settings/state/settings_state.dart';

/// The Settings tab.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  static const screenKey = Key('settings-screen');

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final AppLifecycleListener _lifecycle;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (_visible) {
          _refresh();
        }
      },
    );
  }

  /// The tab stays built while another one shows, and its tickers are off then.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.valuesOf(context).enabled;
    if (visible && !_visible) {
      _refresh();
    }
    _visible = visible;
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refresh() {
    unawaited(ref.read(openMessagingProvider.notifier).refresh());
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final account = ref.watch(myAccountProvider).value;
    final error = ref.watch(openMessagingProvider);
    return KeyedSubtree(
      key: SettingsScreen.screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const MuonScreenHeader(title: Strings.settings),
          if (account != null)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  MuonSpacing.cardEdge,
                  0,
                  MuonSpacing.cardEdge,
                  24,
                ),
                children: [
                  MuonCard(
                    child: MuonRow(
                      title: account.displayName,
                      subtitle: '${Strings.usernamePrefix}${account.username}',
                      leading: MuonAvatar(
                        colour: colours.accent,
                        initials: account.displayName.characters
                            .take(1)
                            .toString()
                            .toUpperCase(),
                      ),
                      trailing: MuonChevronIcon(colour: colours.textDim),
                      onTap: () => context.go(RoutePaths.profile),
                    ),
                  ),
                  const MuonSectionLabel(Strings.reachingYou),
                  MuonCard(
                    child: MuonSwitchRow(
                      title: Strings.openMessaging,
                      value: account.openMessaging,
                      onChanged: (on) =>
                          ref.read(openMessagingProvider.notifier).set(on),
                    ),
                  ),
                  if (error != null)
                    MuonErrorLine(
                      error == OpenMessagingError.offline
                          ? Strings.noConnection
                          : Strings.notSaved,
                    ),
                  const MuonSectionLabel(Strings.app),
                  MuonCard(
                    child: MuonValueRow(
                      title: Strings.appearance,
                      value: switch (account.theme) {
                        AccountTheme.system => Strings.sameAsPhone,
                        AccountTheme.light => Strings.light,
                        AccountTheme.dark => Strings.dark,
                      },
                      onTap: () => context.go(RoutePaths.appearance),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
