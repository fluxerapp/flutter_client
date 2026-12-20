import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/result_icon.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_semantics.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherDesktopResultRow extends ConsumerWidget {
  const QuickSwitcherDesktopResultRow({
    required this.index,
    required this.result,
    required this.unreadState,
    required this.onPointerEnter,
    required this.onPointerMove,
    required this.onTap,
    required this.onOpenInNewTab,
    required this.position,
    required this.resultCount,
    this.onContextMenu,
    super.key,
  });

  static const double _kMinHeight = 36;
  static const double _kIconSize = 24;
  static const double _kGlyphSize = 20;
  static const double _kMetaMaxWidth = 160;

  final int index;
  final int position;
  final int resultCount;
  final ValueChanged<Offset>? onContextMenu;
  final QuickSwitcherResult result;
  final QuickSwitcherResultUnreadState unreadState;
  final VoidCallback onPointerEnter;
  final VoidCallback onPointerMove;
  final VoidCallback onTap;
  final VoidCallback onOpenInNewTab;

  bool get _isHighlight =>
      (unreadState.hasUnread || unreadState.mentionCount > 0) &&
      (result is QuickSwitcherTextChannelResult ||
          result is QuickSwitcherVoiceChannelResult ||
          result is QuickSwitcherGroupDmResult);

  bool get _subtitleIsMeta =>
      result is QuickSwitcherTextChannelResult ||
      result is QuickSwitcherVoiceChannelResult;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isActive = ref.watch(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) => s.selectedIndex == index,
      ),
    );
    final colors = context.colors;
    final textStyles = context.textStyles;
    final bool highlight = _isHighlight;
    final String? subtitle = quickSwitcherResultSubtitle(result);
    final TextStyle titleStyle = textStyles.label.copyWith(
      fontSize: 13,
      fontWeight: highlight ? FontWeight.w700 : FontWeight.w600,
      height: 16 / 13,
      color: highlight || isActive ? colors.textPrimary : colors.textSecondary,
    );
    final TextStyle subtitleStyle = textStyles.timestamp.copyWith(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: result is QuickSwitcherUserResult
          ? FontWeight.w300
          : FontWeight.w400,
      color: highlight ? colors.textPrimary : colors.textPrimaryMuted,
    );
    final TextStyle metaStyle = textStyles.timestamp.copyWith(
      fontSize: 12,
      height: 16 / 12,
      color: colors.textPrimaryMuted,
    );
    return MouseRegion(
      onEnter: (_) => onPointerEnter(),
      onHover: (_) => onPointerMove(),
      child: NewTabClickArea.custom(
        onOpen: onOpenInNewTab,
        child: FluxerTappable(
          onTap: onTap,
          onSecondaryTapUp: onContextMenu == null
              ? null
              : (TapUpDetails details) =>
                    onContextMenu!(details.globalPosition),
          selected: isActive,
          semanticLabel: quickSwitcherResultSemanticLabel(
            FluxerLocalizations.of(context),
            result,
            unreadState: unreadState,
            position: position,
            resultCount: resultCount,
          ),
          excludeChildSemantics: true,
          builder: (BuildContext context, Set<WidgetState> states) {
            return Container(
              constraints: const BoxConstraints(minHeight: _kMinHeight),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: isActive
                    ? colors.backgroundModifierAccent
                    : Colors.transparent,
                borderRadius: context.layout.radiusSm,
              ),
              child: Row(
                children: <Widget>[
                  SizedBox.square(
                    dimension: _kIconSize,
                    child: Center(
                      child: QuickSwitcherResultIcon(
                        result: result,
                        color: highlight
                            ? colors.textPrimary
                            : colors.textPrimaryMuted,
                        avatarSize: _kIconSize,
                        glyphSize: _kGlyphSize,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            result.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: titleStyle,
                          ),
                        ),
                        if (unreadState.mentionCount > 0) ...<Widget>[
                          const SizedBox(width: 6),
                          FluxerBadge.count(count: unreadState.mentionCount),
                        ],
                        if (subtitle != null && !_subtitleIsMeta) ...<Widget>[
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: subtitleStyle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (subtitle != null && _subtitleIsMeta) ...<Widget>[
                    const SizedBox(width: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _kMetaMaxWidth,
                      ),
                      child: Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: metaStyle,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
