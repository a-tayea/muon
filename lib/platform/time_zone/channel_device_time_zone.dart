import 'package:flutter/services.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/device_time_zone.dart';

/// Asks Android for its time zone name. The other side is in `MainActivity`.
class ChannelDeviceTimeZone implements DeviceTimeZone {
  const ChannelDeviceTimeZone();

  static const channelName = 'com.ahmed.muon/time_zone';
  static const _channel = MethodChannel(channelName);

  @override
  Future<String> name() async {
    try {
      final zone = await _channel.invokeMethod<String>('name');
      if (zone != null) {
        return zone;
      }
    } catch (_) {
      // Reported below.
    }
    throw const Unknown();
  }
}
