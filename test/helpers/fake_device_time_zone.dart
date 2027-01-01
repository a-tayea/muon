import 'package:muon/domain/interfaces/device_time_zone.dart';

class FakeDeviceTimeZone implements DeviceTimeZone {
  String zone = 'Africa/Cairo';

  @override
  Future<String> name() async => zone;
}
