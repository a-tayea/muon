import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/rules/allowed_message_types.dart';
import 'package:muon/domain/rules/circle_name.dart';
import 'package:muon/domain/rules/new_circle.dart';

/// Why [typed] cannot be a circle's name, or null. Spaces at its ends are not
/// part of it, and an emoji counts as one character.
CircleNameProblem? circleNameProblem(String typed) {
  final name = typed.trim();
  return checkCircleName(name, length: name.characters.length);
}

class EditCircleState {
  const EditCircleState({
    required this.allowImage,
    required this.allowFile,
    required this.allowVoice,
    this.colour,
    this.busy = false,
    this.failed = false,
  });

  /// Null while the phone is reading the circles.
  final String? colour;

  /// What a new circle lets its people send. Not shown when renaming.
  final bool allowImage;
  final bool allowFile;
  final bool allowVoice;

  final bool busy;

  /// The phone could not save it.
  final bool failed;

  EditCircleState copyWith({
    String? colour,
    bool? allowImage,
    bool? allowFile,
    bool? allowVoice,
    bool busy = false,
    bool failed = false,
  }) {
    return EditCircleState(
      colour: colour ?? this.colour,
      allowImage: allowImage ?? this.allowImage,
      allowFile: allowFile ?? this.allowFile,
      allowVoice: allowVoice ?? this.allowVoice,
      busy: busy,
      failed: failed,
    );
  }
}

/// A new circle, or with an ID the name and colour of that one.
class EditCircleNotifier extends Notifier<EditCircleState> {
  EditCircleNotifier(this.circleId);

  final String? circleId;

  @override
  EditCircleState build() {
    // R-TYPE-4: a circle the user makes starts like Friends and Work.
    final types = defaultMessageTypeFlags(DefaultMessageTypeAudience.friends);
    return EditCircleState(
      allowImage: types.allowImage,
      allowFile: types.allowFile,
      allowVoice: types.allowVoice,
    );
  }

  /// Chooses the colour to start with, and returns the circle's name, which is
  /// empty for a new one.
  Future<String> load() async {
    final circles = await ref.read(myCirclesRepositoryProvider).read();
    if (!ref.mounted) {
      return '';
    }
    final id = circleId;
    if (id == null) {
      final used = [for (final circle in circles) circle.colour];
      state = state.copyWith(
        colour: state.colour ?? firstUnusedCircleColour(used),
      );
      return '';
    }
    final circle = circles.where((circle) => circle.id == id).firstOrNull;
    state = state.copyWith(colour: state.colour ?? circle?.colour);
    return circle?.name ?? '';
  }

  void pick({
    String? colour,
    bool? allowImage,
    bool? allowFile,
    bool? allowVoice,
  }) {
    state = state.copyWith(
      colour: colour,
      allowImage: allowImage,
      allowFile: allowFile,
      allowVoice: allowVoice,
      busy: state.busy,
    );
  }

  /// Returns the ID of the saved circle, or null when nothing was saved.
  Future<String?> save(String typed) async {
    final colour = state.colour;
    if (state.busy || colour == null || circleNameProblem(typed) != null) {
      return null;
    }
    state = state.copyWith(busy: true);
    final name = typed.trim();
    try {
      final id = circleId;
      if (id == null) {
        // Stays busy after success, until the screen is left.
        return await ref
            .read(createCircleProvider)
            .call(
              name: name,
              colour: colour,
              allowImage: state.allowImage,
              allowFile: state.allowFile,
              allowVoice: state.allowVoice,
            );
      }
      await ref
          .read(changeCircleProvider)
          .call(id, (c) => c.copyWith(name: name, colour: colour));
      return id;
    } catch (_) {
      // Never log the error. It could name the circle.
      if (ref.mounted) {
        state = state.copyWith(failed: true);
      }
      return null;
    }
  }
}

final editCircleNotifierProvider = NotifierProvider.autoDispose
    .family<EditCircleNotifier, EditCircleState, String?>(
      EditCircleNotifier.new,
    );
