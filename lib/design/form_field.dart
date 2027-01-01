import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// A text field with its label above and any error below. It grows with the
/// text scale.
class MuonFormField extends StatelessWidget {
  const MuonFormField({
    required this.label,
    required this.controller,
    this.error,
    this.autofocus = false,
    this.autocorrect = true,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    super.key,
  });

  /// Pass the label and the error from [Strings].
  final String label;
  final TextEditingController controller;
  final String? error;
  final bool autofocus;

  /// Off for addresses and names: no corrections and no suggestions.
  final bool autocorrect;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final message = error;
    // The error border stays while the field has focus.
    final idle = message == null
        ? _border(colours.line, 1)
        : _border(colours.text, 2);
    final typing =
        message == null ? _border(colours.accent, 2) : _border(colours.text, 2);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Spoken as the field's name instead.
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(label, style: MuonTextStyles.fieldLabel(colours)),
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            autofocus: autofocus,
            autocorrect: autocorrect,
            enableSuggestions: autocorrect,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            autofillHints: autofillHints,
            style: MuonTextStyles.fieldText(colours),
            decoration: InputDecoration(
              isDense: true,
              constraints: const BoxConstraints(
                minHeight: MuonShapes.fieldHeight,
              ),
              // 16 inside the 1 border of the pictures.
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 17,
                vertical: 18,
              ),
              border: idle,
              enabledBorder: idle,
              focusedBorder: typing,
            ),
            onChanged: onChanged,
            onSubmitted: onSubmitted,
          ),
        ),
        if (message != null) MuonErrorLine(message),
      ],
    );
  }

  OutlineInputBorder _border(Color colour, double width) {
    return OutlineInputBorder(
      borderRadius: MuonShapes.field,
      borderSide: BorderSide(color: colour, width: width),
      // Flutter would add this to the padding beside the text.
      gapPadding: 0,
    );
  }
}
