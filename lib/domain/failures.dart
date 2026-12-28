/// Domain failures. `data` and `platform` turn package errors into these.
sealed class Failure implements Exception {
  const Failure();
}

/// Being offline is normal. Messages wait in the outbox.
final class Offline extends Failure {
  const Offline();

  @override
  bool operator ==(Object other) => other is Offline;

  @override
  int get hashCode => (Offline).hashCode;

  @override
  String toString() => 'Offline';
}

final class NotAllowed extends Failure {
  const NotAllowed();

  @override
  bool operator ==(Object other) => other is NotAllowed;

  @override
  int get hashCode => (NotAllowed).hashCode;

  @override
  String toString() => 'NotAllowed';
}

final class RateLimited extends Failure {
  const RateLimited(this.retryAt);

  final DateTime retryAt;

  @override
  bool operator ==(Object other) {
    return other is RateLimited && other.retryAt == retryAt;
  }

  @override
  int get hashCode => retryAt.hashCode;

  @override
  String toString() => 'RateLimited';
}

/// Handled automatically. The user never sees this.
final class StaleKeys extends Failure {
  const StaleKeys();

  @override
  bool operator ==(Object other) => other is StaleKeys;

  @override
  int get hashCode => (StaleKeys).hashCode;

  @override
  String toString() => 'StaleKeys';
}

/// Handled automatically. The user never sees this.
final class MembershipPending extends Failure {
  const MembershipPending();

  @override
  bool operator ==(Object other) => other is MembershipPending;

  @override
  int get hashCode => (MembershipPending).hashCode;

  @override
  String toString() => 'MembershipPending';
}

final class ChatPaused extends Failure {
  const ChatPaused();

  @override
  bool operator ==(Object other) => other is ChatPaused;

  @override
  int get hashCode => (ChatPaused).hashCode;

  @override
  String toString() => 'ChatPaused';
}

/// A refused send. The user sees "Could not be sent" and nothing about why.
final class CouldNotSend extends Failure {
  const CouldNotSend();

  @override
  bool operator ==(Object other) => other is CouldNotSend;

  @override
  int get hashCode => (CouldNotSend).hashCode;

  @override
  String toString() => 'CouldNotSend';
}

final class StorageFull extends Failure {
  const StorageFull();

  @override
  bool operator ==(Object other) => other is StorageFull;

  @override
  int get hashCode => (StorageFull).hashCode;

  @override
  String toString() => 'StorageFull';
}

final class Unknown extends Failure {
  const Unknown();

  @override
  bool operator ==(Object other) => other is Unknown;

  @override
  int get hashCode => (Unknown).hashCode;

  @override
  String toString() => 'Unknown';
}

class KeyDatabaseRefused implements Exception {
  const KeyDatabaseRefused();

  @override
  String toString() => 'KeyDatabaseRefused';
}

class KeyServiceClosed implements Exception {
  const KeyServiceClosed();

  @override
  String toString() => 'KeyServiceClosed';
}
