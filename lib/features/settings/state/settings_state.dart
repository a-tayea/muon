import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';

/// The account of this phone, now and after every change.
final myAccountProvider = StreamProvider.autoDispose<MyAccount?>((ref) {
  return ref.watch(myAccountRepositoryProvider).watch();
});

/// The main circle. Null while the phone is reading.
final mainCircleProvider = StreamProvider.autoDispose<Circle?>((ref) {
  return ref.watch(myCirclesRepositoryProvider).watch().map(
    (circles) => circles
        .map((entry) => entry.circle)
        .where((circle) => circle.isMain)
        .firstOrNull,
  );
});

final signedInEmailProvider = FutureProvider.autoDispose<String?>((ref) {
  return ref.watch(accountRepositoryProvider).signedInEmail();
});

/// Fetches the profile the server holds. Nothing is shown or logged when it
/// cannot: the phone's copy stays, and being offline is normal.
Future<void> refreshProfile(WidgetRef ref) async {
  try {
    await ref.read(editProfileProvider).refresh();
  } catch (_) {}
}

enum OpenMessagingError { offline, notSaved }

/// Switches "People who know my username can message me", and keeps it as the
/// server has it. The state says why the last try failed.
class OpenMessagingNotifier extends Notifier<OpenMessagingError?> {
  bool _saving = false;

  @override
  OpenMessagingError? build() => null;

  Future<void> set(bool on) async {
    if (_saving) {
      return;
    }
    _saving = true;
    state = null;
    final editProfile = ref.read(editProfileProvider);
    final myAccount = ref.read(myAccountRepositoryProvider);
    OpenMessagingError? error;
    try {
      await editProfile.update(openMessaging: on);
    } on Offline {
      error = OpenMessagingError.offline;
    } catch (_) {
      // Never log the error.
      error = OpenMessagingError.notSaved;
    }
    if (error != null) {
      // The server may have saved it and only the answer was lost.
      try {
        await editProfile.refresh();
        if ((await myAccount.read())?.openMessaging == on) {
          error = null;
        }
      } catch (_) {
        // The next look at the screen tries again.
      }
    }
    _saving = false;
    if (ref.mounted) {
      state = error;
    }
  }

  /// Reads what the server holds. Once it is read, the switch shows the truth,
  /// so an earlier failure is no longer said.
  Future<void> refresh() async {
    final editProfile = ref.read(editProfileProvider);
    try {
      await editProfile.refresh();
    } catch (_) {
      // Being offline is normal. The phone's copy stays.
      return;
    }
    if (ref.mounted) {
      state = null;
    }
  }
}

final openMessagingProvider = NotifierProvider.autoDispose<
    OpenMessagingNotifier, OpenMessagingError?>(OpenMessagingNotifier.new);
