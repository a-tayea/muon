import 'dart:convert';
import 'dart:typed_data';

import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';

const accountId = '00000000-0000-4000-8000-000000000001';

/// An account as the phone saves it.
MyAccount testAccount({
  String id = accountId,
  PhoneState phoneState = PhoneState.active,
  String username = 'ahmed',
  String displayName = 'Ahmed',
}) {
  return MyAccount(
    accountId: id,
    deviceId: 'device-1',
    username: username,
    displayName: displayName,
    openMessaging: false,
    timeZone: 'Africa/Cairo',
    theme: AccountTheme.system,
    assistantEnabled: false,
    phoneState: phoneState,
  );
}

/// The server's side of account creation and key packages.
class FakeAccountRepository implements AccountRepository {
  String? signedIn = accountId;

  /// The phone the server holds as active, once an account exists.
  String? activeDeviceId;
  String? username;
  Uint8List? identityPublicKey;

  int singleUse = 0;
  bool hasLastResort = false;
  final List<NewKeyPackages> published = [];

  int createCalls = 0;

  /// What the last account was asked to be created with.
  ({
    String username,
    String displayName,
    String timeZone,
    String appVersion,
  })? asked;

  /// Returned instead of creating an account.
  CreateAccountResult? refusal;

  /// Thrown before the server acts, as when the phone is offline.
  Failure? createFailure;

  /// The account is created but the answer never arrives.
  bool loseCreateAnswer = false;
  Failure? publishFailure;

  /// Names already used by someone else.
  final Set<String> takenNames = {};

  /// Runs while the server handles account creation, between its check for an
  /// existing account and its check of the username, as in the SQL.
  Future<void> Function()? duringCreate;

  @override
  Future<String?> signedInAccountId() async => signedIn;

  @override
  Future<CreateAccountResult> createAccount({
    required String username,
    required String displayName,
    required String timeZone,
    required Uint8List identityPublicKey,
    required String deviceId,
    required String appVersion,
    String? phone,
  }) async {
    createCalls++;
    asked = (
      username: username,
      displayName: displayName,
      timeZone: timeZone,
      appVersion: appVersion,
    );
    final existed = activeDeviceId != null;
    await duringCreate?.call();
    final failure = createFailure;
    if (failure != null) {
      throw failure;
    }
    final refused = refusal;
    if (refused != null) {
      return refused;
    }
    if (existed) {
      return CreateAccountResult.accountExists;
    }
    // Another request may have landed while this one waited.
    if (this.username == username || takenNames.contains(username)) {
      return CreateAccountResult.usernameTaken;
    }
    if (activeDeviceId != null) {
      return CreateAccountResult.accountExists;
    }
    activeDeviceId = deviceId;
    this.username = username;
    this.identityPublicKey = identityPublicKey;
    if (loseCreateAnswer) {
      loseCreateAnswer = false;
      throw const Offline();
    }
    return CreateAccountResult.created;
  }

  @override
  Future<KeyPackageStatus> keyPackageStatus(String deviceId) async {
    if (deviceId != activeDeviceId) {
      throw const NotAllowed();
    }
    return KeyPackageStatus(singleUse: singleUse, hasLastResort: hasLastResort);
  }

  @override
  Future<void> publishKeyPackages(
    String deviceId,
    NewKeyPackages packages,
  ) async {
    if (deviceId != activeDeviceId) {
      throw const NotAllowed();
    }
    final failure = publishFailure;
    if (failure != null) {
      throw failure;
    }
    published.add(packages);
    singleUse += packages.singleUse.length;
    hasLastResort = hasLastResort || packages.lastResort != null;
  }
}

class FakeMyAccountRepository implements MyAccountRepository {
  MyAccount? account;
  AccountKeys? keys;

  @override
  Future<MyAccount?> read() async => account;

  @override
  Future<AccountKeys?> readKeys() async => keys;

  @override
  Future<void> saveUnconfirmed(MyAccount account, AccountKeys keys) async {
    if (this.account != null && !this.account!.isUnconfirmed) {
      throw StateError('would replace a confirmed account');
    }
    this.account = account;
    this.keys = keys;
  }

  @override
  Future<void> confirm(String deviceId) async {
    final old = account;
    if (old == null || !old.isUnconfirmed || old.deviceId != deviceId) {
      throw const Unknown();
    }
    account = MyAccount(
      accountId: old.accountId,
      deviceId: old.deviceId,
      username: old.username,
      displayName: old.displayName,
      phone: old.phone,
      openMessaging: old.openMessaging,
      timeZone: old.timeZone,
      theme: old.theme,
      assistantEnabled: old.assistantEnabled,
      phoneState: PhoneState.active,
    );
  }

  @override
  Future<void> discardUnconfirmed() async {
    if (account?.isUnconfirmed ?? false) {
      account = null;
      keys = null;
    }
  }
}

/// Makes recognisable keys without any cryptography.
class FakeAccountKeyService implements KeyService {
  int opens = 0;
  int keySets = 0;
  int _packages = 0;

  @override
  Future<void> ensureOpen() async => opens++;

  @override
  Future<AccountKeys> createAccountKeys() async {
    keySets++;
    return AccountKeys(
      identityPrivateKey: utf8.encode('private $keySets'),
      identityPublicKey: utf8.encode('public $keySets'),
      circleDataKey: utf8.encode('circle $keySets'),
    );
  }

  @override
  Future<NewKeyPackages> createKeyPackages({
    required String accountId,
    required AccountKeys keys,
    required int singleUse,
    required bool lastResort,
  }) async {
    Uint8List next() => utf8.encode('package ${++_packages}');
    return NewKeyPackages(
      singleUse: [for (var i = 0; i < singleUse; i++) next()],
      lastResort: lastResort ? next() : null,
    );
  }

  @override
  Future<void> open() async {}

  @override
  Future<void> close() async {}

  @override
  Future<T> enqueue<T>(Future<T> Function() work) => work();

  @override
  Future<Uint8List> openMessage({
    required List<int> groupId,
    required List<int> messageBytes,
  }) async {
    return Uint8List(0);
  }

  @override
  Future<void> joinGroup(List<int> welcomeBytes) async {}
}
