import 'fake_account.dart';
import 'fake_circles.dart';
import 'fake_device_time_zone.dart';

/// What lasts when muon is closed and opened again: the server, and what this
/// phone has saved.
class FakePhone {
  final server = FakeAccountRepository();
  final store = FakeMyAccountRepository();
  final circleServer = FakeCircleRepository();
  final circles = FakeMyCirclesRepository();
  final keys = FakeAccountKeyService();
  final timeZone = FakeDeviceTimeZone();
}
