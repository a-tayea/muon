/// Path constants so screens can navigate without importing `app`.
abstract final class RoutePaths {
  static const welcome = '/welcome';

  /// Under Welcome, so back returns to it. An address never goes in a route.
  static const email = '$welcome/email';
  static const emailCode = '$email/code';
  static const username = '/username';
  static const starterCircles = '/starter-circles';

  /// Under the starter circles, so back returns to them.
  static const mainCircle = '$starterCircles/main';
  static const home = '/home';
  static const circles = '/circles';
  static const assistant = '/assistant';
  static const settings = '/settings';
}
