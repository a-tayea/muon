import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/row.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/rules/username_change.dart';
import 'package:muon/features/settings/state/settings_state.dart';

/// The user's own details, and what people see of them.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  static const screenKey = Key('profile-screen');

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    refreshProfile(ref);
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.watch(myAccountProvider).value;
    final circle = ref.watch(mainCircleProvider).value;
    final email = ref.watch(signedInEmailProvider).value;
    final next = nextUsernameChange(
      account?.usernameChangedAt,
      ref.watch(clockProvider).now(),
    );

    Widget note(String text) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
        child: Text(
          text,
          style: MuonTextStyles.supporting(MuonColours.of(context)),
        ),
      );
    }

    return Scaffold(
      key: ProfileScreen.screenKey,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: () => context.go(RoutePaths.settings),
            title: Strings.profile,
          ),
          if (account != null)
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
                        MuonValueRow(
                          title: Strings.name,
                          value: account.displayName,
                          onTap: () => context.go(RoutePaths.profileName),
                        ),
                        MuonValueRow(
                          title: Strings.usernameLabel,
                          value:
                              '${Strings.usernamePrefix}${account.username}',
                          divided: true,
                          onTap: () => context.go(RoutePaths.profileUsername),
                        ),
                        MuonValueRow(
                          title: Strings.phoneNumber,
                          value: account.phone ?? Strings.notAdded,
                          divided: true,
                          onTap: () => context.go(RoutePaths.profilePhone),
                        ),
                        if (email != null)
                          MuonValueRow(
                            title: Strings.email,
                            value: email,
                            divided: true,
                            onTap: null,
                          ),
                      ],
                    ),
                  ),
                  note(
                    next == null
                        ? Strings.usernameOnceEvery
                        : '${Strings.usernameOnceEvery} '
                              '${Strings.usernameNextFrom(firstDayFrom(next.toLocal()))}',
                  ),
                  if (circle != null) ...[
                    const MuonSectionLabel(Strings.whatPeopleSee),
                    MuonCard(
                      child: Column(
                        children: [
                          MuonValueRow(
                            title: Strings.mainCircle,
                            value: circle.name,
                            onTap: null,
                          ),
                          MuonSwitchRow(
                            title: Strings.showPhotoToEveryone,
                            value: circle.photoPublic,
                            divided: true,
                            onChanged: (on) => unawaited(_showPhoto(
                              circle.id,
                              on,
                            )),
                          ),
                        ],
                      ),
                    ),
                    note(Strings.facesInCircles),
                  ],
                  const SizedBox(height: 16),
                  MuonCard(
                    child: MuonRow(
                      title: Strings.signOut,
                      onTap: () => unawaited(_signOut()),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Nothing on the phone is deleted. The router leaves for Welcome.
  Future<void> _signOut() async {
    try {
      await ref.read(signInGatewayProvider).signOut();
    } catch (_) {
      // Never log the error. The row stays, to try again.
    }
  }

  /// Saved like any other change to a circle. On a failure the switch stays
  /// where it was, and an error could name the circle.
  Future<void> _showPhoto(String circleId, bool on) async {
    try {
      await ref
          .read(changeCircleProvider)
          .call(circleId, (circle) => circle.copyWith(photoPublic: on));
    } catch (_) {}
  }
}
