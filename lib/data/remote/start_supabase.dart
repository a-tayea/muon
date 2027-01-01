import 'package:supabase_flutter/supabase_flutter.dart';

/// Starts Supabase Auth. Lives only in `data/remote`. Debug logging stays off.
///
/// `initialize` returns the running instance when called again. Do not check
/// `Supabase.instance` first: in debug builds it throws until initialized.
///
/// Sessions are never taken from links. muon signs in with an emailed code or
/// a Google token, and any app on the phone can open it with a link that
/// carries someone else's tokens.
Future<GoTrueClient> startSupabase({
  required String url,
  required String publishableKey,
}) async {
  final supabase = await Supabase.initialize(
    url: url,
    publishableKey: publishableKey,
    debug: false,
    authOptions: const FlutterAuthClientOptions(detectSessionInUri: false),
  );
  return supabase.client.auth;
}
