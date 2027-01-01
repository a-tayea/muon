import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/code_field.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/rules/email_sign_in.dart';
import 'package:muon/features/onboarding/email_sign_in_error_text.dart';
import 'package:muon/features/onboarding/state/email_sign_in_state.dart';

class EmailCodeScreen extends ConsumerStatefulWidget {
  const EmailCodeScreen({super.key});

  static const screenKey = Key('email-code-screen');
  static const fieldKey = Key('email-code-field');

  @override
  ConsumerState<EmailCodeScreen> createState() => _EmailCodeScreenState();
}

class _EmailCodeScreenState extends ConsumerState<EmailCodeScreen> {
  final _code = TextEditingController();
  late final Timer _tick;

  @override
  void initState() {
    super.initState();
    // Redraws the countdown.
    _tick = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _tick.cancel();
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final state = ref.watch(emailSignInNotifierProvider);
    final error = state.codeError;
    final secondsLeft = _secondsLeft(state.resendAt);

    return MuonStepPage(
      key: EmailCodeScreen.screenKey,
      onBack: () => context.go(RoutePaths.email),
      actions: [
        MuonMainButton(
          label: Strings.continueLabel,
          onPressed: state.busy ? null : _verify,
        ),
        MuonPlainButton(
          label: Strings.useAnotherEmail,
          onPressed: () {
            ref.read(emailSignInNotifierProvider.notifier).clearErrors();
            context.go(RoutePaths.email);
          },
        ),
      ],
      children: [
        Text(Strings.codeTitle, style: MuonTextStyles.largeQuestion(colours)),
        const SizedBox(height: 10),
        Text(
          Strings.codeSentTo(state.email),
          style: MuonTextStyles.stepBody(colours),
        ),
        const SizedBox(height: 24),
        MuonCodeField(
          key: EmailCodeScreen.fieldKey,
          controller: _code,
          length: emailCodeLength,
          label: Strings.codeFieldLabel,
          onChanged: (_) =>
              ref.read(emailSignInNotifierProvider.notifier).clearErrors(),
          onSubmitted: (_) => _verify(),
        ),
        if (error != null)
          MuonErrorLine(emailSignInErrorText(error))
        else
          SizedBox(height: secondsLeft > 0 ? 18 : 4),
        if (secondsLeft > 0)
          Padding(
            // Under an error it takes the link's place.
            padding: error == null
                ? EdgeInsets.zero
                : const EdgeInsetsDirectional.fromSTEB(4, 14, 4, 0),
            child: Text(
              Strings.newCodeIn(_clockText(secondsLeft)),
              style: MuonTextStyles.supporting(colours),
            ),
          )
        else
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MuonTextLink(
              label: Strings.sendNewCode,
              onPressed: state.busy ? null : _resend,
            ),
          ),
      ],
    );
  }

  /// Rounded up, so the button never appears before the wait is over.
  int _secondsLeft(DateTime? resendAt) {
    if (resendAt == null) {
      return 0;
    }
    final left = resendAt.difference(ref.read(clockProvider).now());
    return (left.inMilliseconds / Duration.millisecondsPerSecond).ceil();
  }

  Future<void> _verify() async {
    final signedIn = await ref
        .read(emailSignInNotifierProvider.notifier)
        .verify(_code.text);
    if (signedIn && mounted) {
      context.go(RoutePaths.onboardingNext);
    }
  }

  Future<void> _resend() async {
    final sent =
        await ref.read(emailSignInNotifierProvider.notifier).resend();
    // The old code stops working once a new one is sent.
    if (sent && mounted) {
      _code.clear();
    }
  }
}

/// Minutes and seconds, such as 0:42.
String _clockText(int seconds) {
  final rest = (seconds % 60).toString().padLeft(2, '0');
  return '${seconds ~/ 60}:$rest';
}
