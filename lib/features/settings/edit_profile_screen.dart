import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/form_field.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/rules/username_change.dart';
import 'package:muon/features/settings/state/edit_profile_state.dart';
import 'package:muon/features/settings/state/settings_state.dart';

export 'package:muon/features/settings/state/edit_profile_state.dart'
    show ProfileField;

/// Changes the name, the username or the phone number.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({required this.field, super.key});

  final ProfileField field;

  static const fieldKey = Key('profile-field');

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fill();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final field = widget.field;
    final state = ref.watch(editProfileNotifierProvider);
    final changedAt = ref.watch(myAccountProvider).value?.usernameChangedAt;
    final next = nextUsernameChange(changedAt, ref.watch(clockProvider).now());
    final isName = field == ProfileField.name;
    final isUsername = field == ProfileField.username;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: () => context.go(RoutePaths.profile),
            title: switch (field) {
              ProfileField.name => Strings.name,
              ProfileField.username => Strings.usernameLabel,
              ProfileField.phone => Strings.phoneNumber,
            },
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                MuonSpacing.cardEdge,
                8,
                MuonSpacing.cardEdge,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                MuonFormField(
                  key: EditProfileScreen.fieldKey,
                  label: switch (field) {
                    ProfileField.name => Strings.nameLabel,
                    ProfileField.username => Strings.usernameLabel,
                    ProfileField.phone => Strings.phoneNumber,
                  },
                  help: switch (field) {
                    ProfileField.name => Strings.nameHelp,
                    ProfileField.username => next == null
                        ? Strings.usernameHelp
                        : Strings.usernameTooSoon(firstDayFrom(next.toLocal())),
                    ProfileField.phone => Strings.phoneHelp,
                  },
                  prefix: isUsername ? Strings.usernamePrefix : null,
                  controller: _text,
                  error: _errorText(state),
                  autofocus: true,
                  autocorrect: false,
                  keyboardType: switch (field) {
                    ProfileField.name => TextInputType.name,
                    ProfileField.username => null,
                    ProfileField.phone => TextInputType.phone,
                  },
                  textCapitalization: isName
                      ? TextCapitalization.words
                      : TextCapitalization.none,
                  inputFormatters: isUsername ? [lowercaseFormatter] : null,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) => ref
                      .read(editProfileNotifierProvider.notifier)
                      .clearError(),
                  onSubmitted: (_) => _save(),
                ),
                const SizedBox(height: 24),
                MuonMainButton(
                  label: Strings.save,
                  onPressed: state.busy ? null : _save,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fill() async {
    final account = await ref.read(myAccountRepositoryProvider).read();
    if (account == null || !mounted || _text.text.isNotEmpty) {
      return;
    }
    _text.text = switch (widget.field) {
      ProfileField.name => account.displayName,
      ProfileField.username => account.username,
      ProfileField.phone => account.phone ?? '',
    };
  }

  Future<void> _save() async {
    final saved = await ref
        .read(editProfileNotifierProvider.notifier)
        .save(widget.field, _text.text);
    if (saved && mounted) {
      context.go(RoutePaths.profile);
    }
  }
}

String? _errorText(EditProfileState state) {
  return switch (state.error) {
    null => null,
    ProfileError.nameMissing => Strings.nameMissing,
    ProfileError.nameTooLong => Strings.nameTooLong,
    ProfileError.phoneTooLong => Strings.phoneTooLong,
    ProfileError.usernameInvalid => Strings.usernameInvalid,
    ProfileError.usernameTaken => Strings.usernameTaken(state.refused),
    ProfileError.usernameTooSoon => Strings.usernameTooSoon(
      firstDayFrom(state.nextAt!.toLocal()),
    ),
    ProfileError.offline => Strings.noConnection,
    ProfileError.tooManyTries => state.waitMinutes == 0
        ? Strings.tooManyTries
        : Strings.tooManyUsernameTries(state.waitMinutes),
    ProfileError.notSaved => Strings.notSaved,
  };
}
