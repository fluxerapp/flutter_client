import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/reaction_chip_colors.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/message_reactions_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions/reaction_count_text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions/reaction_tooltip_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/menus/expression_context_menu.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_app/shared/utils/emoji/image_cache.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';

const _kReactionEmojiSize = 19.0;
const _kAddReactionIconSize = 19.0;
const _kDesktopReactionEmojiSize = 20.0;
const _kDesktopAddReactionIconSize = 20.0;
const Duration _kReactionTooltipDelay = Duration(milliseconds: 500);

typedef ReactionToggleCallback =
    void Function(String emoji, {String? emojiId, bool animated});

void dispatchSelectedEmojiReaction(
  FluxerSelectedEmoji emoji,
  ReactionToggleCallback onReaction,
) {
  FluxerHaptics.selection();
  if (emoji.isCustom) {
    onReaction(emoji.name, emojiId: emoji.emojiId, animated: emoji.animated);
    return;
  }
  onReaction(emoji.surrogates);
}

Future<void> openReactionPickerSheet(
  BuildContext context, {
  required ValueChanged<FluxerSelectedEmoji> onEmojiSelected,
  String? channelId,
}) {
  return FluxerEmojiPickerSheet.show(
    context,
    channelId: channelId,
    visibleTabs: const [ExpressionPickerTab.emojis],
    usageHistory: EmojiUsageHistory.reaction,
    onEmojiSelected: onEmojiSelected,
  );
}

class MessageReactionsBar extends StatelessWidget {
  const MessageReactionsBar({
    required this.reactions,
    required this.channelId,
    required this.onReactionTap,
    this.onReactionLongPress,
    this.showAddReaction = false,
    this.isMobile = false,
    this.message,
    super.key,
  });

  final Message? message;
  final List<Reaction> reactions;
  final String channelId;
  final ReactionToggleCallback onReactionTap;
  final ValueChanged<Reaction>? onReactionLongPress;
  final bool showAddReaction;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final bool desktop = usesDesktopPointerUi(context);
    return ChatSurfaceTheme(
      builder: (BuildContext context) => Wrap(
        spacing: 4,
        runSpacing: desktop ? 0 : 4,
        children: [
          for (final reaction in reactions)
            _ReactionChip(
              reaction: reaction,
              desktop: desktop,
              message: message,
              onTap: () {
                FluxerHaptics.selection();
                onReactionTap(
                  reaction.emoji,
                  emojiId: reaction.emojiId,
                  animated: reaction.animated,
                );
              },
              onLongPress: onReactionLongPress == null
                  ? null
                  : () {
                      FluxerHaptics.medium();
                      onReactionLongPress!(reaction);
                    },
            ),
          if (showAddReaction)
            _InlineAddReactionButton(
              channelId: channelId,
              onReaction: onReactionTap,
              isMobile: isMobile,
              desktop: desktop,
            ),
        ],
      ),
    );
  }
}

class _ReactionChip extends StatefulWidget {
  const _ReactionChip({
    required this.reaction,
    required this.desktop,
    required this.onTap,
    this.onLongPress,
    this.message,
  });

  final Message? message;
  final Reaction reaction;
  final bool desktop;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  State<_ReactionChip> createState() => _ReactionChipState();
}

class _ReactionChipState extends State<_ReactionChip> {
  bool _menuOpen = false;

