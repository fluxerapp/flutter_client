import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileMutualRow extends StatefulWidget {
  const UserProfileMutualRow({
    required this.leading,
    required this.title,
    required this.onTap,
    required this.onContextMenu,
    this.subtitle,
    super.key,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Future<void> Function(Offset position) onContextMenu;

  static const double _kIconFrame = 40;
  static const double _kGap = 12;

  @override
  State<UserProfileMutualRow> createState() => _UserProfileMutualRowState();
}

class _UserProfileMutualRowState extends State<UserProfileMutualRow> {
  bool _menuOpen = false;

  Future<void> _openMenu(Offset position) async {
    setState(() => _menuOpen = true);
    try {
      await widget.onContextMenu(position);
    } finally {
      if (mounted) {
        setState(() => _menuOpen = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String? subtitle = widget.subtitle;
    return FluxerTappable(
      onTap: widget.onTap,
      onSecondaryTapUp: (TapUpDetails details) =>
          _openMenu(details.globalPosition),
      onLongPress: () => _openMenu(contextMenuPositionAtCenter(context)),
      focusRingRadius: context.layout.radiusSm,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool active =
            _menuOpen ||
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: active ? colors.backgroundModifierHover : Colors.transparent,
            borderRadius: context.layout.radiusSm,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: <Widget>[
                SizedBox.square(
                  dimension: UserProfileMutualRow._kIconFrame,
                  child: Center(child: widget.leading),
                ),
                const SizedBox(width: UserProfileMutualRow._kGap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodySmall.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                      if (subtitle != null && subtitle.isNotEmpty)
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodySmall.copyWith(
                            fontSize: 12,
                            color: colors.textTertiary,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
