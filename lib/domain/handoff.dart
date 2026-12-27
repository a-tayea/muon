const syncHandoffPortName = 'muon.sync_handoff';

const handoffAcceptedTimeout = Duration(seconds: 2);

const handoffDoneTimeout = Duration(seconds: 20);

const handoffSyncMessage = 'sync';

const handoffAcceptedMessage = 'accepted';

const handoffDoneMessage = 'done';

enum PortAttempt { accepted, noPort, noAnswer }
