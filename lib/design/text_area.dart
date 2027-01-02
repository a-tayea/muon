import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// A field for a few lines, with its label above. It grows with what is typed.
class MuonTextArea extends StatelessWidget {
  const MuonTextArea({
    required this.label,
    required this.controller,
    this.inputFormatters,
    this.onChanged,
    super.key,
  });

  /// Pass it from [Strings].
  final String label;
  final TextEditingController controller;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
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
            minLines: 3,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            style: MuonTextStyles.message(colours),
            decoration: InputDecoration(
              isDense: true,
              constraints: const BoxConstraints(
                minHeight: MuonShapes.textAreaHeight,
              ),
              // 16 and 14 inside the 1 border of the pictures.
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 17,
                vertical: 15,
              ),
              border: _border(colours.line, 1),
              enabledBorder: _border(colours.line, 1),
              focusedBorder: _border(colours.accent, 2),
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color colour, double width) {
    return OutlineInputBorder(
      borderRadius: MuonShapes.field,
      borderSide: BorderSide(color: colour, width: width),
      gapPadding: 0,
    );
  }
}
