import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/app_version.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/rules/account_names.dart';
import 'package:muon/domain/rules/account_time_zone.dart';

enum NameError { missing, tooLong }

/// What the username field says went wrong. The last five are not about the
/// username itself.
enum UsernameError {
  taken,
  invalid,
  offline,
  tooManyTries,
  accountOnAnotherPhone,
  otherAccountOnThisPhone,
  notCreated,
}

class UsernameState {
  const UsernameState({
    this.busy = false,
    this.nameError,
    this.usernameError,
    this.refused = '',
    this.waitMinutes = 0,
  });

  /// While the account is being made, or the phone is signing out.
  final bool busy;
  final NameError? nameError;
  final UsernameError? usernameError;

  /// The username [usernameError] is about.
  final String refused;

  /// With [UsernameError.tooManyTries], how long until the next try. 0 when
  /// that is not known.
  final int waitMinutes;
}

class UsernameNotifier extends Notifier<UsernameState> {
  @override
  UsernameState build() => const UsernameState();

  void clearNameError() {
    if (state.nameError != null) {
      state = UsernameState(
        busy: state.busy,
        usernameError: state.usernameError,
        refused: state.refused,
        waitMinutes: state.waitMinutes,
      );
    }
  }

  void clearUsernameError() {
    if (state.usernameError != null) {
      state = UsernameState(busy: state.busy, nameError: state.nameError);
    }
  }

  /// The names of an attempt that got no answer, so they can be shown again.
  /// Never another user's.
  Future<({String name, String username})?> unfinished() async {
    try {
      final saved = await ref.read(myAccountRepositoryProvider).read();
      if (saved == null || !saved.isUnconfirmed) {
        return null;
      }
      final signedIn =
          await ref.read(accountRepositoryProvider).signedInAccountId();
      if (saved.accountId != signedIn) {
        return null;
      }
      return (name: saved.displayName, username: saved.username);
    } catch (_) {
      // The fields stay empty.
      return null;
    }
  }

  /// Returns true when the account was created. The names are checked only
  /// here, never while typing.
  Future<bool> submit({required String name, required String username}) async {
    if (state.busy) {
      return false;
    }
    final displayName = name.trim();
    final nameError = switch (checkDisplayName(displayName)) {
      null => null,
      DisplayNameProblem.missing => NameError.missing,
      DisplayNameProblem.tooLong => NameError.tooLong,
    };
    final usernameError =
        isWellFormedUsername(username) ? null : UsernameError.invalid;
    if (nameError != null || usernameError != null) {
      state = UsernameState(
        nameError: nameError,
        usernameError: usernameError,
        refused: username,
      );
      return false;
    }
    state = const UsernameState(busy: true);
    final (error, retryAt) = await _create(displayName, username);
    if (!ref.mounted) {
      return false;
    }
    // Stays busy after success, until the next screen takes over.
    state = error == null
        ? const UsernameState(busy: true)
        : UsernameState(
            usernameError: error,
            refused: username,
            waitMinutes: _minutesUntil(retryAt),
          );
    return error == null;
  }

  /// Returns true when the phone signed out.
  Future<bool> signOut() async {
    if (state.busy) {
      return false;
    }
    state = const UsernameState(busy: true);
    try {
      await ref.read(signInGatewayProvider).signOut();
    } catch (_) {
      if (ref.mounted) {
        state = const UsernameState();
      }
      return false;
    }
    return true;
  }

  /// Rounded up. Never more than the server's window of an hour, in case the
  /// phone's clock is wrong.
  int _minutesUntil(DateTime? time) {
    if (time == null) {
      return 0;
    }
    final left = time.difference(ref.read(clockProvider).now());
    final minutes = (left.inSeconds / Duration.secondsPerMinute).ceil();
    return minutes.clamp(0, Duration.minutesPerHour);
  }

  /// No error when the account was created. The time is when to try again,
  /// after too many tries.
  Future<(UsernameError?, DateTime?)> _create(
    String displayName,
    String username,
  ) async {
    final createAccount = ref.read(createAccountProvider);
    final timeZone = ref.read(deviceTimeZoneProvider);
    try {
      final result = await createAccount(
        username: username,
        displayName: displayName,
        timeZone: accountTimeZone(await timeZone.name()),
        appVersion: appVersion,
      );
      final error = switch (result) {
        CreateAccountResult.created => null,
        CreateAccountResult.usernameTaken => UsernameError.taken,
        CreateAccountResult.usernameInvalid => UsernameError.invalid,
        CreateAccountResult.accountExists =>
          UsernameError.accountOnAnotherPhone,
      };
      return (error, null);
    } on Offline {
      return (UsernameError.offline, null);
    } on RateLimited catch (failure) {
      return (UsernameError.tooManyTries, failure.retryAt);
    } on NotAllowed {
      final error = await _holdsAnotherAccount()
          ? UsernameError.otherAccountOnThisPhone
          : UsernameError.notCreated;
      return (error, null);
    } catch (_) {
      // Never log the error. It could name a key or the username.
      return (UsernameError.notCreated, null);
    }
  }

  Future<bool> _holdsAnotherAccount() async {
    try {
      final saved = await ref.read(myAccountRepositoryProvider).read();
      final signedIn =
          await ref.read(accountRepositoryProvider).signedInAccountId();
      return saved != null &&
          !saved.isUnconfirmed &&
          signedIn != null &&
          saved.accountId != signedIn;
    } catch (_) {
      return false;
    }
  }
}

final usernameNotifierProvider =
    NotifierProvider.autoDispose<UsernameNotifier, UsernameState>(
  UsernameNotifier.new,
);
