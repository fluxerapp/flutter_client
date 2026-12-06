import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/menus/expression_context_menu.dart';
import 'package:fluxer_app/features/emoji/presentation/sheets/emoji_info_bottom_sheet.dart';
import 'package:fluxer_app/features/emoji/presentation/widgets/message_emoji/message_emoji_tooltip_content.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

const Duration _kTooltipDelay = Duration(milliseconds: 500);

Widget buildMessageEmojiInteraction(
  BuildContext context,
  FluxerMarkdownEmoji emoji,
  Widget child, {
  required bool inlinePreview,
}) {
  return MessageEmojiInteraction(
    emoji: EmojiInfoData(
      id: emoji.id,
      name: emoji.name,
      animated: emoji.animated,
    ),
    inlinePreview: inlinePreview,
    child: child,
  );
}

class MessageEmojiInteraction extends StatefulWidget {
  const MessageEmojiInteraction({
    required this.emoji,
    required this.child,
    this.inlinePreview = false,
    super.key,
  });

  final EmojiInfoData emoji;
  final Widget child;
  final bool inlinePreview;

  @override
  State<MessageEmojiInteraction> createState() =>
      _MessageEmojiInteractionState();
}

class _MessageEmojiInteractionState extends State<MessageEmojiInteraction> {
  bool _infoOpen = false;

  Future<void> _openInfo() async {
    if (_infoOpen) {
      return;
    }
    setState(() => _infoOpen = true);
    await showMessageEmojiInfo(context, emoji: widget.emoji);
    if (mounted) {
      setState(() => _infoOpen = false);
    }
  }

  void _handleTap() {
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    if (keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed) {
      return;
    }
    unawaited(_openInfo());
  }

  void _handleSecondaryTapUp(TapUpDetails details) {
    unawaited(
      showEmojiContextMenu(
        context,
        position: details.globalPosition,
        emoji: widget.emoji,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.inlinePreview) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onLongPress: () => unawaited(_openInfo()),
        child: widget.child,
      );
    }
    return FluxerTooltip(
      enabled: !_infoOpen,
      richMessage: MessageEmojiTooltipContent(emoji: widget.emoji),
      showDelay: _kTooltipDelay,
      maxWidth: FluxerTooltipMaxWidth.none,
      excludeFromSemantics: true,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        cursor: SystemMouseCursors.click,
        onTap: _handleTap,
        onLongPress: () => unawaited(_openInfo()),
        onSecondaryTapUp: widget.emoji.isCustom ? _handleSecondaryTapUp : null,
        child: widget.child,
      ),
    );
  }
}
