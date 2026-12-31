import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';

class WelcomeState {
  const WelcomeState({
    this.busy = false,
    this.failed = false,
  });

  final bool busy;
  final bool failed;

  WelcomeState copyWith({
    bool? busy,
    bool? failed,
  }) {
    return WelcomeState(
      busy: busy ?? this.busy,
      failed: failed ?? this.failed,
    );
  }
}

class WelcomeNotifier extends Notifier<WelcomeState> {
  @override
  WelcomeState build() => const WelcomeState();

  Future<SignInResult> continueWithGoogle() async {
    if (state.busy) {
      return SignInResult.cancelled;
    }
    state = const WelcomeState(busy: true);
    try {
      final result = await ref.read(signInGatewayProvider).signInWithGoogle();
      switch (result) {
        case SignInResult.success:
          state = const WelcomeState();
        case SignInResult.cancelled:
          state = const WelcomeState();
        case SignInResult.failed:
          state = const WelcomeState(failed: true);
      }
      return result;
    } catch (_) {
      state = const WelcomeState(failed: true);
      return SignInResult.failed;
    }
  }
}

final welcomeNotifierProvider =
    NotifierProvider<WelcomeNotifier, WelcomeState>(WelcomeNotifier.new);
