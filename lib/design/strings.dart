/// User-facing text. Features import this file; they cannot import `app`.
abstract final class Strings {
  static const appName = 'muon';
  static const home = 'Home';
  static const circles = 'Circles';
  static const assistant = 'Assistant';
  static const settings = 'Settings';
  static const newMessage = 'New message';
  static const messagesChannelName = 'Messages';
  static const quietMessagesChannelName = 'Quiet messages';

  static const available = 'Available';
  static const quiet = 'Quiet';
  static const catchUp = 'Catch-up';
  static const dontDisturb = "Don't Disturb";
  static const newMessages = 'new messages';

  static String catchUpNextAt(String time) => 'Catch-up, next at $time';

  static String dontDisturbUntil(String time) => "Don't Disturb until $time";
}
