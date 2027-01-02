import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/switch.dart';
import 'package:muon/design/text_styles.dart';

/// The small heading above a card.
class MuonSectionLabel extends StatelessWidget {
  const MuonSectionLabel(this.text, {this.top = 16, super.key});

  /// Pass it from [Strings].
  final String text;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(8, top, 8, 8),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: MuonTextStyles.fieldLabel(MuonColours.of(context)),
        ),
      ),
    );
  }
}

/// A row of a card with a switch at the end. The whole row switches it.
class MuonSwitchRow extends StatelessWidget {
  const MuonSwitchRow({
    required this.title,
    required this.value,
    required this.onChanged,
    this.divided = false,
    super.key,
  });

  /// Pass it from [Strings].
  final String title;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool divided;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final change = onChanged;
    return _SettingRow(
      divided: divided,
      onTap: change == null ? null : () => change(!value),
      // A screen reader uses the switch, which has the name.
      spokenTap: false,
      // The switch is 44 wide in a 48 touch area.
      padding: const EdgeInsetsDirectional.fromSTEB(16, 3, 14, 3),
      children: [
        Expanded(
          // The switch is spoken with this name.
          child: ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 11),
              child: Text(title, style: MuonTextStyles.setting(colours)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        MuonSwitch(value: value, label: title, onChanged: onChanged),
      ],
    );
  }
}

/// A row of a card that opens something, with what it holds at the end.
class MuonValueRow extends StatelessWidget {
  const MuonValueRow({
    required this.title,
    required this.value,
    required this.onTap,
    this.divided = false,
    super.key,
  });

  final String title;
  final String value;
  final VoidCallback? onTap;
  final bool divided;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        child: _SettingRow(
          divided: divided,
          onTap: onTap,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          children: [
            // The value goes under the label when they do not fit side by side.
            Expanded(
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 4,
                children: [
                  Text(title, style: MuonTextStyles.setting(colours)),
                  Text(value, style: MuonTextStyles.choiceDetail(colours)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.divided,
    required this.onTap,
    required this.padding,
    required this.children,
    this.spokenTap = true,
  });

  final bool spokenTap;
  final bool divided;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    // A Container, so the divider takes its own 1, as in the pictures.
    return Container(
      decoration: BoxDecoration(
        border: divided ? Border(top: BorderSide(color: colours.line)) : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          excludeFromSemantics: !spokenTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: MuonShapes.minTouch),
            child: Padding(
              padding: padding,
              child: Row(children: children),
            ),
          ),
        ),
      ),
    );
  }
}
