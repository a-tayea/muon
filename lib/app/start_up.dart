import 'package:muon/app/background.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/firebase_push.dart';

PortSyncHandoff? appHandoff;

Future<void> startUp() async {
  final handoff = PortSyncHandoff(
    nameServer: IsolateHandoffNameServer(),
    clock: ProductionHandoffClock(),
  );
  handoff.acceptDelay = () => handoverStall;
  await handoff.attachApp(runSync: receiveAndNotify);
  appHandoff = handoff;
  await startPush(
    backgroundHandler: firebaseMessagingBackground,
    onPush: receiveAndNotify,
  );
  await startNotifications();
  await requestNotificationPermission();
}
