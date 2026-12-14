import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/result_icon.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_semantics.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherSheetResultRow extends StatelessWidget {
  const QuickSwitcherSheetResultRow({
    required this.result,
    required this.onTap,
    this.unreadState = const QuickSwitcherResultUnreadState(),
    this.position = 0,
    this.resultCount = 0,
    this.onContextMenu,
    super.key,
  });

  static const double _kLeadingSlotSize = 32;
  static const double _kAvatarSize = 24;
  static const double _kGlyphSize = 28;

  final QuickSwitcherResult result;
  final VoidCallback onTap;
  final QuickSwitcherResultUnreadState unreadState;
  final int position;
  final int resultCount;
  final ValueChanged<Offset>? onContextMenu;

  void _openContextMenu(BuildContext context) {
    final ValueChanged<Offset>? handler = onContextMenu;
    final RenderObject? box = context.findRenderObject();
    if (handler == null || box is! RenderBox || !box.hasSize) {
      return;
    }
    handler(box.localToGlobal(box.size.center(Offset.zero)));
  }

  @override
  Widget build(BuildContext context) {
    if (result is QuickSwitcherHeaderResult) {
      return const SizedBox.shrink();
    }
    final bool isHighlighted = unreadState.shouldHighlight;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String semanticLabel = quickSwitcherResultSemanticLabel(
      l10n,
      result,
      unreadState: unreadState,
      position: position,
      resultCount: resultCount,
    );
    final bool hasContextMenu = onContextMenu != null;
    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: onTap,
      onLongPress: hasContextMenu ? () => _openContextMenu(context) : null,
      onLongPressHint: hasContextMenu ? l10n.a11yMoreOptions : null,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: hasContextMenu ? () => _openContextMenu(context) : null,
          onSecondaryTapUp: hasContextMenu
              ? (TapUpDetails details) => onContextMenu!(details.globalPosition)
              : null,
          borderRadius: context.layout.radiusMd,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: <Widget>[
                _buildLeading(context, isHighlighted: isHighlighted),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildText(context, isHighlighted: isHighlighted),
                ),
                if (unreadState.mentionCount > 0)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: FluxerBadge.count(count: unreadState.mentionCount),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeading(BuildContext context, {required bool isHighlighted}) {
    return SizedBox.square(
      dimension: _kLeadingSlotSize,
      child: Center(
        child: QuickSwitcherResultIcon(
          result: result,
          color: isHighlighted
              ? context.colors.textSecondary
              : context.colors.textPrimaryMuted,
          avatarSize: _kAvatarSize,
          glyphSize: _kGlyphSize,
        ),
      ),
    );
  }

  Widget _buildText(BuildContext context, {required bool isHighlighted}) {
    final colors = context.colors;
    final String? subtitle = result.subtitle;
    final Color titleColor = isHighlighted
        ? colors.textSecondary
        : colors.textPrimary;
    final Color subtitleColor = isHighlighted
        ? colors.textSecondary.withValues(alpha: 0.8)
        : colors.textPrimaryMuted.withValues(alpha: 0.8);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          result.title,
          style: context.textStyles.username.copyWith(
            color: titleColor,
            fontSize: 15,
            height: 18 / 15,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (subtitle != null && subtitle.isNotEmpty) ...<Widget>[
          const SizedBox(height: 1),
          Text(
            subtitle,
            style: context.textStyles.bodySmall.copyWith(
              color: subtitleColor,
              fontSize: 13,
              height: 16 / 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }
}
