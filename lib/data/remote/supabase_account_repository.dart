import 'dart:typed_data';

import 'package:muon/data/remote/server_call.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The server's account functions. Never logs what it sends or receives.
class SupabaseAccountRepository implements AccountRepository {
  SupabaseAccountRepository(
    this._connect, {
    this.timeLimit = const Duration(seconds: 30),
    this.standingTimeLimit = const Duration(seconds: 10),
  });

  /// How long one request may take. Without a limit, one that never returns
  /// would hold up every later attempt to create the account.
  final Duration timeLimit;

  /// Shorter, because the next screen waits for the answer.
  final Duration standingTimeLimit;

  /// Starts Supabase on first use, so the app also opens offline.
  final Future<SupabaseClient> Function() _connect;

  @override
  Future<String?> signedInAccountId() async {
    try {
      final client = await _connect().timeout(timeLimit);
      return client.auth.currentSession?.user.id;
    } catch (_) {
      throw const Unknown();
    }
  }

  @override
  Future<String?> signedInEmail() async {
    try {
      final client = await _connect().timeout(timeLimit);
      return client.auth.currentSession?.user.email;
    } catch (_) {
      throw const Unknown();
    }
  }

  @override
  Future<PhoneStanding> phoneStanding(String? deviceId) async {
    final Object? reply;
    try {
      reply = await callServer(
        _connect,
        'phone_status',
        {'p_device_id': deviceId},
        timeLimit: standingTimeLimit,
      );
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
    return switch (reply) {
      'no_account' => PhoneStanding.noAccount,
      'active' => PhoneStanding.active,
      'not_active' => PhoneStanding.notActive,
      _ => throw const Unknown(),
    };
  }

  @override
  Future<MyProfile> myProfile(String deviceId) async {
    try {
      return _profile(await _call('my_profile', {'p_device_id': deviceId}));
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
  }

  @override
  Future<MyProfile> updateProfile(
    String deviceId, {
    String? displayName,
    String? phone,
    bool? openMessaging,
  }) async {
    try {
      return _profile(
        await _call('update_profile', {
          'p_device_id': deviceId,
          'p_display_name': ?displayName,
          'p_phone': ?phone,
          'p_open_messaging': ?openMessaging,
        }),
      );
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
  }

  @override
  Future<UsernameChange> changeUsername(
    String deviceId,
    String username,
  ) async {
    try {
      final reply = await _call('change_username', {
        'p_device_id': deviceId,
        'p_username': username,
      });
      return UsernameChanged(_profile(reply));
    } on PostgrestException catch (error) {
      switch (refusalOf(error)) {
        case 'username_taken':
          return const UsernameTaken();
        case 'invalid_username':
          return const UsernameNotValid();
        case 'username_change_too_soon':
          final nextAt = DateTime.tryParse('${error.details}');
          if (nextAt != null) {
            return UsernameTooSoon(nextAt.toUtc());
          }
      }
      throw failureOf(error);
    }
  }

  MyProfile _profile(Object? reply) {
    if (reply case {
      'username': final String username,
      'username_changed_at': final String? changedAt,
      'display_name': final String displayName,
      'phone': final String? phone,
      'open_messaging': final bool openMessaging,
    }) {
      return MyProfile(
        username: username,
        usernameChangedAt: changedAt == null
            ? null
            : DateTime.tryParse(changedAt)?.toUtc(),
        displayName: displayName,
        phone: phone,
        openMessaging: openMessaging,
      );
    }
    throw const Unknown();
  }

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
    try {
      await _call('create_account', {
        'p_username': username,
        'p_display_name': displayName,
        'p_time_zone': timeZone,
        'p_identity_key': bytea(identityPublicKey),
        'p_device_id': deviceId,
        'p_app_version': appVersion,
        'p_phone': phone,
      });
      return CreateAccountResult.created;
    } on PostgrestException catch (error) {
      return switch (refusalOf(error)) {
        'username_taken' => CreateAccountResult.usernameTaken,
        'invalid_username' => CreateAccountResult.usernameInvalid,
        'account_exists' => CreateAccountResult.accountExists,
        _ => throw failureOf(error),
      };
    }
  }

  @override
  Future<KeyPackageStatus> keyPackageStatus(String deviceId) async {
    final Object? reply;
    try {
      reply = await _call('key_package_status', {'p_device_id': deviceId});
    } on PostgrestException catch (error) {
      // The server checks the phone first, so this one is active and only the
      // account is not. [NotAllowed] would say it is some other phone's.
      if (refusalOf(error) == 'account_not_active') {
        throw const Unknown();
      }
      throw failureOf(error);
    }
    if (reply case {
      'single_use': final int singleUse,
      'has_last_resort': final bool hasLastResort,
    }) {
      return KeyPackageStatus(
        singleUse: singleUse,
        hasLastResort: hasLastResort,
      );
    }
    throw const Unknown();
  }

  @override
  Future<void> publishKeyPackages(
    String deviceId,
    NewKeyPackages packages,
  ) async {
    final lastResort = packages.lastResort;
    try {
      await _call('publish_key_packages', {
        'p_device_id': deviceId,
        'p_packages': [for (final one in packages.singleUse) bytea(one)],
        'p_last_resort': lastResort == null ? null : bytea(lastResort),
      });
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
  }

  Future<Object?> _call(String function, Map<String, Object?> params) {
    return callServer(_connect, function, params, timeLimit: timeLimit);
  }
}
