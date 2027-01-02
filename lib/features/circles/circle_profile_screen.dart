import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_area.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/rules/circle_bio.dart';
import 'package:muon/domain/use_cases/change_circle.dart';
import 'package:muon/features/circles/photo_crop_screen.dart';
import 'package:muon/features/circles/state/circle_photo_state.dart';
import 'package:muon/features/circles/state/circles_state.dart';

/// The face people in one circle see: its bio, and what else they may know.
/// Every change is saved at once.
class CircleProfileScreen extends ConsumerWidget {
  const CircleProfileScreen({required this.circleId, super.key});

  final String circleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final circle = ref.watch(circleProvider(circleId))?.circle;
    final name = ref.watch(myDisplayNameProvider).value?.trim() ?? '';
    void back() => context.go(RoutePaths.circle(circleId));
    final photo = ref.watch(circlePhotoProvider(circleId));
    final file = circle?.photoLocalPath;

    Future<void> changePhoto() async {
      final saver = ref.read(circlePhotoProvider(circleId).notifier);
      final navigator = Navigator.of(context);
      final picked = await saver.pick();
      if (picked == null || !context.mounted) {
        return;
      }
      final png = await navigator.push<Uint8List>(
        MaterialPageRoute(builder: (_) => PhotoCropScreen(picture: picked)),
      );
      if (png != null && context.mounted) {
        await ref.read(circlePhotoProvider(circleId).notifier).save(png);
      }
    }

    Widget switchRow(
      String title,
      bool value,
      Circle Function(Circle circle, bool on) change, {
      bool divided = true,
    }) {
      return MuonSwitchRow(
        title: title,
        value: value,
        divided: divided,
        onChanged: (on) => changeCircle(ref, circleId, (c) => change(c, on)),
      );
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: back,
            title: circle == null ? null : Strings.yourProfile(circle.name),
          ),
          if (circle != null)
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  MuonSpacing.cardEdge,
                  2,
                  MuonSpacing.cardEdge,
                  24 + MediaQuery.paddingOf(context).bottom,
                ),
                children: [
                  Center(
                    child: MuonAvatar(
                      colour: colours.circleColour(circle.colour),
                      initials: name.characters.take(1).toString(),
                      size: MuonShapes.profileAvatarSize,
                      initialSize: MuonTextStyles.profileInitialSize,
                      photo: file == null ? null : FileImage(File(file)),
                    ),
                  ),
                  Center(
                    child: MuonTextLink(
                      label: photo.saving
                          ? Strings.savingPhoto
                          : Strings.changePhoto,
                      onPressed: photo.saving ? null : changePhoto,
                    ),
                  ),
                  if (photo.error case final error?)
                    Center(child: MuonErrorLine(error)),
                  const SizedBox(height: 8),
                  _BioField(
                    key: ValueKey(circleId),
                    circleId: circleId,
                    saved: circle.bio ?? '',
                  ),
                  MuonSectionLabel(Strings.peopleCanSee(circle.name), top: 18),
                  MuonCard(
                    child: Column(
                      children: [
                        switchRow(
                          Strings.phoneNumber,
                          circle.showPhone,
                          (c, on) => c.copyWith(showPhone: on),
                          divided: false,
                        ),
                        switchRow(
                          Strings.lastSeen,
                          circle.showLastSeen,
                          (c, on) => c.copyWith(showLastSeen: on),
                        ),
                        switchRow(
                          Strings.whenTyping,
                          circle.showTyping,
                          (c, on) => c.copyWith(showTyping: on),
                        ),
                        switchRow(
                          Strings.whenRead,
                          circle.showReadReceipts,
                          (c, on) => c.copyWith(showReadReceipts: on),
                        ),
                        switchRow(
                          Strings.whenDontDisturbEnds,
                          circle.showHoldUntil,
                          (c, on) => c.copyWith(showHoldUntil: on),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 14, 8, 0),
                    child: Text(
                      Strings.otherCirclesSeeNothing,
                      style: MuonTextStyles.supporting(colours),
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

/// The bio as it is typed. Each change is saved on the phone at once, and sent
/// after a pause, or when the field goes away.
class _BioField extends ConsumerStatefulWidget {
  const _BioField({required this.circleId, required this.saved, super.key});

  final String circleId;

  /// What was saved when the field appeared. Later values are the field's own.
  final String saved;

  @override
  ConsumerState<_BioField> createState() => _BioFieldState();
}

class _BioFieldState extends ConsumerState<_BioField> {
  static const _pause = Duration(seconds: 1);

  late final _controller = TextEditingController(text: widget.saved);
  late final ChangeCircle _change;
  Timer? _send;

  @override
  void initState() {
    super.initState();
    _change = ref.read(changeCircleProvider);
  }

  @override
  void dispose() {
    if (_send?.isActive ?? false) {
      _send!.cancel();
      _change.send();
    }
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save(String text) async {
    _send?.cancel();
    _send = Timer(_pause, _change.send);
    try {
      await _change(
        widget.circleId,
        (circle) => circle.copyWith(bio: text),
        send: false,
      );
    } catch (_) {
      // Never log the error. It could hold the bio.
    }
  }

  @override
  Widget build(BuildContext context) {
    return MuonTextArea(
      label: Strings.bio,
      controller: _controller,
      inputFormatters: [_serverLength],
      onChanged: _save,
    );
  }
}

/// Stops the bio at the length the server accepts.
final _serverLength = TextInputFormatter.withFunction((before, after) {
  final cut = limitBio(after.text);
  if (cut == after.text) {
    return after;
  }
  // Already full: what was there stays, wherever the typing was.
  if (before.text.runes.length >= maxBioLength) {
    return before;
  }
  return TextEditingValue(
    text: cut,
    selection: TextSelection.collapsed(offset: cut.length),
  );
});
