import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';

/// The bar of a screen without tabs: back, the title next to it, and an optional
/// icon at the end. It grows with the text.
class MuonTopBar extends StatelessWidget {
  const MuonTopBar({
    required this.onBack,
    this.title,
    this.child,
    this.trailing,
    super.key,
  });

  final VoidCallback onBack;

  /// A nested screen title, from [Strings].
  final String? title;

  /// Shown instead of [title].
  final Widget? child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final text = title;
    return SafeArea(
      bottom: false,
      child: Padding(
        // Places the 26 back icon and the 24 end icon where the pictures have
        // them, inside 48 touch areas.
        padding: const EdgeInsetsDirectional.fromSTEB(1, 0, 4, 0),
        child: Row(
          children: [
            IconButton(
              tooltip: Strings.back,
              onPressed: onBack,
              icon: MuonBackIcon(colour: colours.textDim),
            ),
            const SizedBox(width: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child:
                    child ??
                    (text == null
                        ? const SizedBox.shrink()
                        : Semantics(
                            header: true,
                            child: Text(
                              text,
                              style: MuonTextStyles.nestedTitle(colours),
                            ),
                          )),
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
