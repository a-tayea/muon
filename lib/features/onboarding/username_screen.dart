import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/form_field.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/onboarding/state/username_state.dart';

/// The name and username of a new account.
class UsernameScreen extends ConsumerStatefulWidget {
  const UsernameScreen({super.key});

  static const screenKey = Key('username-screen');
  static const nameFieldKey = Key('name-field');
  static const usernameFieldKey = Key('username-field');

  @override
  ConsumerState<UsernameScreen> createState() => _UsernameScreenState();
}

class _UsernameScreenState extends ConsumerState<UsernameScreen> {
  final _name = TextEditingController();
  final _username = TextEditingController();

  @override
  void initState() {
    super.initState();
    _restore();
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final state = ref.watch(usernameNotifierProvider);
    final nameError = state.nameError;
    final usernameError = state.usernameError;

    return MuonStepPage(
      key: UsernameScreen.screenKey,
      actions: [
        MuonMainButton(
          label: Strings.continueLabel,
          onPressed: state.busy ? null : _submit,
        ),
        MuonPlainButton(
          label: Strings.signOut,
          onPressed: state.busy ? null : _signOut,
        ),
      ],
      children: [
        // With no back icon, the question starts lower.
        const SizedBox(height: 40),
        Text(
          Strings.usernameTitle,
          style: MuonTextStyles.largeQuestion(colours),
        ),
        const SizedBox(height: 10),
        Text(Strings.usernameBody, style: MuonTextStyles.stepBody(colours)),
        const SizedBox(height: 22),
        MuonFormField(
          key: UsernameScreen.nameFieldKey,
          label: Strings.nameLabel,
          help: Strings.nameHelp,
          controller: _name,
          error: nameError == null ? null : _nameErrorText(nameError),
          autofocus: true,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          onChanged: (_) =>
              ref.read(usernameNotifierProvider.notifier).clearNameError(),
        ),
        const SizedBox(height: 18),
        MuonFormField(
          key: UsernameScreen.usernameFieldKey,
          label: Strings.usernameLabel,
          help: Strings.usernameHelp,
          prefix: Strings.usernamePrefix,
          controller: _username,
          error: usernameError == null
              ? null
              : _usernameErrorText(usernameError, state),
          autocorrect: false,
          inputFormatters: [_lowercase],
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newUsername],
          onChanged: (_) =>
              ref.read(usernameNotifierProvider.notifier).clearUsernameError(),
          onSubmitted: (_) => _submit(),
        ),
      ],
    );
  }

  /// Fills in the names of an attempt that got no answer.
  Future<void> _restore() async {
    final notifier = ref.read(usernameNotifierProvider.notifier);
    final names = await notifier.unfinished();
    if (names == null || !mounted) {
      return;
    }
    if (_name.text.isEmpty && _username.text.isEmpty) {
      _name.text = names.name;
      _username.text = names.username;
    }
  }

  Future<void> _submit() async {
    final created = await ref
        .read(usernameNotifierProvider.notifier)
        .submit(name: _name.text, username: _username.text);
    if (created && mounted) {
      context.go(RoutePaths.starterCircles);
    }
  }

  Future<void> _signOut() async {
    final signedOut =
        await ref.read(usernameNotifierProvider.notifier).signOut();
    if (signedOut && mounted) {
      context.go(RoutePaths.welcome);
    }
  }
}

final _capitals = RegExp('[A-Z]');

/// Turns capitals into lowercase while typing. Other characters stay, and are
/// refused on Continue.
final _lowercase = TextInputFormatter.withFunction((_, value) {
  return value.copyWith(
    text: value.text.replaceAllMapped(
      _capitals,
      (match) => match[0]!.toLowerCase(),
    ),
  );
});

String _nameErrorText(NameError error) {
  return switch (error) {
    NameError.missing => Strings.nameMissing,
    NameError.tooLong => Strings.nameTooLong,
  };
}

String _usernameErrorText(UsernameError error, UsernameState state) {
  return switch (error) {
    UsernameError.taken => Strings.usernameTaken(state.refused),
    UsernameError.invalid => Strings.usernameInvalid,
    UsernameError.offline => Strings.noConnection,
    UsernameError.tooManyTries => state.waitMinutes == 0
        ? Strings.tooManyTries
        : Strings.tooManyUsernameTries(state.waitMinutes),
    UsernameError.accountOnAnotherPhone => Strings.accountOnAnotherPhone,
    UsernameError.otherAccountOnThisPhone => Strings.otherAccountOnThisPhone,
    UsernameError.notCreated => Strings.accountNotCreated,
  };
}
