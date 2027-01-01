import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// A box per digit. One invisible text field over them takes the typing, so
/// the keyboard, pasting, autofill and screen readers work as usual.
class MuonCodeField extends StatelessWidget {
  const MuonCodeField({
    required this.controller,
    required this.length,
    required this.label,
    this.onChanged,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final int length;

  /// Spoken name of the field. Pass it from [Strings].
  final String label;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final unseen = colours.surface.withValues(alpha: 0);
    return Stack(
      children: [
        ExcludeSemantics(
          child: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) {
              final digits = value.text;
              return Row(
                children: [
                  for (var i = 0; i < length; i++) ...[
                    if (i > 0) const SizedBox(width: MuonShapes.codeBoxGap),
                    Expanded(
                      child: _CodeBox(
                        digit: i < digits.length ? digits[i] : '',
                        current: i == digits.length,
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
        Positioned.fill(
          child: Semantics(
            label: label,
            child: TextSelectionTheme(
              data: TextSelectionThemeData(
                selectionColor: unseen,
                selectionHandleColor: unseen,
              ),
              child: TextField(
                controller: controller,
                autofocus: true,
                expands: true,
                maxLines: null,
                showCursor: false,
                autocorrect: false,
                enableSuggestions: false,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(length),
                  _cursorAtEnd,
                ],
                style: TextStyle(color: unseen),
                decoration: const InputDecoration(
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                onTap: () => controller.selection = TextSelection.collapsed(
                  offset: controller.text.length,
                ),
                onChanged: onChanged,
                onSubmitted: onSubmitted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The boxes show no cursor, so typing always adds at the end.
final _cursorAtEnd = TextInputFormatter.withFunction((_, value) {
  return value.copyWith(
    selection: TextSelection.collapsed(offset: value.text.length),
  );
});

class _CodeBox extends StatelessWidget {
  const _CodeBox({required this.digit, required this.current});

  final String digit;

  /// The next box to be filled.
  final bool current;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: MuonShapes.codeBoxHeight),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colours.surface,
        borderRadius: MuonShapes.codeBox,
        border: Border.all(
          color: current ? colours.accent : colours.line,
          width: current ? 2 : 1,
        ),
      ),
      child: Text(digit, style: MuonTextStyles.codeDigit(colours)),
    );
  }
}
