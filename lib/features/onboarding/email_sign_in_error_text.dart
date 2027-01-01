import 'package:muon/design/strings.dart';
import 'package:muon/features/onboarding/state/email_sign_in_state.dart';

/// An email or code error in words.
String emailSignInErrorText(EmailSignInError error) {
  return switch (error) {
    EmailSignInError.invalidEmail => Strings.invalidEmail,
    EmailSignInError.emailNotUsable => Strings.emailNotUsable,
    EmailSignInError.offline => Strings.noConnection,
    EmailSignInError.tooManyTries => Strings.tooManyTries,
    EmailSignInError.codeNotSent => Strings.codeNotSent,
    EmailSignInError.incompleteCode => Strings.incompleteCode,
    EmailSignInError.wrongCode => Strings.wrongCode,
    EmailSignInError.signInFailed => Strings.signInFailed,
  };
}
