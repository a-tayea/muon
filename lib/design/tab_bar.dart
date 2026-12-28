import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';

const tabBarKey = Key('tab-bar');

/// The four-tab bar from the mockups. Height grows with the text scale.
class MuonTabBar extends StatelessWidget {
  const MuonTabBar({
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _labels = [
    Strings.home,
    Strings.circles,
    Strings.assistant,
    Strings.settings,
  ];

  static const _icons = [
    MuonTabIconKind.home,
    MuonTabIconKind.circles,
    MuonTabIconKind.assistant,
    MuonTabIconKind.settings,
  ];

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Material(
      key: tabBarKey,
      color: colours.surface,
      child: SafeArea(
        top: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colours.line)),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: MuonShapes.tabBarHeight,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < _labels.length; i++)
                    Expanded(
                      child: _TabDestination(
                        label: _labels[i],
                        icon: _icons[i],
                        selected: selectedIndex == i,
                        onTap: () => onSelected(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabDestination extends StatelessWidget {
  const _TabDestination({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final MuonTabIconKind icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final labelColour = selected ? colours.text : colours.textDim;
    final iconColour = selected ? colours.accent : colours.textDim;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: ExcludeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: MuonShapes.minTouch,
              minWidth: MuonShapes.minTouch,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: MuonShapes.tabPillWidth,
                  height: MuonShapes.tabPillHeight,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: selected ? colours.soft : null,
                      borderRadius: BorderRadius.circular(
                        MuonShapes.tabPillRadius,
                      ),
                    ),
                    child: Center(
                      child: MuonTabIcon(
                        kind: icon,
                        colour: iconColour,
                        size: MuonShapes.tabIconSize,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: MuonTextStyles.tabLabel(colours).copyWith(
                    color: labelColour,
                    fontWeight: selected
                        ? MuonTextStyles.medium
                        : MuonTextStyles.regular,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
