import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/email_sign_in.dart';

enum EmailSignInError {
  invalidEmail,
  emailNotUsable,
  offline,
  tooManyTries,
  codeNotSent,
  incompleteCode,
  wrongCode,
  signInFailed,
}

class EmailSignInState {
  const EmailSignInState({
    this.email = '',
    this.resendAt,
    this.busy = false,
    this.emailError,
    this.codeError,
  });

  /// Where the last code was sent. Empty before the first one.
  final String email;

  /// When [email] may be sent another code.
  final DateTime? resendAt;
  final bool busy;

  /// Shown on the email screen.
  final EmailSignInError? emailError;

  /// Shown on the code screen.
  final EmailSignInError? codeError;

  EmailSignInState _with({
    bool busy = false,
    EmailSignInError? emailError,
    EmailSignInError? codeError,
  }) {
    return EmailSignInState(
      email: email,
      resendAt: resendAt,
      busy: busy,
      emailError: emailError,
      codeError: codeError,
    );
  }
}

/// The email and code steps. It lives as long as the app, so leaving a screen
/// does not forget how long an address has to wait.
class EmailSignInNotifier extends Notifier<EmailSignInState> {
  /// When each address may be sent another code, by lower-case address.
  final Map<String, DateTime> _resendAt = {};

  @override
  EmailSignInState build() => const EmailSignInState();

  void clearErrors() {
    if (state.emailError != null || state.codeError != null) {
      state = state._with(busy: state.busy);
    }
  }

  /// Sends a code to [typed], unless one went there within the wait. Returns
  /// true when the code screen should open.
  Future<bool> askForCode(String typed) async {
    if (state.busy) {
      return false;
    }
    final email = typed.trim();
    if (!isPlausibleEmail(email)) {
      state = state._with(emailError: EmailSignInError.invalidEmail);
      return false;
    }
    final until = _resendAt[email.toLowerCase()];
    if (until != null && ref.read(clockProvider).now().isBefore(until)) {
      state = EmailSignInState(email: email, resendAt: until);
      return true;
    }
    state = state._with(busy: true);
    try {
      await _send(email);
      return true;
    } catch (error) {
      state = state._with(emailError: _sendError(error));
      return false;
    }
  }

  /// Returns true when a new code was sent. Does nothing during the wait.
  Future<bool> resend() async {
    final until = state.resendAt;
    if (state.busy ||
        (until != null && ref.read(clockProvider).now().isBefore(until))) {
      return false;
    }
    final email = state.email;
    state = state._with(busy: true);
    try {
      await _send(email);
      return true;
    } on RateLimited catch (failure) {
      _resendAt[email.toLowerCase()] = failure.retryAt;
      state = EmailSignInState(
        email: email,
        resendAt: failure.retryAt,
        codeError: EmailSignInError.tooManyTries,
      );
      return false;
    } catch (error) {
      state = state._with(codeError: _sendError(error));
      return false;
    }
  }

  /// Returns true when [code] signed the user in.
  Future<bool> verify(String code) async {
    if (state.busy) {
      return false;
    }
    if (code.length != emailCodeLength) {
      state = state._with(codeError: EmailSignInError.incompleteCode);
      return false;
    }
    state = state._with(busy: true);
    try {
      await ref
          .read(signInGatewayProvider)
          .verifyEmailCode(email: state.email, code: code);
    } catch (error) {
      state = state._with(
        codeError: switch (error) {
          NotAllowed() => EmailSignInError.wrongCode,
          Offline() => EmailSignInError.offline,
          RateLimited() => EmailSignInError.tooManyTries,
          _ => EmailSignInError.signInFailed,
        },
      );
      return false;
    }
    _resendAt.clear();
    state = state._with();
    return true;
  }

  Future<void> _send(String email) async {
    await ref.read(signInGatewayProvider).sendEmailCode(email);
    final until = ref.read(clockProvider).now().add(emailCodeWait);
    _resendAt[email.toLowerCase()] = until;
    state = EmailSignInState(email: email, resendAt: until);
  }

  EmailSignInError _sendError(Object error) {
    return switch (error) {
      NotAllowed() => EmailSignInError.emailNotUsable,
      Offline() => EmailSignInError.offline,
      RateLimited() => EmailSignInError.tooManyTries,
      _ => EmailSignInError.codeNotSent,
    };
  }
}

final emailSignInNotifierProvider =
    NotifierProvider<EmailSignInNotifier, EmailSignInState>(
  EmailSignInNotifier.new,
);
