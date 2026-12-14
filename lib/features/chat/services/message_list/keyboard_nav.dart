import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions_bar.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/utils/messages/pinned_system_message_navigation.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_selected_emoji.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListKeyboardNav {
  MessageListKeyboardNav(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  late final void Function() focusNextMessage;

  late final void Function() focusPreviousMessage;

  void handleChatKeybindEffect(ChatKeybindEffect effect) {
    if (!mounted) {
      return;
    }
    switch (effect) {
      case ChatKeybindEffect.scrollPageUp:
        _scrollByPage(up: true);
      case ChatKeybindEffect.scrollPageDown:
        _scrollByPage(up: false);
      case ChatKeybindEffect.togglePins:
        requestOpenChannelPins(ref);
      case ChatKeybindEffect.addReaction:
        _openReactionPickerForFocusedMessage();
      case ChatKeybindEffect.triggerUpload:
      case ChatKeybindEffect.sendVoiceMessage:
        break;
    }
  }

  void _openReactionPickerForFocusedMessage() {
    final Message? message = lookupFocusedMessage(
      ref.read(focusedMessageProvider),
      ref.read(chatViewModelProvider).messages,
    );
    if (message == null || !context.mounted) {
      return;
    }
    unawaited(
      openReactionPickerSheet(
        context,
        channelId: message.channelId,
        onEmojiSelected: (FluxerSelectedEmoji emoji) {
          dispatchSelectedEmojiReaction(
            emoji,
            (String emoji, {String? emojiId, bool animated = false}) => ref
                .read(chatViewModelProvider.notifier)
                .toggleReaction(
                  message.id,
                  emoji,
                  emojiId: emojiId,
                  animated: animated,
                ),
          );
        },
      ),
    );
  }

  void _scrollByPage({required bool up}) {
    if (!_ctx.scrollController.hasClients) {
      return;
    }
    final double delta =
        _ctx.scrollController.listPosition!.viewportDimension * 0.85;
    final double target = (_ctx.scrollController.offset + (up ? -delta : delta))
        .clamp(
          _ctx.scrollController.listPosition!.minScrollExtent,
          _ctx.scrollController.listPosition!.maxScrollExtent,
        );
    _ctx.scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  void focusAdjacentMessage({required bool previous}) {
    final List<Message> messages = ref
        .read(chatViewModelProvider)
        .messages
        .where((Message message) => !message.isSystemMessage)
        .toList();
    if (messages.isEmpty) {
      return;
    }
    final String? currentId = ref.read(focusedMessageProvider).messageId;
    var index = messages.indexWhere(
      (Message message) => message.id == currentId,
    );
    if (index < 0) {
      index = previous ? messages.length - 1 : 0;
    } else {
      final int nextIndex = previous ? index - 1 : index + 1;
      if (nextIndex < 0 || nextIndex >= messages.length) {
        return;
      }
      index = nextIndex;
    }
    final Message target = messages[index];
    if (target.id == currentId) {
      return;
    }
    ref.read(keyboardModeProvider.notifier).enter();
    ref
        .read(focusedMessageProvider.notifier)
        .focus(messageId: target.id, channelId: target.channelId);
    _ensureMessageVisibleForKeyboardNav(target.id);
  }

  void _ensureMessageVisibleForKeyboardNav(String messageId) {
    if (!_ctx.anchorResolved || !_ctx.scrollController.hasClients) {
      _ctx.chatViewModel.scrollToMessage(messageId);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final BuildContext? itemContext = _ctx.anchoring.findStreamTileContext(
        messageId,
      );
      if (itemContext == null || !itemContext.mounted) {
        _ctx.chatViewModel.scrollToMessage(messageId);
        return;
      }
      final RenderObject? renderObject = itemContext.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) {
        return;
      }
      final ScrollPosition position = _ctx.scrollController.listPosition!;
      final RenderAbstractViewport viewport = RenderAbstractViewport.of(
        renderObject,
      );
      final double itemTop = viewport.getOffsetToReveal(renderObject, 0).offset;
      final double itemBottom = viewport
          .getOffsetToReveal(renderObject, 1)
          .offset;
      final double viewTop = position.pixels;
      final double viewBottom = viewTop + position.viewportDimension;
      const double margin = 72;

      double? targetOffset;
      if (itemTop < viewTop + margin) {
        targetOffset = itemTop - margin;
      } else if (itemBottom > viewBottom - margin) {
        targetOffset = itemBottom - position.viewportDimension + margin;
      }
      if (targetOffset == null) {
        return;
      }
      unawaited(
        position.animateTo(
          targetOffset.clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          ),
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOutCubic,
        ),
      );
    });
  }
}
