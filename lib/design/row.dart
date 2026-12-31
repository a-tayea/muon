import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/text_styles.dart';

/// A list row that grows with the text. Message previews may be cut off.
class MuonRow extends StatelessWidget {
  const MuonRow({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.time,
    this.unread = false,
    this.preview = false,
    this.divided = false,
    this.onTap,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final String? time;
  final bool unread;

  /// When true, [subtitle] is a message preview and may end in an ellipsis.
  final bool preview;
  final bool divided;
  final VoidCallback? onTap;

  static const horizontal = 14.0;
  static const vertical = 12.0;
  static const gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final titleStyle = unread
        ? MuonTextStyles.unreadName(colours)
        : MuonTextStyles.itemTitle(colours);
    final subtitleStyle = unread
        ? MuonTextStyles.secondary(colours).copyWith(color: colours.text)
        : MuonTextStyles.secondary(colours);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: divided
            ? Border(top: BorderSide(color: colours.line))
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: MuonShapes.minTouch),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: horizontal,
                vertical: vertical,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: gap),
                  ],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(title, style: titleStyle),
                            ),
                            if (time != null) ...[
                              const SizedBox(width: 8),
                              Text(time!, style: MuonTextStyles.small(colours)),
                            ],
                          ],
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 3),
                          Text(
                            subtitle!,
                            style: subtitleStyle,
                            maxLines: preview ? 1 : null,
                            overflow: preview
                                ? TextOverflow.ellipsis
                                : TextOverflow.clip,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: gap),
                    trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
