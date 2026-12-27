import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';

PortSyncHandoff? appHandoff;

Future<void> startUp() async {
  final handoff = PortSyncHandoff(
    nameServer: IsolateHandoffNameServer(),
    clock: ProductionHandoffClock(),
  );
  await handoff.attachApp(runSync: () async {});
  appHandoff = handoff;
}
