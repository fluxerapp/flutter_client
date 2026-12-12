import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/autocomplete_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_command_composer.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/chat/utils/composer/enter_send.dart';
import 'package:fluxer_app/features/chat/utils/composer/keyboard_actions.dart';
import 'package:fluxer_app/features/chat/utils/composer/markdown_wrap.dart';
import 'package:fluxer_app/features/chat/utils/composer/sendable_content.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/input/providers/physical_keyboard_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class ComposerKeyHandling {
  ComposerKeyHandling(this._ctx);

  final ComposerContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  ChannelTextarea get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  bool insertUserMentionAtCursor(String userId) {
    if (!mounted ||
        _ctx.slashSession.isActive ||
        _ctx.voiceRecording.isActive ||
        !_ctx.focusNode.canRequestFocus) {
      return false;
    }
    final String text = _ctx.controller.text;
    final TextSelection selection = _ctx.controller.selection;
    final int a = selection.isValid
        ? _ctx.insert.clampOffset(selection.start, text.length)
        : text.length;
    final int b = selection.isValid
        ? _ctx.insert.clampOffset(selection.end, text.length)
        : text.length;
    int start = math.min(a, b);
    int end = math.max(a, b);
    if (start > 0 &&
        !_ctx.insert.isWhitespace(text.substring(start - 1, start))) {
      _ctx.controller.value = TextEditingValue(
        text: text.replaceRange(start, end, ' '),
        selection: TextSelection.collapsed(offset: start + 1),
      );
      start += 1;
      end = start;
    }
    _ctx.controller.insertUserMentionPlaceholder(
      matchStart: start,
      matchEnd: end,
      userId: userId,
    );
    _ctx.focusNode.requestFocus();
    return true;
  }

  bool typeIntoComposer(String typed) {
    if (!mounted ||
        _ctx.slashSession.isActive ||
        _ctx.voiceRecording.isActive ||
        _ctx.focusNode.hasFocus ||
        !_ctx.focusNode.canRequestFocus ||
        !TickerMode.valuesOf(context).enabled ||
        ModalRoute.isCurrentOf(context) == false) {
      return false;
    }
    final TextEditingValue value = _ctx.controller.value;
    final int length = value.text.length;
    final TextSelection selection = value.selection;
    final int start = selection.isValid
        ? _ctx.insert.clampOffset(selection.start, length)
        : length;
    final int end = selection.isValid
        ? _ctx.insert.clampOffset(selection.end, length)
        : length;
    final TextEditingValue typedValue = TextEditingValue(
      text: value.text.replaceRange(start, end, typed),
      selection: TextSelection.collapsed(offset: start + typed.length),
    );
    _ctx.focusNode.requestFocus();
    scheduleMicrotask(() {
      if (mounted) {
        _ctx.controller.value = typedValue;
      }
    });
    return true;
  }

  bool composerEntryFocused() {
    if (_ctx.slashSession.isActive) {
      return _ctx.slashSession.focus == ComposerSlashFocus.slot;
    }
    return _ctx.focusNode.hasFocus;
  }

  bool get enterSends => composerEnterSends(
    isNativeMobileOs: isFluxerNativeMobileOs,
    physicalKeyboardConnected:
        ref.read(physicalKeyboardConnectedProvider).value ?? false,
  );

  KeyEventResult handleComposerFieldKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    final KeyEventResult navResult = handleComposerAutocompleteKey(
      _ctx.composerFieldKey.currentState,
      event,
    );
    if (navResult == KeyEventResult.handled) {
      return navResult;
    }
    if (key == LogicalKeyboardKey.escape) {
      if (event is KeyDownEvent &&
          !_isImeComposing() &&
          _dismissTopmostComposerAffordance()) {
        return KeyEventResult.handled;
      }
      final bool escapeExitsKeyboardMode = ref.read(
        appearancePreferencesProvider.select((s) => s.escapeExitsKeyboardMode),
      );
      if (escapeExitsKeyboardMode) {
        node.unfocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (_applyMarkdownShortcut(event)) {
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.tab && _applyCodeIndent()) {
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp &&
        event is KeyDownEvent &&
        !composerModifierPressed() &&
        _ctx.controller.text.isEmpty &&
        handleArrowUpOnEmptyComposer()) {
      return KeyEventResult.handled;
    }
    if (!isComposerSubmitKey(key)) {
      return KeyEventResult.ignored;
    }
    final bool commandEnter =
        keyboard.isControlPressed || keyboard.isMetaPressed;
    if (!enterSends && !commandEnter) {
      return KeyEventResult.ignored;
    }
    if (!commandEnter &&
        !keyboard.isShiftPressed &&
        composerSelectionInCodeBlock(_ctx.controller.value)) {
      return KeyEventResult.ignored;
    }
    if (event is KeyRepeatEvent) {
      return KeyEventResult.handled;
    }
    if (keyboard.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    final channelId = ref.read(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final ChannelMessagePermissions perms =
        readChannelMessagePermissionsForComposer(ref, channelId);
    if (!perms.isComposerEnabled) {
      return KeyEventResult.ignored;
    }
    if (!composerHasSendableContent(
      ref,
      channelId,
      _ctx.send.sendableWireText(),
    )) {
      return commandEnter ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    if (_ctx.send.isOverCharacterLimit(ref)) {
      return commandEnter ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    unawaited(_ctx.send.onSendPressed());
    return KeyEventResult.handled;
  }

  KeyEventResult handleSlashSlotKeyEvent(KeyEvent event) {
    final KeyEventResult navResult = handleComposerAutocompleteKey(
      _ctx.composerFieldKey.currentState,
      event,
    );
    if (navResult == KeyEventResult.handled) {
      return navResult;
    }
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape &&
        _dismissTopmostComposerAffordance()) {
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  bool _isImeComposing() => composerValueIsComposing(_ctx.controller.value);

  bool _slashSlotHasFocus() {
    final BuildContext? focusContext =
        FocusManager.instance.primaryFocus?.context;
    return _ctx.slashSession.isActive &&
        focusContext != null &&
        focusContext.findAncestorWidgetOfExactType<SlashCommandComposer>() !=
            null;
  }

  bool composerClaimsKeyEvent(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.tab &&
        !composerCommandModifierPressed()) {
      if (_slashSlotHasFocus()) {
        return true;
      }
      if (!_ctx.focusNode.hasFocus) {
        return false;
      }
      if (!HardwareKeyboard.instance.isShiftPressed &&
          (_ctx.composerFieldKey.currentState?.hasOpenMenu ?? false)) {
        return true;
      }
      return _codeIndentedValue() != null;
    }
    return _ctx.focusNode.hasFocus && _markdownWrapper(event) != null;
  }

  String? _markdownWrapper(KeyEvent event) =>
      composerMarkdownWrapperFor(_ctx.controller.value, event);

  bool _applyMarkdownShortcut(KeyEvent event) {
    final String? wrapper = _markdownWrapper(event);
    if (wrapper == null) {
      return false;
    }
    _ctx.controller.value = toggleMarkdownWrap(_ctx.controller.value, wrapper);
    return true;
  }

  TextEditingValue? _codeIndentedValue() {
    if (composerCommandModifierPressed() || _isImeComposing()) {
      return null;
    }
    return applyComposerCodeIndent(
      _ctx.controller.value,
      unindent: HardwareKeyboard.instance.isShiftPressed,
    );
  }

  bool _applyCodeIndent() {
    final TextEditingValue? next = _codeIndentedValue();
    if (next == null) {
      return false;
    }
    _ctx.controller.value = next;
    return true;
  }

  bool handleArrowUpOnEmptyComposer() {
    if (ref.read(keyboardModeProvider)) {
      _ctx.focusNode.unfocus();
      ref.read(focusedMessageProvider.notifier).clear();
      ref.read(messageKeyboardNavigationProvider).focusPrevious();
      return true;
    }
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    final Message? message = lastEditableComposerMessage(
      chatState.messages,
      ref.read(currentUserIdProvider),
    );
    if (message == null) {
      return false;
    }
    ref.read(chatViewModelProvider.notifier).startEdit(message);
    return true;
  }

  void refocusComposerAfterSlashClear() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _ctx.focusNode.canRequestFocus) {
        _ctx.focusNode.requestFocus();
      }
    });
  }

  bool _dismissTopmostComposerAffordance() {
    final ChatViewModel chatNotifier = ref.read(chatViewModelProvider.notifier);
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    if (chatState.editingMessage != null) {
      chatNotifier.cancelEdit();
      return true;
    }
    final cloudUploads = cloudUploadControllerProvider(
      readAccountUserId(ref),
      chatState.channelId,
    );
    if (ref.read(cloudUploads).items.isNotEmpty) {
      ref.read(cloudUploads.notifier).clearAttachments();
      return true;
    }
    if (_ctx.slashSession.isActive) {
      _ctx.insert.clearSlashSession();
      refocusComposerAfterSlashClear();
      return true;
    }
    if (chatState.replyingTo != null) {
      chatNotifier.cancelReply();
      return true;
    }
    return false;
  }
}
