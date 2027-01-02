import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/row.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/circles/state/circles_state.dart';

/// The people and groups in one circle.
class CirclePeopleScreen extends ConsumerWidget {
  const CirclePeopleScreen({required this.circleId, super.key});

  final String circleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final circle = ref.watch(circleProvider(circleId))?.circle;
    final people = ref.watch(circlePeopleProvider(circleId)).value;
    final groups = ref.watch(circleGroupsProvider(circleId)).value;
    void back() => context.go(RoutePaths.circle(circleId));

    Widget avatar(String name) {
      return MuonAvatar(
        colour: colours.circleColour(circle!.colour),
        initials: name.trim().characters.take(1).toString().toUpperCase(),
      );
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: back,
            title: circle == null ? null : Strings.peopleIn(circle.name),
          ),
          if (circle != null && people != null && groups != null)
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  MuonSpacing.cardEdge,
                  0,
                  MuonSpacing.cardEdge,
                  24 + MediaQuery.paddingOf(context).bottom,
                ),
                children: [
                  if (people.isEmpty && groups.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Text(
                        Strings.nobodyHere,
                        textAlign: TextAlign.center,
                        style: MuonTextStyles.stepBody(colours),
                      ),
                    ),
                  if (people.isNotEmpty) ...[
                    const MuonSectionLabel(Strings.people, top: 8),
                    MuonCard(
                      child: Column(
                        children: [
                          for (final (place, person) in people.indexed)
                            MuonRow(
                              leading: avatar(
                                person.name ?? person.username ?? '',
                              ),
                              title: person.name ?? person.username ?? '',
                              subtitle: person.username == null
                                  ? null
                                  : '${Strings.usernamePrefix}'
                                        '${person.username}',
                              divided: place > 0,
                            ),
                        ],
                      ),
                    ),
                  ],
                  if (groups.isNotEmpty) ...[
                    MuonSectionLabel(
                      Strings.groups,
                      top: people.isEmpty ? 8 : 16,
                    ),
                    MuonCard(
                      child: Column(
                        children: [
                          for (final (place, group) in groups.indexed)
                            MuonRow(
                              leading: avatar(group.name),
                              title: group.name,
                              subtitle: Strings.members(group.members),
                              divided: place > 0,
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  // Adding someone comes with milestone 3.
                  const MuonOutlinedButton(label: Strings.addSomeone),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
