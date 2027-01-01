/// The phone's time zone. Implemented in `platform`.
abstract class DeviceTimeZone {
  /// The zone's name, such as "Africa/Cairo". Throws [Unknown] when the phone
  /// does not say.
  Future<String> name();
}
