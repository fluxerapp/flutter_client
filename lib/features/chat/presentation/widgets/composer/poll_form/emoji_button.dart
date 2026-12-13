import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/answer_emoji.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_emoji_picker_popout.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_emoji_picker_sheet.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_selected_emoji.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollEmojiButton extends StatefulWidget {
  const PollEmojiButton({
    required this.channelId,
    required this.emoji,
    required this.onChanged,
    this.label,
    super.key,
  });

  final String channelId;
  final PollEmoji? emoji;
  final ValueChanged<PollEmoji?> onChanged;
  final String? label;

  @override
  State<PollEmojiButton> createState() => _PollEmojiButtonState();
}

class _PollEmojiButtonState extends State<PollEmojiButton> {
  static const List<ExpressionPickerTab> _kTabs = <ExpressionPickerTab>[
    ExpressionPickerTab.emojis,
  ];
  static const double _kDesktopSize = 32;
  static const double _kTouchSize = 44;
  static const double _kIconSize = 22;

  final GlobalKey<FluxerEmojiPickerPopoutState> _popoutKey =
      GlobalKey<FluxerEmojiPickerPopoutState>();
  bool _hovered = false;

  void _select(FluxerSelectedEmoji emoji) => widget.onChanged(
    emoji.isCustom
        ? PollEmoji(
            id: emoji.emojiId,
            name: emoji.name,
            animated: emoji.animated,
          )
        : PollEmoji(name: emoji.surrogates),
  );

  void _openPicker({required bool desktop}) {
    if (desktop) {
      _popoutKey.currentState?.toggle();
      return;
    }
    FocusScope.of(context).unfocus();
    unawaited(
      FluxerEmojiPickerSheet.show(
        context,
        visibleTabs: _kTabs,
        channelId: widget.channelId,
        onEmojiSelected: _select,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    final double size = desktop ? _kDesktopSize : _kTouchSize;
    final PollEmoji? emoji = widget.emoji;
    final Widget button = FluxerTappable(
      onTap: () => _openPicker(desktop: desktop),
      semanticLabel:
          widget.label ??
          (emoji == null
              ? l10n.pollCreateAddEmoji
              : l10n.pollCreateChangeEmoji),
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusMd,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        return Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hovered ? context.colors.backgroundModifierHover : null,
            borderRadius: context.layout.radiusMd,
          ),
          child: emoji == null
              ? PhosphorIcon(
                  PhosphorIconsFill.smiley,
                  size: _kIconSize,
                  color: hovered
                      ? context.colors.textPrimary
                      : context.colors.textTertiary,
                )
              : PollAnswerEmoji(emoji: emoji),
        );
      },
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          if (desktop)
            FluxerEmojiPickerPopout(
              key: _popoutKey,
              visibleTabs: _kTabs,
              channelId: widget.channelId,
              placement: FluxerEmojiPickerPlacement.leftStart,
              onEmojiSelected: _select,
              child: button,
            )
          else
            button,
          if (emoji != null)
            PositionedDirectional(
              top: desktop ? -4 : 0,
              end: desktop ? -4 : 0,
              child: _PollClearEmojiButton(
                visible: _hovered || !desktop,
                touch: !desktop,
                onTap: () => widget.onChanged(null),
              ),
            ),
        ],
      ),
    );
  }
}

class _PollClearEmojiButton extends StatelessWidget {
  const _PollClearEmojiButton({
    required this.visible,
    required this.touch,
    required this.onTap,
  });

  static const double _kSize = 16;
  static const double _kTouchPadding = 4;
  static const double _kIconSize = 10;

  final bool visible;
  final bool touch;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FluxerTappable(
    onTap: onTap,
    semanticLabel: FluxerLocalizations.of(context).pollCreateRemoveEmoji,
    excludeChildSemantics: true,
    focusRingRadius: context.layout.radiusFull,
    builder: (BuildContext context, Set<WidgetState> states) => AnimatedOpacity(
      opacity: visible || states.contains(WidgetState.focused) ? 1 : 0,
      duration: context.motion.fast,
      child: Padding(
        padding: touch
            ? const EdgeInsetsDirectional.only(
                start: _kTouchPadding * 2,
                end: _kTouchPadding,
                top: _kTouchPadding,
                bottom: _kTouchPadding * 2,
              )
            : EdgeInsets.zero,
        child: Container(
          width: _kSize,
          height: _kSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.backgroundTertiary,
            shape: BoxShape.circle,
          ),
          child: PhosphorIcon(
            PhosphorIconsBold.x,
            size: _kIconSize,
            color: states.contains(WidgetState.hovered)
                ? context.colors.textPrimary
                : context.colors.textSecondary,
          ),
        ),
      ),
    ),
  );
}
