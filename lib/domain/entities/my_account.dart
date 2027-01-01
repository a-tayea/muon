import 'package:meta/meta.dart';

enum AccountTheme { system, light, dark }

enum PhoneState { waiting, active, signedOut }

/// The signed-in account on this phone. Its keys are read separately.
@immutable
class MyAccount {
  const MyAccount({
    required this.accountId,
    required this.deviceId,
    required this.username,
    required this.displayName,
    required this.openMessaging,
    required this.timeZone,
    required this.theme,
    required this.assistantEnabled,
    required this.phoneState,
    this.usernameChangedAt,
    this.phone,
    this.waitingUntil,
    this.lastBackupAt,
  });

  final String accountId;
  final String deviceId;
  final String username;
  final DateTime? usernameChangedAt;
  final String displayName;
  final String? phone;
  final bool openMessaging;
  final String timeZone;
  final AccountTheme theme;
  final bool assistantEnabled;
  final PhoneState phoneState;
  final DateTime? waitingUntil;
  final DateTime? lastBackupAt;

  /// Saved with its keys, before the server said the account exists.
  bool get isUnconfirmed =>
      phoneState == PhoneState.waiting && waitingUntil == null;

  @override
  bool operator ==(Object other) {
    return other is MyAccount &&
        other.accountId == accountId &&
        other.deviceId == deviceId &&
        other.username == username &&
        other.usernameChangedAt == usernameChangedAt &&
        other.displayName == displayName &&
        other.phone == phone &&
        other.openMessaging == openMessaging &&
        other.timeZone == timeZone &&
        other.theme == theme &&
        other.assistantEnabled == assistantEnabled &&
        other.phoneState == phoneState &&
        other.waitingUntil == waitingUntil &&
        other.lastBackupAt == lastBackupAt;
  }

  @override
  int get hashCode => Object.hash(
        accountId,
        deviceId,
        username,
        usernameChangedAt,
        displayName,
        phone,
        openMessaging,
        timeZone,
        theme,
        assistantEnabled,
        phoneState,
        waitingUntil,
        lastBackupAt,
      );
}
