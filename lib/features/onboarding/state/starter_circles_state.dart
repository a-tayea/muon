import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';

/// Why the circles could not be made.
enum StarterCirclesError { offline, tooManyTries, notMade }

String starterCircleName(StarterCircle circle) {
  return switch (circle) {
    StarterCircle.family => Strings.family,
    StarterCircle.friends => Strings.friends,
    StarterCircle.work => Strings.work,
    StarterCircle.others => Strings.others,
  };
}

/// What was chosen on the starter steps. Nothing is made until the last one.
class StarterCirclesState {
  const StarterCirclesState({
    this.chosen = const {
      StarterCircle.family,
      StarterCircle.friends,
      StarterCircle.work,
    },
    this.picked = StarterCircle.friends,
    this.busy = false,
    this.error,
  });

  final Set<StarterCircle> chosen;

  /// The main circle the user tapped, even if it is no longer chosen.
  final StarterCircle picked;

  /// While the circles are being made.
  final bool busy;
  final StarterCirclesError? error;

  /// The chosen circles, in the order they are shown.
  List<StarterCircle> get inOrder {
    return [
      for (final circle in StarterCircle.values)
        if (chosen.contains(circle)) circle,
    ];
  }

  /// Null only when nothing is chosen.
  StarterCircle? get main {
    return chosen.contains(picked) ? picked : inOrder.firstOrNull;
  }

  StarterCirclesState copyWith({
    Set<StarterCircle>? chosen,
    StarterCircle? picked,
    bool busy = false,
    StarterCirclesError? error,
  }) {
    return StarterCirclesState(
      chosen: chosen ?? this.chosen,
      picked: picked ?? this.picked,
      busy: busy,
      error: error,
    );
  }
}

class StarterCirclesNotifier extends Notifier<StarterCirclesState> {
  @override
  StarterCirclesState build() => const StarterCirclesState();

  void toggle(StarterCircle circle) {
    if (state.busy) {
      return;
    }
    final chosen = {...state.chosen};
    if (!chosen.remove(circle)) {
      chosen.add(circle);
    }
    state = state.copyWith(chosen: chosen);
  }

  void pickMain(StarterCircle circle) {
    if (!state.busy) {
      state = state.copyWith(picked: circle);
    }
  }

  void clearError() {
    if (!state.busy && state.error != null) {
      state = state.copyWith();
    }
  }

  /// Makes the chosen circles. Returns true when it is done.
  Future<bool> finish() async {
    final main = state.main;
    if (state.busy || main == null) {
      return false;
    }
    state = state.copyWith(busy: true);
    final error = await _create(main);
    if (!ref.mounted) {
      return false;
    }
    // Stays busy after success, until the next screen takes over.
    state = error == null
        ? state.copyWith(busy: true)
        : state.copyWith(error: error);
    return error == null;
  }

  Future<StarterCirclesError?> _create(StarterCircle main) async {
    try {
      final create = ref.read(createStarterCirclesProvider);
      await create({
        for (final circle in state.inOrder) circle: starterCircleName(circle),
      }, main: main);
      return null;
    } on Offline {
      return StarterCirclesError.offline;
    } on RateLimited {
      return StarterCirclesError.tooManyTries;
    } catch (_) {
      // Never log the error. It could name a key or a circle.
      return StarterCirclesError.notMade;
    }
  }
}

final starterCirclesNotifierProvider =
    NotifierProvider.autoDispose<StarterCirclesNotifier, StarterCirclesState>(
      StarterCirclesNotifier.new,
    );
