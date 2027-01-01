import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The server's account functions. Never logs what it sends or receives.
class SupabaseAccountRepository implements AccountRepository {
  SupabaseAccountRepository(
    this._connect, {
    this.timeLimit = const Duration(seconds: 30),
  });

  /// How long one request may take. Without a limit, one that never returns
  /// would hold up every later attempt to create the account.
  final Duration timeLimit;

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
        'p_identity_key': _bytea(identityPublicKey),
        'p_device_id': deviceId,
        'p_app_version': appVersion,
        'p_phone': phone,
      });
      return CreateAccountResult.created;
    } on PostgrestException catch (error) {
      return switch (_refusal(error)) {
        'username_taken' => CreateAccountResult.usernameTaken,
        'invalid_username' => CreateAccountResult.usernameInvalid,
        'account_exists' => CreateAccountResult.accountExists,
        _ => throw _failure(error),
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
      if (_refusal(error) == 'account_not_active') {
        throw const Unknown();
      }
      throw _failure(error);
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
        'p_packages': [for (final one in packages.singleUse) _bytea(one)],
        'p_last_resort': lastResort == null ? null : _bytea(lastResort),
      });
    } on PostgrestException catch (error) {
      throw _failure(error);
    }
  }

  /// Runs one server function. Refusals stay [PostgrestException]; everything
  /// else becomes a failure without the original text.
  Future<Object?> _call(String function, Map<String, Object?> params) async {
    try {
      return await _run(function, params).timeout(timeLimit);
    } on PostgrestException {
      rethrow;
    } on IOException {
      throw const Offline();
    } on TimeoutException {
      throw const Offline();
    } on AuthRetryableFetchException {
      throw const Offline();
    } catch (_) {
      throw const Unknown();
    }
  }

  Future<Object?> _run(String function, Map<String, Object?> params) async {
    final client = await _connect();
    return await client.rpc<Object?>(function, params: params);
  }

  String? _refusal(PostgrestException error) {
    return error.code == 'P0001' ? error.message : null;
  }

  Failure _failure(PostgrestException error) {
    switch (_refusal(error)) {
      case 'not_signed_in':
      case 'device_not_active':
      case 'account_not_active':
        return const NotAllowed();
      case 'rate_limited':
        final retryAt = DateTime.tryParse('${error.details}');
        return retryAt == null ? const Unknown() : RateLimited(retryAt.toUtc());
      default:
        return const Unknown();
    }
  }
}

/// How the Data API reads binary data.
String _bytea(List<int> bytes) {
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '\\x$hex';
}