  Future<void> _openCustomMenu(Offset position) async {
    final Reaction reaction = widget.reaction;
    setState(() => _menuOpen = true);
    try {
      await showEmojiContextMenu(
        context,
        position: position,
        emoji: EmojiInfoData(
          id: reaction.emojiId,
          name: reaction.emoji,
          animated: reaction.animated,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _menuOpen = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Reaction reaction = widget.reaction;
    final bool desktop = widget.desktop;
    final VoidCallback onTap = widget.onTap;
    final VoidCallback? onLongPress = widget.onLongPress;
    final double emojiSize = desktop
        ? _kDesktopReactionEmojiSize
        : _kReactionEmojiSize;
    final hasReacted = reaction.hasReacted;
    final String emojiName = reaction.emoji;
    final Message? message = widget.message;
    final bool desktopInteractive = desktop && message != null;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool hasCustomMenu = desktopInteractive && reaction.isCustom;
    void openCustomMenu(Offset position) =>
        unawaited(_openCustomMenu(position));
    final Widget chip = Semantics(
      container: true,
      button: true,
      toggled: hasReacted,
      label: l10n.chatA11yReactionChip(
        reaction.isCustom ? l10n.uiA11yEmojiNamed(emojiName) : emojiName,
        reaction.count,
      ),
      onTap: onTap,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        if (message != null)
          CustomSemanticsAction(label: l10n.chatA11yShowWhoReacted): () =>
              unawaited(
                showMessageReactionsSheet(
                  context,
                  message: message,
                  initialReaction: reaction,
                ),
              ),
        if (hasCustomMenu)
          CustomSemanticsAction(label: l10n.a11yMoreOptions): () {
            final RenderObject? box = context.findRenderObject();
            if (box is RenderBox && box.hasSize) {
              openCustomMenu(box.localToGlobal(box.size.center(Offset.zero)));
            }
          },
      },
      excludeSemantics: true,
      child: FluxerGestureDetector(
        onTap: onTap,
        onLongPress: desktopInteractive ? null : onLongPress,
        onSecondaryTapUp: hasCustomMenu
            ? (TapUpDetails details) => openCustomMenu(details.globalPosition)
            : null,
        child: ExcludeSemantics(
          child: _ReactionChipSurface(
            hasReacted: hasReacted,
            menuOpen: _menuOpen,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (reaction.isCustom)
                  CachedEmojiImage(
                    emojiId: reaction.emojiId!,
                    animated: reaction.animated,
                    requestSize: kCustomEmojiFetchSize,
                    size: emojiSize,
                    pauseWhenOffscreen: false,
                  )
                else
                  UnicodeEmojiWidget(emoji: reaction.emoji, size: emojiSize),
                const SizedBox(width: 6),
                ReactionCountText(
                  count: reaction.count,
                  style: context.textStyles.smallText.copyWith(
                    color: _chipCountColor(context, hasReacted: hasReacted),
                    fontWeight: desktop ? FontWeight.w600 : FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!desktopInteractive) {
      return chip;
    }
    return FluxerTooltip(
      richMessage: ReactionTooltipContent(message: message, reaction: reaction),
      showDelay: _kReactionTooltipDelay,
      maxWidth: FluxerTooltipMaxWidth.none,
      onTooltipTap: () => unawaited(
        showMessageReactionsSheet(
          context,
          message: message,
          initialReaction: reaction,
        ),
      ),
      child: chip,
    );
  }
}

class _ReactionChipSurface extends StatefulWidget {
  const _ReactionChipSurface({
    required this.hasReacted,
    required this.child,
    this.menuOpen = false,
  });

  final bool hasReacted;
  final bool menuOpen;
  final Widget child;

  @override
  State<_ReactionChipSurface> createState() => _ReactionChipSurfaceState();
}

class _ReactionChipSurfaceState extends State<_ReactionChipSurface>
    with WindowHoverGate<_ReactionChipSurface> {
  bool _hovered = false;

  void _setHovered(bool value) {
    syncHoverGate(hovered: value);
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasReacted = widget.hasReacted;
    final bool hovered = (_hovered && hoverAllowed) || widget.menuOpen;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: AnimatedContainer(
        duration: context.motion.fast,
        curve: Curves.ease,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: hovered
              ? (hasReacted
                    ? selectedReactionChipColors(context).hover
                    : _chipHoverBackground(context))
              : _chipBackground(context, hasReacted: hasReacted),
          border: Border.all(
            color: hovered && !hasReacted
                ? _chipHoverBorderColor(context)
                : _chipBorderColor(context, hasReacted: hasReacted),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: widget.child,
      ),
    );
  }
}

Color _chipBackground(BuildContext context, {required bool hasReacted}) {
  final colors = context.colors;
  if (hasReacted) {
    return selectedReactionChipColors(context).background;
  }
  final isLight = Theme.of(context).brightness == Brightness.light;
  if (isLight) {
    return Color.lerp(
      colors.backgroundSecondary,
      colors.brandPrimaryLight,
      0.06,
    )!;
  }
  if (colors.backgroundSecondary == colors.backgroundPrimary) {
    return colors.backgroundSecondaryAlt;
  }
  return colors.backgroundPrimary;
}

Color _chipHoverBackground(BuildContext context) {
  final colors = context.colors;
  if (Theme.of(context).brightness == Brightness.light) {
    return fluxerCssColorMix(
      colors.brandPrimaryLight,
      colors.backgroundSecondary,
      0.08,
    );
  }
  return colors.backgroundModifierHover;
}

Color _chipHoverBorderColor(BuildContext context) {
  final colors = context.colors;
  if (Theme.of(context).brightness == Brightness.light) {
    return fluxerCssColorMix(
      colors.brandPrimary,
      colors.backgroundSecondary,
      0.12,
    );
  }
  return colors.backgroundModifierAccent;
}

Color _chipBorderColor(BuildContext context, {required bool hasReacted}) {
  final colors = context.colors;
  if (hasReacted) {
    return selectedReactionChipColors(context).border;
  }
  if (Theme.of(context).brightness == Brightness.light) {
    return Color.lerp(
      colors.backgroundSecondary,
      colors.brandPrimaryLight,
      0.10,
    )!;
  }
  return Colors.transparent;
}

Color _chipCountColor(BuildContext context, {required bool hasReacted}) {
  if (!hasReacted) {
    return context.colors.textTertiary;
  }
  return selectedReactionChipColors(context).foreground;
}

class _InlineAddReactionButton extends StatefulWidget {
  const _InlineAddReactionButton({
    required this.channelId,
    required this.onReaction,
    required this.isMobile,
    required this.desktop,
  });

  final String channelId;
  final ReactionToggleCallback onReaction;
  final bool isMobile;
  final bool desktop;

  @override
  State<_InlineAddReactionButton> createState() =>
      _InlineAddReactionButtonState();
}

class _InlineAddReactionButtonState extends State<_InlineAddReactionButton> {
  final _pickerKey = GlobalKey<FluxerEmojiPickerPopoutState>();
  var _isPickerOpen = false;
  var _isHovered = false;

  void _handleEmojiSelected(FluxerSelectedEmoji emoji) =>
      dispatchSelectedEmojiReaction(emoji, widget.onReaction);

  @override
  Widget build(BuildContext context) {
    if (widget.isMobile) {
      return _buildButton(
        context,
        onTap: () => unawaited(
          openReactionPickerSheet(
            context,
            channelId: widget.channelId,
            onEmojiSelected: _handleEmojiSelected,
          ),
        ),
      );
    }
    return FluxerEmojiPickerPopout(
      key: _pickerKey,
      visibleTabs: const [ExpressionPickerTab.emojis],
      channelId: widget.channelId,
      usageHistory: EmojiUsageHistory.reaction,
      placement: FluxerEmojiPickerPlacement.rightStart,
      onOpenChanged: (bool open) => setState(() => _isPickerOpen = open),
      onEmojiSelected: _handleEmojiSelected,
      child: _buildButton(
        context,
        onTap: () => _pickerKey.currentState?.toggle(),
      ),
    );
  }

  Widget _buildButton(BuildContext context, {required VoidCallback? onTap}) {
    final colors = context.colors;
    final isActive = _isPickerOpen || _isHovered;
    return Semantics(
      label: FluxerLocalizations.of(context).chatMessageAddReaction,
      button: true,
      expanded: widget.isMobile ? null : _isPickerOpen,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: FluxerGestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: isActive
                  ? colors.backgroundModifierHover
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: PhosphorIcon(
              PhosphorIconsFill.smiley,
              size: widget.isMobile || !widget.desktop
                  ? _kAddReactionIconSize
                  : _kDesktopAddReactionIconSize,
              color: isActive ? colors.textPrimary : colors.textTertiary,
            ),
          ),
        ),
      ),
    );
  }
}
