package com.ahmed.muon

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.TimeZone

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // The phone's time zone name, for ChannelDeviceTimeZone.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.ahmed.muon/time_zone")
            .setMethodCallHandler { call, result ->
                if (call.method == "name") {
                    result.success(TimeZone.getDefault().id)
                } else {
                    result.notImplemented()
                }
            }
    }
}
