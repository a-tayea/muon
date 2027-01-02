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
  static const notSupported = '/not-supported';
  static const home = '/home';
  static const circles = '/circles';

  /// IDs are UUIDs, so this is never one of them.
  static const newCircle = '$circles/new';

  /// One circle and what opens from it. Only its ID is in the address.
  static String circle(String id) => '$circles/$id';
  static String circleName(String id) => '${circle(id)}/name';
  static String circleProfile(String id) => '${circle(id)}/profile';
  static String circlePeople(String id) => '${circle(id)}/people';
  static String deleteCircle(String id) => '${circle(id)}/delete';
  static const assistant = '/assistant';
  static const settings = '/settings';
  static const profile = '$settings/profile';
  static const profileName = '$profile/name';
  static const profileUsername = '$profile/username';
  static const profilePhone = '$profile/phone';
  static const appearance = '$settings/appearance';
}
