import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/card.dart';
import 'package:muon/design/choice_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/features/settings/state/settings_state.dart';

/// Same as the phone, light or dark. The change shows at once.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  static const screenKey = Key('appearance-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chosen = ref.watch(myAccountProvider).value?.theme;

    Widget row(AccountTheme theme, String title, [String? detail]) {
      return MuonRadioRow(
        title: title,
        detail: detail,
        chosen: chosen == theme,
        divided: theme != AccountTheme.system,
        onTap: () async {
          try {
            await ref.read(myAccountRepositoryProvider).setTheme(theme);
          } catch (_) {
            // The mark stays where it was.
          }
        },
      );
    }

    return Scaffold(
      key: screenKey,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: () => context.go(RoutePaths.settings),
            title: Strings.appearance,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                MuonSpacing.cardEdge,
                2,
                MuonSpacing.cardEdge,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                MuonCard(
                  child: Column(
                    children: [
                      row(
                        AccountTheme.system,
                        Strings.sameAsPhone,
                        Strings.followsPhone,
                      ),
                      row(AccountTheme.light, Strings.light),
                      row(AccountTheme.dark, Strings.dark),
                    ],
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
