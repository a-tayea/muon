/// Hosted settings from `--dart-define-from-file=settings.json`.
///
/// Values stay empty in the example file. Never log these fields.
class AppSettings {
  const AppSettings({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.googleWebClientId,
    required this.googleAndroidClientId,
  });

  factory AppSettings.fromEnvironment() {
    return const AppSettings(
      supabaseUrl: String.fromEnvironment('supabaseUrl'),
      supabaseAnonKey: String.fromEnvironment('supabaseAnonKey'),
      googleWebClientId: String.fromEnvironment('googleWebClientId'),
      googleAndroidClientId: String.fromEnvironment('googleAndroidClientId'),
    );
  }

  final String supabaseUrl;
  final String supabaseAnonKey;
  final String googleWebClientId;
  final String googleAndroidClientId;

  bool get hasSupabase =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  bool get hasGoogle => googleWebClientId.isNotEmpty;

  bool get isConfigured => hasSupabase && hasGoogle;

  @override
  String toString() => 'AppSettings';
}
