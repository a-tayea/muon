import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/form_field.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/onboarding/email_sign_in_error_text.dart';
import 'package:muon/features/onboarding/state/email_sign_in_state.dart';

class EmailScreen extends ConsumerStatefulWidget {
  const EmailScreen({super.key});

  static const screenKey = Key('email-screen');
  static const fieldKey = Key('email-field');

  @override
  ConsumerState<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends ConsumerState<EmailScreen> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final state = ref.watch(emailSignInNotifierProvider);
    final error = state.emailError;

    return MuonStepPage(
      key: EmailScreen.screenKey,
      onBack: () => context.go(RoutePaths.welcome),
      actions: [
        MuonMainButton(
          label: Strings.sendCode,
          onPressed: state.busy ? null : _send,
        ),
      ],
      children: [
        Text(Strings.emailTitle, style: MuonTextStyles.largeQuestion(colours)),
        const SizedBox(height: 10),
        Text(Strings.emailBody, style: MuonTextStyles.stepBody(colours)),
        const SizedBox(height: 24),
        MuonFormField(
          key: EmailScreen.fieldKey,
          label: Strings.emailLabel,
          controller: _email,
          error: error == null ? null : emailSignInErrorText(error),
          autofocus: true,
          autocorrect: false,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.email],
          onChanged: (_) =>
              ref.read(emailSignInNotifierProvider.notifier).clearErrors(),
          onSubmitted: (_) => _send(),
        ),
      ],
    );
  }

  Future<void> _send() async {
    final sent = await ref
        .read(emailSignInNotifierProvider.notifier)
        .askForCode(_email.text);
    if (sent && mounted) {
      context.go(RoutePaths.emailCode);
    }
  }
}
