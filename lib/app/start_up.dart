import 'package:muon/app/background.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/firebase_push.dart';

Future<void> startUp({required SyncHandoff handoff}) async {
  await handoff.attachApp(runSync: () async {});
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
