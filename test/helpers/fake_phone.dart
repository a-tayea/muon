import 'fake_account.dart';
import 'fake_device_time_zone.dart';

/// What lasts when muon is closed and opened again: the server, and what this
/// phone has saved.
class FakePhone {
  final server = FakeAccountRepository();
  final store = FakeMyAccountRepository();
  final keys = FakeAccountKeyService();
  final timeZone = FakeDeviceTimeZone();
}
