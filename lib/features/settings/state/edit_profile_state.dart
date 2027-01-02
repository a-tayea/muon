import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/rules/account_names.dart';

/// What can be edited on a screen of its own. Each name is its route.
enum ProfileField { name, username, phone }

enum ProfileError {
  nameMissing,
  nameTooLong,
  phoneTooLong,
  usernameInvalid,
  usernameTaken,
  usernameTooSoon,
  offline,
  tooManyTries,
  notSaved,
}

class EditProfileState {
  const EditProfileState({
    this.busy = false,
    this.error,
    this.refused = '',
    this.nextAt,
    this.waitMinutes = 0,
  });

  final bool busy;
  final ProfileError? error;

  /// The value [error] is about.
  final String refused;

  /// With [ProfileError.usernameTooSoon], when a change becomes possible.
  final DateTime? nextAt;

  /// With [ProfileError.tooManyTries], how long until the next try.
  final int waitMinutes;
}

class EditProfileNotifier extends Notifier<EditProfileState> {
  @override
  EditProfileState build() => const EditProfileState();

  void clearError() {
    if (state.error != null) {
      state = EditProfileState(busy: state.busy);
    }
  }

  /// Returns true when the server saved it.
  Future<bool> save(ProfileField field, String typed) async {
    if (state.busy) {
      return false;
    }
    final value = field == ProfileField.username ? typed : typed.trim();
    final problem = _check(field, value);
    if (problem != null) {
      state = EditProfileState(error: problem, refused: value);
      return false;
    }
    state = const EditProfileState(busy: true);
    final result = await _send(field, value);
    if (!ref.mounted) {
      return false;
    }
    // Stays busy after success, until the screen is left.
    state = result ?? const EditProfileState(busy: true);
    return result == null;
  }

  ProfileError? _check(ProfileField field, String value) {
    switch (field) {
      case ProfileField.name:
        return switch (checkDisplayName(value)) {
          null => null,
          DisplayNameProblem.missing => ProfileError.nameMissing,
          DisplayNameProblem.tooLong => ProfileError.nameTooLong,
        };
      case ProfileField.username:
        return isWellFormedUsername(value)
            ? null
            : ProfileError.usernameInvalid;
      case ProfileField.phone:
        return value.runes.length > maxPhoneLength
            ? ProfileError.phoneTooLong
            : null;
    }
  }

  /// Null when it was saved.
  Future<EditProfileState?> _send(ProfileField field, String value) async {
    final editProfile = ref.read(editProfileProvider);
    final clock = ref.read(clockProvider);
    EditProfileState refusal(ProfileError error, {DateTime? nextAt}) {
      return EditProfileState(error: error, refused: value, nextAt: nextAt);
    }

    try {
      switch (field) {
        case ProfileField.name:
          await editProfile.update(displayName: value);
        case ProfileField.phone:
          await editProfile.update(phone: value);
        case ProfileField.username:
          return switch (await editProfile.changeUsername(value)) {
            UsernameChanged() => null,
            UsernameTaken() => refusal(ProfileError.usernameTaken),
            UsernameNotValid() => refusal(ProfileError.usernameInvalid),
            UsernameTooSoon(:final nextAt) => refusal(
              ProfileError.usernameTooSoon,
              nextAt: nextAt,
            ),
          };
      }
      return null;
    } on Offline {
      return refusal(ProfileError.offline);
    } on RateLimited catch (failure) {
      // Never more than the server's window of an hour, in case the phone's
      // clock is wrong.
      final left = failure.retryAt.difference(clock.now()).inSeconds;
      return EditProfileState(
        error: ProfileError.tooManyTries,
        waitMinutes: (left / Duration.secondsPerMinute).ceil().clamp(
          0,
          Duration.minutesPerHour,
        ),
      );
    } catch (_) {
      // Never log the error. It could name the username.
      return refusal(ProfileError.notSaved);
    }
  }
}

final editProfileNotifierProvider =
    NotifierProvider.autoDispose<EditProfileNotifier, EditProfileState>(
  EditProfileNotifier.new,
);
