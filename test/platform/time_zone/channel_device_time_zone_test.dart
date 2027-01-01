import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/platform/time_zone/channel_device_time_zone.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(ChannelDeviceTimeZone.channelName);

  void answer(Future<Object?> Function(MethodCall call)? handler) {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, handler);
  }

  tearDown(() => answer(null));

  test('the zone name comes from the phone', () async {
    final calls = <String>[];
    answer((call) async {
      calls.add(call.method);
      return 'Africa/Cairo';
    });

    expect(await const ChannelDeviceTimeZone().name(), 'Africa/Cairo');
    expect(calls, ['name']);
  });

  test('no answer and errors are failures', () async {
    for (final handler in <Future<Object?> Function(MethodCall)?>[
      null,
      (_) async => null,
      (_) async => throw PlatformException(code: 'x', message: 'secret'),
    ]) {
      answer(handler);
      await expectLater(
        const ChannelDeviceTimeZone().name(),
        throwsA(const Unknown()),
      );
    }
  });

  test('the Android side listens on the same channel and method', () {
    final kotlin = File(
      'android/app/src/main/kotlin/com/ahmed/muon/MainActivity.kt',
    ).readAsStringSync();

    expect(kotlin, contains('"${ChannelDeviceTimeZone.channelName}"'));
    expect(kotlin, contains('call.method == "name"'));
    expect(kotlin, contains('TimeZone.getDefault().id'));
  });
}
