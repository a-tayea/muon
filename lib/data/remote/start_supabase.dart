import 'package:supabase_flutter/supabase_flutter.dart';

/// Starts Supabase Auth. Lives only in `data/remote`. Debug logging stays off.
Future<GoTrueClient> startSupabase({
  required String url,
  required String publishableKey,
}) async {
  if (!Supabase.instance.isInitialized) {
    await Supabase.initialize(
      url: url,
      publishableKey: publishableKey,
      debug: false,
    );
  }
  return Supabase.instance.client.auth;
}
