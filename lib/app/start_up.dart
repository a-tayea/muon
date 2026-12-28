import 'package:muon/app/background.dart';
import 'package:muon/design/strings.dart';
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
  await handoff.attachApp(runSync: () async {});
  appHandoff = handoff;
  await startPush(
    backgroundHandler: firebaseMessagingBackground,
  );
  await startNotifications(
    newMessageText: Strings.newMessage,
    messagesChannelName: Strings.messagesChannelName,
    quietMessagesChannelName: Strings.quietMessagesChannelName,
  );
  await requestNotificationPermission();
}
