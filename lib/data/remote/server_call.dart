import 'dart:async';
import 'dart:io';

import 'package:muon/domain/failures.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// What every call to a server function needs. Nothing here logs what is sent or
// received.

/// Runs one server function. Refusals stay [PostgrestException]; everything
/// else becomes a failure without the original text.
Future<Object?> callServer(
  Future<SupabaseClient> Function() connect,
  String function,
  Map<String, Object?> params, {
  required Duration timeLimit,
}) async {
  Future<Object?> run() async {
    final client = await connect();
    return await client.rpc<Object?>(function, params: params);
  }

  try {
    return await run().timeout(timeLimit);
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

/// The name of the refusal a server function raised, or null.
String? refusalOf(PostgrestException error) {
  return error.code == 'P0001' ? error.message : null;
}

/// The failure for a refusal the caller has no answer of its own for.
Failure failureOf(PostgrestException error) {
  switch (refusalOf(error)) {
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

/// How the Data API reads binary data.
String bytea(List<int> bytes) {
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '\\x$hex';
}
