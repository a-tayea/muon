import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// A row of a card with a checkbox at the end. The whole row is the touch area.
class MuonCheckRow extends StatelessWidget {
  const MuonCheckRow({
    required this.title,
    required this.checked,
    required this.onTap,
    this.detail,
    this.divided = false,
    super.key,
  });

  /// Pass the title and the detail from [Strings].
  final String title;
  final String? detail;
  final bool checked;
  final bool divided;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return _ChoiceRow(
      title: title,
      detail: detail,
      divided: divided,
      onTap: onTap,
      checked: checked,
      oneOfMany: false,
      mark: DecoratedBox(
        decoration: BoxDecoration(
          color: checked ? colours.accent : null,
          borderRadius: BorderRadius.circular(MuonShapes.checkCorner),
          border: Border.all(
            color: checked ? colours.accent : colours.textDim,
            width: MuonShapes.markBorder,
          ),
        ),
        child: checked
            ? Center(child: MuonTickIcon(colour: colours.onAccent))
            : null,
      ),
    );
  }
}

/// A row of a card of which one is chosen, with a radio at the end.
class MuonRadioRow extends StatelessWidget {
  const MuonRadioRow({
    required this.title,
    required this.chosen,
    required this.onTap,
    this.detail,
    this.divided = false,
    super.key,
  });

  /// Pass the title and the detail from [Strings].
  final String title;
  final String? detail;
  final bool chosen;
  final bool divided;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return _ChoiceRow(
      title: title,
      detail: detail,
      divided: divided,
      onTap: onTap,
      checked: chosen,
      oneOfMany: true,
      mark: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: chosen ? colours.accent : colours.textDim,
            width: chosen
                ? MuonShapes.radioChosenBorder
                : MuonShapes.markBorder,
          ),
        ),
      ),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.title,
    required this.divided,
    required this.onTap,
    required this.checked,
    required this.oneOfMany,
    required this.mark,
    this.detail,
  });

  final String title;
  final String? detail;
  final bool divided;
  final VoidCallback? onTap;
  final bool checked;
  final bool oneOfMany;
  final Widget mark;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final second = detail;
    // A Container, so the divider takes its own 1, as in the pictures.
    return Container(
      decoration: BoxDecoration(
        border: divided
            ? Border(top: BorderSide(color: colours.line))
            : null,
      ),
      child: MergeSemantics(
        child: Semantics(
          checked: checked,
          inMutuallyExclusiveGroup: oneOfMany,
          enabled: onTap != null,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: MuonShapes.minTouch,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: MuonTextStyles.choiceTitle(colours),
                            ),
                            if (second != null) ...[
                              const SizedBox(height: 3),
                              Text(
                                second,
                                style: MuonTextStyles.choiceDetail(colours),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox.square(
                        dimension: MuonShapes.choiceMarkSize,
                        child: mark,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
