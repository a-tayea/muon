import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/form_field.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/swatch.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/rules/circle_name.dart';
import 'package:muon/domain/rules/new_circle.dart';
import 'package:muon/features/circles/state/edit_circle_state.dart';

const _colourNames = {
  'ochre': Strings.ochre,
  'blue': Strings.blue,
  'violet': Strings.violet,
  'rose': Strings.rose,
  'grey': Strings.grey,
};

/// New circle, and with [circleId] the name and colour of that circle.
class EditCircleScreen extends ConsumerStatefulWidget {
  const EditCircleScreen({this.circleId, super.key});

  final String? circleId;

  @override
  ConsumerState<EditCircleScreen> createState() => _EditCircleScreenState();
}

class _EditCircleScreenState extends ConsumerState<EditCircleScreen> {
  final _name = TextEditingController();

  @override
  void initState() {
    super.initState();
    _name.addListener(() => setState(() {}));
    _fill();
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final circleId = widget.circleId;
    final provider = editCircleNotifierProvider(circleId);
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final isNew = circleId == null;
    final problem = circleNameProblem(_name.text);
    final ready = problem == null && state.colour != null && !state.busy;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: () => context.go(
              isNew ? RoutePaths.circles : RoutePaths.circle(circleId),
            ),
            title: isNew ? Strings.newCircle : Strings.nameAndColour,
          ),
          Expanded(
            // The button is at the bottom, and scrolls with the rest when the
            // keyboard or large text leaves too little room.
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      MuonSpacing.cardEdge,
                      4,
                      MuonSpacing.cardEdge,
                      28 + MediaQuery.paddingOf(context).bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        MuonFormField(
                          label: Strings.circleName,
                          help: Strings.onlyYouSeeName,
                          error: problem == CircleNameProblem.tooLong
                              ? Strings.circleNameTooLong
                              : null,
                          controller: _name,
                          autofocus: true,
                          autocorrect: false,
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _save(),
                        ),
                        const MuonSectionLabel(Strings.colour, top: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          // Wraps at large text.
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            runSpacing: 8,
                            children: [
                              for (final name in circleColourNames)
                                MuonSwatch(
                                  colour: colours.circleColour(name),
                                  name: _colourNames[name]!,
                                  chosen: name == state.colour,
                                  onTap: () => notifier.pick(colour: name),
                                ),
                            ],
                          ),
                        ),
                        if (isNew) ...[
                          const MuonSectionLabel(Strings.theyCanSend, top: 20),
                          MuonCard(
                            child: Column(
                              children: [
                                MuonSwitchRow(
                                  title: Strings.images,
                                  value: state.allowImage,
                                  onChanged: (on) =>
                                      notifier.pick(allowImage: on),
                                ),
                                MuonSwitchRow(
                                  title: Strings.files,
                                  value: state.allowFile,
                                  divided: true,
                                  onChanged: (on) =>
                                      notifier.pick(allowFile: on),
                                ),
                                MuonSwitchRow(
                                  title: Strings.voiceNotes,
                                  value: state.allowVoice,
                                  divided: true,
                                  onChanged: (on) =>
                                      notifier.pick(allowVoice: on),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 12, 8, 0),
                            child: Text(
                              Strings.startsAvailable,
                              style: MuonTextStyles.supporting(colours),
                            ),
                          ),
                        ],
                        const Spacer(),
                        const SizedBox(height: 12),
                        if (state.failed) ...[
                          const MuonErrorLine(Strings.notSaved),
                          const SizedBox(height: 12),
                        ],
                        MuonMainButton(
                          label: !isNew
                              ? Strings.save
                              : problem == null
                              ? Strings.createCircle(_name.text.trim())
                              : Strings.create,
                          onPressed: ready ? _save : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fill() async {
    final provider = editCircleNotifierProvider(widget.circleId);
    // Kept alive by build, which watches it.
    final name = await ref.read(provider.notifier).load();
    if (mounted && _name.text.isEmpty) {
      _name.text = name;
    }
  }

  Future<void> _save() async {
    final provider = editCircleNotifierProvider(widget.circleId);
    final id = await ref.read(provider.notifier).save(_name.text);
    if (id != null && mounted) {
      context.go(RoutePaths.circle(id));
    }
  }
}
