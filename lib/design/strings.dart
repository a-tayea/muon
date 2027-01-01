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

  static const welcomeTitle = 'Welcome';
  static const welcomeBody = 'Sign in to continue.';
  static const continueWithGoogle = 'Continue with Google';
  static const signInFailed = 'Could not sign in. Try again.';
  static const continueWithEmail = 'Continue with email';
  static const back = 'Back';
  static const emailTitle = 'What is your email?';
  static const emailBody =
      "We'll send you a six-digit code. If you're new, this also creates your "
      'account.';
  static const emailLabel = 'Email';
  static const sendCode = 'Send code';
  static const codeTitle = 'Enter the code we sent you';
  static const codeFieldLabel = 'Six-digit code';
  static const sendNewCode = 'Send a new code';
  static const continueLabel = 'Continue';
  static const useAnotherEmail = 'Use another email';
  static const invalidEmail = 'Enter a valid email address.';
  static const emailNotUsable = 'That email address cannot be used.';
  static const noConnection = "No connection. Try again when you're online.";
  static const tooManyTries = 'Too many tries. Wait a moment and try again.';
  static const codeNotSent = 'Could not send the code. Try again.';
  static const incompleteCode = 'Enter all six digits.';
  static const wrongCode =
      'That code is wrong or has expired. Check it, or ask for a new one.';
  static const onboardingNextTitle = 'Choose a username';
  static const onboardingNextBody = 'This step comes next.';
  static const signOut = 'Sign out';

  static const startUpFailedTitle = "muon can't open your chats";
  static const startUpFailedBody =
      'Nothing was deleted. Try again, or restart your phone.';
  static const tryAgain = 'Try again';

  static String codeSentTo(String email) => 'Six digits, sent to $email';

  static String newCodeIn(String time) =>
      'You can ask for a new code in $time';

  static String catchUpNextAt(String time) => 'Catch-up, next at $time';

  static String dontDisturbUntil(String time) => "Don't Disturb until $time";
}
