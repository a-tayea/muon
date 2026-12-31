import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/app_settings.dart';

void main() {
  test('empty environment settings are not configured', () {
    final settings = AppSettings.fromEnvironment();
    expect(settings.supabaseUrl, isEmpty);
    expect(settings.supabaseAnonKey, isEmpty);
    expect(settings.googleWebClientId, isEmpty);
    expect(settings.googleAndroidClientId, isEmpty);
    expect(settings.isConfigured, isFalse);
    expect(settings.toString(), 'AppSettings');
  });
}
