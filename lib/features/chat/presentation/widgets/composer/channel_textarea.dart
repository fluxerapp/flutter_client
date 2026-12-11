import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_reads.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/cloud_composer_attachments.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/menus/composer_attach_source_menu.dart';
import 'package:fluxer_app/features/chat/presentation/menus/composer_plus_menu.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/create_poll_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/attachment_area.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/announcement_follow_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/autocomplete_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/blocked_user_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_input_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/pending_sticker_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/send_and_voice_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_clear_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_command_composer.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_command_param_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/system_dm_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/composer/watch_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/guild/composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/bottom_input_slot_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/pending_composer_sticker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/blocked_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/indicator_shake_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/rate_limited_alert_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_keyboard_session.dart';
import 'package:fluxer_app/features/chat/services/composer_mention_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/chat/services/composer_text_session.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_constants.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validation_l10n.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/attachments/native_pickers.dart';
import 'package:fluxer_app/features/chat/utils/attachments/paste_text_attachment.dart';
import 'package:fluxer_app/features/chat/utils/composer/bottom_input_slot_layout.dart';
import 'package:fluxer_app/features/chat/utils/composer/command_execute.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_command.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_panel.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_scroll.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_resolution.dart';
import 'package:fluxer_app/features/chat/utils/composer/enter_send.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_tabs.dart';
import 'package:fluxer_app/features/chat/utils/composer/keyboard_actions.dart';
import 'package:fluxer_app/features/chat/utils/composer/limit_toast.dart';
import 'package:fluxer_app/features/chat/utils/composer/markdown_wrap.dart';
import 'package:fluxer_app/features/chat/utils/composer/sendable_content.dart';
import 'package:fluxer_app/features/chat/utils/composer/upload_file.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_offer.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/chat_send_bar.dart';
import 'package:fluxer_app/features/gifts/providers/chat_send_provider.dart';
import 'package:fluxer_app/features/gifts/utils/open_chat_gift.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/channel_member_count_cache_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/input/providers/physical_keyboard_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/commerce/open_user_billing_settings.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/create_thread_sheet.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/threads/utils/thread_title.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/emoji_picker/expression_picker_geometry.dart';
import 'package:fluxer_app/features/ui/input/inline_token_clipboard.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart' show hasVisibleContent;

const double _kComposerDisabledOpacity = 0.6;

const double _kWideComposerIconSize = 24;

const double _kComposerShowAllButtonsMinWidth = 500;

const double _kComposerMaxViewportFraction = 0.5;

const int _kComposerDesktopMaxLines = 1000;

Widget _composerOpacity({
  required BuildContext context,
  required bool enabled,
  required Widget child,
  Key? key,
}) {
  return AnimatedOpacity(
    key: key,
    opacity: enabled ? 1 : _kComposerDisabledOpacity,
    duration: context.motion.panel,
    curve: context.motion.curve,
    child: child,
  );
}

Widget _composerSlot({
  required BuildContext context,
  required bool visible,
  required AlignmentGeometry alignment,
  required Widget child,
}) {
  return AnimatedSize(
    duration: context.motion.panel,
    curve: context.motion.curve,
    alignment: alignment,
    child: visible ? child : const SizedBox.shrink(),
  );
}

TextStyle _composerInputHintStyle(
  BuildContext context, {
  required bool enabled,
}) {
  final TextStyle base = context.textStyles.inputHint;
  final double fontSize = base.fontSize ?? 16;
  return base.copyWith(
    color: enabled
        ? context.colors.textTertiaryMuted
        : context.colors.textTertiary,
    fontSize: enabled ? fontSize : fontSize * 0.875,
    overflow: TextOverflow.ellipsis,
  );
}

InputDecoration _composerDesktopInputDecoration({
  required BuildContext context,
  required String hintText,
  required bool enabled,
  required bool touchPrimary,
}) {
  return InputDecoration(
    hintText: hintText,
    hintMaxLines: 1,
    hintStyle: _composerInputHintStyle(context, enabled: enabled),
    hintFadeDuration: context.motion.panel,
    filled: false,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(
      vertical: touchPrimary
          ? 2
          : math.max(
              0,
              (WideComposerLayout.actionButtonExtent -
                      composerLineHeight(context)) /
                  2,
            ),
    ),
    isDense: true,
    visualDensity: VisualDensity.standard,
  );
}

InputDecoration _mobileComposerInputDecoration({
  required BuildContext context,
  required String hintText,
  required bool enabled,
}) {
  return InputDecoration(
    hintText: hintText,
    hintMaxLines: 1,
    hintStyle: _composerInputHintStyle(context, enabled: enabled),
    hintFadeDuration: Duration.zero,
    filled: false,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: MobileComposerLayout.textInsetX,
      vertical: MobileComposerLayout.textInsetY,
    ),
    isDense: true,
  );
}

final RegExp _customEmojiIdPattern = RegExp(r'<a?:[^:]+:(\d+)>');

final class _CustomEmojiSendContext {
  const _CustomEmojiSendContext({
    required this.markdownByName,
    required this.knownIds,
    required this.usableIds,
  });
  const _CustomEmojiSendContext.empty()
    : markdownByName = const <String, String>{},
      knownIds = const <String>{},
      usableIds = const <String>{};

  final Map<String, String> markdownByName;
  final Set<String> knownIds;
  final Set<String> usableIds;

  String? lookupMarkdown(String nameLower) => markdownByName[nameLower];

  bool blocksContent(String content) {
    if (!content.contains('<') || knownIds.isEmpty) {
      return false;
    }
    for (final RegExpMatch match in _customEmojiIdPattern.allMatches(content)) {
      final String id = match.group(1)!;
      if (knownIds.contains(id) && !usableIds.contains(id)) {
        return true;
      }
    }
    return false;
  }
}

class ChannelTextarea extends ConsumerStatefulWidget {
  const ChannelTextarea({
    this.autocompletePanelHost,
    this.autocompletePanelScrollController,
    super.key,
  });

  final ComposerAutocompletePanelHost? autocompletePanelHost;
  final ScrollController? autocompletePanelScrollController;

  @override
  ConsumerState<ChannelTextarea> createState() => _ChannelTextareaState();
}

const List<(ExpressionPickerTab, IconData, KeybindAction)>
_kComposerPickerButtons = <(ExpressionPickerTab, IconData, KeybindAction)>[
  (
    ExpressionPickerTab.gifs,
    PhosphorIconsFill.gif,
    KeybindAction.chatToggleGif,
  ),
  (
    ExpressionPickerTab.memes,
    PhosphorIconsFill.imageSquare,
    KeybindAction.chatToggleSavedMedia,
  ),
  (
    ExpressionPickerTab.stickers,
    PhosphorIconsFill.sticker,
    KeybindAction.chatToggleSticker,
  ),
  (
    ExpressionPickerTab.emojis,
    PhosphorIconsFill.smiley,
    KeybindAction.chatToggleEmoji,
  ),
];

class _ChannelTextareaState extends ConsumerState<ChannelTextarea>
    with WidgetsBindingObserver {
  late final ComposerMentionController _controller;
  final ComposerSlashSession _slashSession = ComposerSlashSession();
  late FocusNode _focusNode;
  late final ComposerTextSession _textSession;
  late final ComposerKeyboardSession _keyboardSession;
  final ScrollController _composerScrollController = ScrollController();
  final GlobalKey<ComposerAutocompleteFieldState> _composerFieldKey =
      GlobalKey<ComposerAutocompleteFieldState>();
  late final VoiceMessageRecordingController _voiceRecording;
  final _expressionPickerKey = GlobalKey<FluxerEmojiPickerPopoutState>();
  bool _lastComposerEnabled = false;

  bool _composerFocused = false;
  ExpressionPickerTab? _openPickerTab;
  final ValueNotifier<bool> _showComposerCounter = ValueNotifier<bool>(false);

  Widget _buildComposerActionButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback? onPressed,
    required String tooltip,
    KeybindAction? keybindAction,
    double iconSize = _kWideComposerIconSize,
    FluxerButtonSize touchSize = FluxerButtonSize.small,
    bool leadingTouchGap = false,
    bool active = false,
    bool? expanded,
  }) {
    final Widget button = isTouchPrimaryInput(ref)
        ? FluxerButton.circleAlt(
            icon: icon,
            size: touchSize,
            iconSize: iconSize,
            semanticLabel: tooltip,
            onPressed: onPressed,
          )
        : WideComposerMouseButton(
            icon: icon,
            tooltip: tooltip,
            keybindAction: keybindAction,
            active: active,
            expanded: expanded,
            onPressed: onPressed,
          );
    final Widget wrapped = _composerOpacity(
      context: context,
      enabled: onPressed != null,
      child: button,
    );
    if (!leadingTouchGap) {
      return wrapped;
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: WideComposerLayout.actionGap,
      ),
      child: wrapped,
    );
  }

  bool _touchGapBeforeWideExpressionButton(
    List<ExpressionPickerTab> visibleTabs,
    ExpressionPickerTab tab,
  ) {
    if (!isTouchPrimaryInput(ref)) {
      return false;
    }
    const List<ExpressionPickerTab> order = <ExpressionPickerTab>[
      ExpressionPickerTab.gifs,
      ExpressionPickerTab.memes,
      ExpressionPickerTab.stickers,
      ExpressionPickerTab.emojis,
    ];
    final int index = order.indexOf(tab);
    for (int i = 0; i < index; i++) {
      if (visibleTabs.contains(order[i])) {
        return true;
      }
    }
    return false;
  }

  late final VoidCallback _requestComposerFocus;
  late final ComposerFocusCoordinator _composerFocus;
  ProviderSubscription<int>? _chatKeybindEffectsSubscription;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _composerFocus = ref.read(composerFocusCoordinatorProvider);
    _requestComposerFocus = () {
      if (_focusNode.canRequestFocus) {
        _focusNode.requestFocus();
      }
    };
    _composerFocus.register(
      requestFocus: _requestComposerFocus,
      readText: _sendableWireText,
      hasFocus: () => _focusNode.hasFocus,
      insertTypedText: _typeIntoComposer,
      claimsKeyEvent: _composerClaimsKeyEvent,
      handleArrowUpEmpty: _handleArrowUpOnEmptyComposer,
      insertUserMention: _insertUserMentionAtCursor,
      toggleExpressionPicker: _toggleExpressionPickerFromKeybind,
    );
    _chatKeybindEffectsSubscription = listenChatKeybindEffects(
      ref,
      (ChatKeybindEffect effect) {
        if (!mounted) {
          return;
        }
        if (effect == ChatKeybindEffect.sendVoiceMessage) {
          _startVoiceMessageFromKeybind();
          return;
        }
        unawaited(
          _pickAttachments(
            source:
                usesInlineAttachmentPanel(
                  isNativeMobileOs: isFluxerNativeMobileOs,
                  isMobileLayout: isMobileLayout(context),
                )
                ? ComposerAttachSource.gallery
                : ComposerAttachSource.files,
          ),
        );
      },
      where: (ChatKeybindEffect effect) =>
          effect == ChatKeybindEffect.triggerUpload ||
          effect == ChatKeybindEffect.sendVoiceMessage,
    );
    WidgetsBinding.instance.addObserver(this);
    _controller = ComposerMentionController(ref: ref);
    _textSession = ComposerTextSession(
      ref: ref,
      controller: _controller,
      focusNode: _focusNode,
    );
    _keyboardSession = ComposerKeyboardSession(
      ref: ref,
      focusNode: _focusNode,
      isMounted: () => mounted,
      isMobileLayout: () => isMobileLayout(context),
      isSlashSessionActive: () => _slashSession.isActive,
      composerEntryFocused: _composerEntryFocused,
    );
    _focusNode.onKeyEvent = _handleComposerFieldKeyEvent;
    _composerFocused = _focusNode.hasFocus;
    _focusNode.addListener(_handleComposerFocusChange);
    _controller.addListener(_onComposerControllerChanged);
    _slashSession.addListener(_onSlashSessionChanged);
    _voiceRecording = VoiceMessageRecordingController(
      ref: ref,
      onPrepareUi: _prepareVoiceRecordingUi,
    );
    _textSession.onChannelChanged();
    unawaited(FluxerHaptics.warmSend());
  }

  void _onComposerControllerChanged() {
    _textSession.onControllerChanged();
    _syncComposerCounterPadding();
  }

  void _prepareVoiceRecordingUi() {
    if (!mounted) {
      return;
    }
    _focusNode.unfocus();
    ref.read(expressionPanelProvider.notifier).close();
    ref.read(attachmentPanelProvider.notifier).close();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _keyboardSession.handleAppLifecycle(state);
  }

  void _syncComposerCounterPadding() {
    final int maxMessageLength = ref.read(maxMessageLengthProvider);
    final bool show =
        _composerContentLength(_sendableWireText()) >
        (maxMessageLength * 0.8).floor();
    if (show == _showComposerCounter.value) {
      return;
    }
    _showComposerCounter.value = show;
  }

  void _resetComposerInputAfterSend() {
    _closeAttachmentPanelAfterSend();
    _clearSlashSession();
    if (_showComposerCounter.value) {
      _showComposerCounter.value = false;
    }
    _textSession.resetAfterSend();
  }

  void _closeAttachmentPanelAfterSend() {
    if (!ref.read(attachmentPanelProvider)) {
      return;
    }
    ref
        .read(composerPanelDismissRequestProvider.notifier)
        .requestAnimatedClose();
    if (!ref.read(composerPanelClosingProvider)) {
      ref.read(attachmentPanelProvider.notifier).close();
    }
  }

  void _onComposerChannelChanged() {
    if (_voiceRecording.isActive) {
      unawaited(_voiceRecording.cancel());
    }
    _keyboardSession.onChannelChanged();
    _textSession.onChannelChanged();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _keyboardSession.resyncViewInsetsFromContext(context);
    });
  }

  String _composerDisplayChannelId() {
    final String vmChannelId = ref.read(
      chatViewModelProvider.select((ChatViewState state) => state.channelId),
    );
    final String? routeChannelId = ref.read(activeChannelIdProvider);
    if (resolveGuildChannel(ref, vmChannelId)?.type.isVoiceLike ?? false) {
      return vmChannelId;
    }
    if (routeChannelId != null &&
        routeChannelId.isNotEmpty &&
        routeChannelId != vmChannelId) {
      return routeChannelId;
    }
    return vmChannelId;
  }

  void _onSlashSessionChanged() {
    if (!mounted) {
      return;
    }
    setState(() {});
  }

  String _sendableWireText() {
    if (_slashSession.isActive) {
      return _slashSession.toWireText();
    }
    return stripPrivateUseCharacters(_controller.toAcceptedWireText());
  }

  Duration? _activeSlowmodeRemainingForSend(String channelId) {
    final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
    final int rateLimit = channel?.rateLimitPerUser ?? 0;
    if (rateLimit <= 0) {
      return null;
    }
    final int? cachedBits = ref.read(
      channelPermissionCacheProvider(readAccountUserId(ref)),
    )[channelId];
    if (cachedBits != null && bypassesSlowmode(cachedBits)) {
      return null;
    }
    final Duration remaining = ref
        .read(slowmodeTrackerProvider.notifier)
        .remainingFor(channelId, rateLimit);
    return remaining > Duration.zero ? remaining : null;
  }

  void _showCorruptedCustomEmojiToast() {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.composerEmojiUnavailable,
            variant: FluxerToastVariant.warning,
          ),
        );
  }

  void _clearComposerForBlockedAccess() {
    _focusNode.unfocus();
    if (_controller.toWireText().isNotEmpty) {
      _controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
    }
    final ChatViewModel chatNotifier = ref.read(chatViewModelProvider.notifier);
    if (ref.read(chatViewModelProvider).replyingTo != null) {
      chatNotifier.cancelReply();
    }
    if (ref.read(chatViewModelProvider).editingMessage != null) {
      chatNotifier.cancelEdit();
    }
    ref
        .read(pendingComposerStickerProvider.notifier)
        .clear(ref.read(chatViewModelProvider).channelId);
    ref.read(expressionPanelProvider.notifier).close();
    ref.read(attachmentPanelProvider.notifier).close();
  }

  Future<void> _handleUnblock(
    BuildContext context,
    String userId,
    String username,
  ) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool? confirmed = isMobileLayout(context)
        ? await FluxerConfirmSheet.show(
            context,
            title: l10n.blockedUsersUnblockTitle,
            description: l10n.blockedUsersUnblockDescription(username),
            confirmLabel: l10n.blockedUserComposerBarrierAction,
            onConfirm: () {},
          )
        : await FluxerConfirmModal.show(
            context,
            title: l10n.blockedUsersUnblockTitle,
            description: l10n.blockedUsersUnblockDescription(username),
            confirmLabel: l10n.blockedUserComposerBarrierAction,
            onConfirm: () {},
          );
    if (confirmed != true || !mounted) {
      return;
    }
    try {
      await ref.read(friendRepositoryProvider).removeRelationship(userId);
    } on Object catch (e) {
      if (!context.mounted) {
        return;
      }
      await showApiError(context, ApiErrorAction.unblockUser, e);
    }
  }

  void _handleComposerFocusChange() {
    final bool focused = _focusNode.hasFocus;
    if (_composerFocused != focused) {
      setState(() => _composerFocused = focused);
    }
    if (!focused) {
      _keyboardSession.handleFocusLost();
    }
  }

  bool _insertUserMentionAtCursor(String userId) {
    if (!mounted ||
        _slashSession.isActive ||
        _voiceRecording.isActive ||
        !_focusNode.canRequestFocus) {
      return false;
    }
    final String text = _controller.text;
    final TextSelection selection = _controller.selection;
    final int a = selection.isValid
        ? _clampOffset(selection.start, text.length)
        : text.length;
    final int b = selection.isValid
        ? _clampOffset(selection.end, text.length)
        : text.length;
    int start = math.min(a, b);
    int end = math.max(a, b);
    if (start > 0 && !_isWhitespace(text.substring(start - 1, start))) {
      _controller.value = TextEditingValue(
        text: text.replaceRange(start, end, ' '),
        selection: TextSelection.collapsed(offset: start + 1),
      );
      start += 1;
      end = start;
    }
    _controller.insertUserMentionPlaceholder(
      matchStart: start,
      matchEnd: end,
      userId: userId,
    );
    _focusNode.requestFocus();
    return true;
  }

  bool _typeIntoComposer(String typed) {
    if (!mounted ||
        _slashSession.isActive ||
        _voiceRecording.isActive ||
        _focusNode.hasFocus ||
        !_focusNode.canRequestFocus ||
        !TickerMode.valuesOf(context).enabled ||
        ModalRoute.isCurrentOf(context) == false) {
      return false;
    }
    final TextEditingValue value = _controller.value;
    final int length = value.text.length;
    final TextSelection selection = value.selection;
    final int start = selection.isValid
        ? _clampOffset(selection.start, length)
        : length;
    final int end = selection.isValid
        ? _clampOffset(selection.end, length)
        : length;
    final TextEditingValue typedValue = TextEditingValue(
      text: value.text.replaceRange(start, end, typed),
      selection: TextSelection.collapsed(offset: start + typed.length),
    );
    _focusNode.requestFocus();
    scheduleMicrotask(() {
      if (mounted) {
        _controller.value = typedValue;
      }
    });
    return true;
  }

  bool _composerEntryFocused() {
    if (_slashSession.isActive) {
      return _slashSession.focus == ComposerSlashFocus.slot;
    }
    return _focusNode.hasFocus;
  }

  @override
  void activate() {
    super.activate();
    _keyboardSession.onComposerActivated(context);
  }

  @override
  void deactivate() {
    _keyboardSession.deactivate();
    super.deactivate();
  }

  @override
  void dispose() {
    _textSession.dispose();
    _keyboardSession.dispose();
    _chatKeybindEffectsSubscription?.close();
    _composerFocus.unregister(_requestComposerFocus);
    WidgetsBinding.instance.removeObserver(this);
    _focusNode
      ..removeListener(_handleComposerFocusChange)
      ..unfocus()
      ..dispose();
    _slashSession
      ..removeListener(_onSlashSessionChanged)
      ..dispose();
    _composerScrollController.dispose();
    _controller
      ..removeListener(_onComposerControllerChanged)
      ..dispose();
    _showComposerCounter.dispose();
    _voiceRecording.dispose();
    super.dispose();
  }

  bool get _enterSends => composerEnterSends(
    isNativeMobileOs: isFluxerNativeMobileOs,
    physicalKeyboardConnected:
        ref.read(physicalKeyboardConnectedProvider).value ?? false,
  );

  KeyEventResult _handleComposerFieldKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    final KeyEventResult navResult = handleComposerAutocompleteKey(
      _composerFieldKey.currentState,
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
        _controller.text.isEmpty &&
        _handleArrowUpOnEmptyComposer()) {
      return KeyEventResult.handled;
    }
    if (!isComposerSubmitKey(key)) {
      return KeyEventResult.ignored;
    }
    final bool commandEnter =
        keyboard.isControlPressed || keyboard.isMetaPressed;
    if (!_enterSends && !commandEnter) {
      return KeyEventResult.ignored;
    }
    if (!commandEnter &&
        !keyboard.isShiftPressed &&
        composerSelectionInCodeBlock(_controller.value)) {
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
    if (!composerHasSendableContent(ref, channelId, _sendableWireText())) {
      return commandEnter ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    if (_isOverCharacterLimit(ref)) {
      return commandEnter ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    unawaited(_onSendPressed());
    return KeyEventResult.handled;
  }

  KeyEventResult _handleSlashSlotKeyEvent(KeyEvent event) {
    final KeyEventResult navResult = handleComposerAutocompleteKey(
      _composerFieldKey.currentState,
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

  bool _isImeComposing() => composerValueIsComposing(_controller.value);

  bool _slashSlotHasFocus() {
    final BuildContext? focusContext =
        FocusManager.instance.primaryFocus?.context;
    return _slashSession.isActive &&
        focusContext != null &&
        focusContext.findAncestorWidgetOfExactType<SlashCommandComposer>() !=
            null;
  }

  bool _composerClaimsKeyEvent(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.tab &&
        !composerCommandModifierPressed()) {
      if (_slashSlotHasFocus()) {
        return true;
      }
      if (!_focusNode.hasFocus) {
        return false;
      }
      if (!HardwareKeyboard.instance.isShiftPressed &&
          (_composerFieldKey.currentState?.hasOpenMenu ?? false)) {
        return true;
      }
      return _codeIndentedValue() != null;
    }
    return _focusNode.hasFocus && _markdownWrapper(event) != null;
  }

  String? _markdownWrapper(KeyEvent event) =>
      composerMarkdownWrapperFor(_controller.value, event);

  bool _applyMarkdownShortcut(KeyEvent event) {
    final String? wrapper = _markdownWrapper(event);
    if (wrapper == null) {
      return false;
    }
    _controller.value = toggleMarkdownWrap(_controller.value, wrapper);
    return true;
  }

  TextEditingValue? _codeIndentedValue() {
    if (composerCommandModifierPressed() || _isImeComposing()) {
      return null;
    }
    return applyComposerCodeIndent(
      _controller.value,
      unindent: HardwareKeyboard.instance.isShiftPressed,
    );
  }

  bool _applyCodeIndent() {
    final TextEditingValue? next = _codeIndentedValue();
    if (next == null) {
      return false;
    }
    _controller.value = next;
    return true;
  }

  bool _handleArrowUpOnEmptyComposer() {
    if (ref.read(keyboardModeProvider)) {
      _focusNode.unfocus();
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

  void _refocusComposerAfterSlashClear() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _focusNode.canRequestFocus) {
        _focusNode.requestFocus();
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
    if (_slashSession.isActive) {
      _clearSlashSession();
      _refocusComposerAfterSlashClear();
      return true;
    }
    if (chatState.replyingTo != null) {
      chatNotifier.cancelReply();
      return true;
    }
    return false;
  }

  int _composerContentLength(String sendableWire) => sendableWire.trim().length;

  bool _isOverCharacterLimit(WidgetRef ref) {
    final int maxMessageLength = ref.read(maxMessageLengthProvider);
    return _composerContentLength(_sendableWireText()) > maxMessageLength;
  }

  Future<void> _handlePasteExceedsLimit(
    String pastedText,
    String channelId,
  ) async {
    final FileUploadValidationResult result = await addPastedTextAsAttachment(
      ref: ref,
      channelId: channelId,
      text: pastedText,
    );
    if (mounted) {
      _toastUploadValidation(result);
    }
  }

  Widget _buildComposerField({
    required BuildContext context,
    required String channelId,
    required ChannelMessagePermissions perms,
    required int maxMessageLength,
    required int premiumMaxLength,
    required InputDecoration decoration,
    required int minLines,
    required int maxLines,
    TextAlignVertical? textAlignVertical,
    Color? cursorColor,
    bool fitLinesToHeight = false,
  }) {
    return _composerOpacity(
      context: context,
      enabled: perms.isComposerEnabled,
      child: ComposerInputField(
        channelId: channelId,
        controller: _controller,
        focusNode: _focusNode,
        composerScrollController: _composerScrollController,
        composerFieldKey: _composerFieldKey,
        slashSession: _slashSession,
        perms: perms,
        maxMessageLength: maxMessageLength,
        premiumMaxLength: premiumMaxLength,
        decoration: decoration,
        minLines: minLines,
        maxLines: maxLines,
        enterSends: _enterSends,
        showComposerCounter: _showComposerCounter,
        sendableWireLength: () => _composerContentLength(_sendableWireText()),
        onSendPressed: () => unawaited(_onSendPressed()),
        onComposerFieldTap: () => _keyboardSession.onComposerFieldTap(context),
        onPasteExceedsLimit: (String pastedText) =>
            unawaited(_handlePasteExceedsLimit(pastedText, channelId)),
        onPasteLostContent: _showCorruptedCustomEmojiToast,
        onValidationResult: _toastUploadValidation,
        onUpgradePressed: () => unawaited(openPlutoniumCommerce(context, ref)),
        onSlashKeyEvent: _handleSlashSlotKeyEvent,
        textAlignVertical: textAlignVertical,
        cursorColor: cursorColor,
        fitLinesToHeight: fitLinesToHeight,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isFluxerNativeMobileOs) {
      ref.watch(physicalKeyboardConnectedProvider);
    }
    ref
      ..listen<String>(
        chatViewModelProvider.select((state) => state.messageText),
        (_, String _) => _textSession.syncFromViewModelIfNeeded(),
      )
      ..listen<({String name, String surrogates})?>(
        pendingEmojiInsertProvider,
        (_, pending) {
          if (pending == null) {
            return;
          }
          ref.read(pendingEmojiInsertProvider.notifier).consume();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            _insertEmoji(pending.name, pending.surrogates);
          });
        },
      )
      ..listen<int>(pendingComposerBackspaceProvider, (
        int? previous,
        int next,
      ) {
        if (previous == null || next <= previous) {
          return;
        }
        _controller.deleteBackward();
      })
      ..listen<FluxerSelectedGif?>(pendingGifSelectionProvider, (_, pending) {
        if (pending == null) {
          return;
        }
        ref.read(pendingGifSelectionProvider.notifier).consume();
        _handleGifSelection(pending);
      })
      ..listen<StickerEntry?>(pendingStickerSelectionProvider, (_, pending) {
        if (pending == null) {
          return;
        }
        ref.read(pendingStickerSelectionProvider.notifier).consume();
        _handleStickerSelection(pending);
      })
      ..listen<FavoriteMemeSelection?>(pendingFavoriteMemeSelectionProvider, (
        _,
        pending,
      ) {
        if (pending == null) {
          return;
        }
        ref.read(pendingFavoriteMemeSelectionProvider.notifier).consume();
        _handleFavoriteMemeSelection(pending);
      })
      ..listen<Message?>(
        chatViewModelProvider.select((ChatViewState state) => state.replyingTo),
        (Message? previous, Message? next) {
          if (next != null && previous == null) {
            _focusComposerAfterReplyOrEdit(forEdit: false);
          }
        },
      )
      ..listen<Message?>(
        chatViewModelProvider.select(
          (ChatViewState state) => state.editingMessage,
        ),
        (Message? previous, Message? next) {
          if (next != null && previous == null) {
            _focusComposerAfterReplyOrEdit(forEdit: true);
          } else if (next == null && previous != null) {
            unawaited(
              _textSession.applyWireTextForEdit(
                stripPrivateUseCharacters(
                  ref.read(chatViewModelProvider).messageText,
                ),
              ),
            );
          }
        },
      );

    final channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final ComposerWatch? dm = ref.watch(composerWatchProvider(channelId));
    if (dm != null && dm.isSystemDm) {
      return const SystemDmComposerBarrier();
    }
    final bool directMessagesDisabled = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.directMessagesDisabled,
      ),
    );
    if (directMessagesDisabled && dm != null && !dm.isPersonalNotes) {
      return SystemDmComposerBarrier(
        message: FluxerLocalizations.of(context).channelNoSendPermissionHint,
      );
    }
    final Set<String> blockedUserIds = ref.watch(blockedUserIdsProvider);
    final bool isBlockedDmRecipient =
        dm != null &&
        !dm.isGroup &&
        !dm.isPersonalNotes &&
        blockedUserIds.contains(dm.recipientId);
    ref
      ..listen<Set<String>>(blockedUserIdsProvider, (
        Set<String>? previous,
        Set<String> next,
      ) {
        if (dm == null || dm.isGroup || dm.isPersonalNotes) {
          return;
        }
        final bool wasBlocked = previous?.contains(dm.recipientId) ?? false;
        final bool isBlocked = next.contains(dm.recipientId);
        if (!wasBlocked && isBlocked) {
          _clearComposerForBlockedAccess();
        }
      })
      ..listen<String>(
        chatViewModelProvider.select((ChatViewState state) => state.channelId),
        (String? previous, String next) {
          if (previous != null && previous != next && mounted) {
            _clearSlashSession();
            _onComposerChannelChanged();
          }
          final ComposerWatch? nextDm = ref.read(composerWatchProvider(next));
          if (nextDm == null || nextDm.isGroup || nextDm.isPersonalNotes) {
            return;
          }
          final Set<String> blocked = ref.read(blockedUserIdsProvider);
          if (blocked.contains(nextDm.recipientId)) {
            _clearComposerForBlockedAccess();
          }
        },
      );
    if (isBlockedDmRecipient) {
      return BlockedUserComposerBarrier(
        username: dm.recipientName,
        onUnblock: () => unawaited(
          _handleUnblock(context, dm.recipientId, dm.recipientName),
        ),
      );
    }
    final AsyncValue<GuildComposerAccess> composerAccessAsync = ref.watch(
      guildComposerAccessProvider(channelId),
    );
    ref.listen<AsyncValue<GuildComposerAccess>>(
      guildComposerAccessProvider(channelId),
      (
        AsyncValue<GuildComposerAccess>? previous,
        AsyncValue<GuildComposerAccess> next,
      ) {
        final bool? wasAllowed = previous?.value?.canAccess;
        final bool isAllowed = next.value?.canAccess ?? true;
        if ((wasAllowed ?? true) && !isAllowed) {
          _clearComposerForBlockedAccess();
        }
      },
    );
    ref.listen(channelMessagePermissionsProvider(channelId), (
      AsyncValue<ChannelMessagePermissions>? previous,
      AsyncValue<ChannelMessagePermissions> next,
    ) {
      final bool wasDenied = channelMessagePermissionsForComposer(
        previous ?? const AsyncValue<ChannelMessagePermissions>.loading(),
      ).showsNoSendPermissionHint;
      final bool isDenied = channelMessagePermissionsForComposer(
        next,
      ).showsNoSendPermissionHint;
      if (!wasDenied && isDenied) {
        _clearComposerForBlockedAccess();
      }
    });

    final GuildComposerAccess composerAccess = composerAccessAsync.hasError
        ? GuildComposerAccess.allowed
        : composerAccessAsync.value ?? GuildComposerAccess.allowed;
    if (!composerAccess.canAccess) {
      return ChannelComposerBarrier(access: composerAccess);
    }

    final chatNotifier = ref.read(chatViewModelProvider.notifier);
    final Message? replyTo = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.replyingTo),
    );
    final Message? editingMessage = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.editingMessage),
    );
    final bool replyMentioning = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.replyMentioning),
    );
    final ChannelMessagePermissions perms =
        watchChannelMessagePermissionsForComposer(ref, channelId);
    final Channel? composerChannel = ref
        .watch(channelByIdProvider(channelId))
        .value;
    if (composerChannel != null &&
        isGuildAnnouncementChannelType(composerChannel.type) &&
        perms.showsNoSendPermissionHint) {
      return AnnouncementFollowBarrier(channel: composerChannel);
    }
    final String guildId = resolveGuildIdForChannel(ref, channelId) ?? '';
    final bool mobileComposer = isMobileLayout(context);
    final bool isPanelOpen = isComposerPanelOpen(
      expressionPanelOpen: ref.watch(expressionPanelProvider),
      attachmentPanelOpen: ref.watch(attachmentPanelProvider),
    );
    final double bottomSlotHeight = ref.watch(
      bottomInputSlotProvider.select(
        (BottomInputSlotState state) => state.slotHeight,
      ),
    );
    final double safeAreaBottom = MediaQuery.paddingOf(context).bottom;
    final bool showComposerSafeBar = shouldShowComposerSafeAreaBar(
      safeAreaBottom: safeAreaBottom,
      bottomSlotHeight: bottomSlotHeight,
      isPanelOpen: isPanelOpen,
      keyboardInsetBottom: resolvedKeyboardInsetBottom(context),
    );
    final bool hasAttachments = ref.watch(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).select(
        (CloudComposerAttachments attachments) => attachments.items.isNotEmpty,
      ),
    );
    final bool hasPendingSticker = _watchHasPendingSticker(channelId);
    final bool hasGiftOffer =
        perms.isComposerEnabled &&
        ref.watch(
          giftChatSendProvider.select(
            (Map<String, GiftChatSendOffer> offers) =>
                offers.containsKey(channelId),
          ),
        );
    final bool hasWideActionStack =
        !mobileComposer &&
        (replyTo != null ||
            editingMessage != null ||
            hasAttachments ||
            hasPendingSticker ||
            hasGiftOffer ||
            _slashSession.focusedSlot != null);
    final bool slashParamBarVisible = _slashSession.focusedSlot != null;
    Widget buildComposerInput({double mobileMaxHeight = double.infinity}) =>
        _buildComposerInput(
          context: context,
          chatNotifier: chatNotifier,
          perms: perms,
          channelId: channelId,
          isPanelOpen: isPanelOpen,
          mobileMaxHeight: mobileMaxHeight,
          mobileHeader:
              mobileComposer &&
                  (slashParamBarVisible ||
                      replyTo != null ||
                      editingMessage != null ||
                      hasAttachments ||
                      hasPendingSticker ||
                      hasGiftOffer)
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (hasGiftOffer) GiftChatSendBar(channelId: channelId),
                    if (slashParamBarVisible)
                      SlashCommandParamBar(
                        session: _slashSession,
                        onClear: _clearSlashSession,
                      ),
                    if (replyTo != null)
                      ReplyInputBar(
                        replyTo: replyTo,
                        guildId: guildId,
                        shouldReplyMention: replyMentioning,
                        onToggleMention: (bool mentioning) => chatNotifier
                            .setReplyMentioning(mentioning: mentioning),
                        onCancel: chatNotifier.cancelReply,
                      ),
                    if (editingMessage != null)
                      EditingInputBar(onCancel: chatNotifier.cancelEdit),
                    if (hasAttachments)
                      ChannelAttachmentArea(
                        channelId: channelId,
                        animateSize: false,
                      ),
                    if (hasPendingSticker)
                      ComposerPendingStickerBar(channelId: channelId),
                  ],
                )
              : null,
        );

    if (mobileComposer) {
      final double mobileSafeBarHeight = showComposerSafeBar
          ? math.max(0, safeAreaBottom - MobileComposerLayout.bottomGap)
          : 0;
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  MobileComposerLayout.sideInset,
                  MobileComposerLayout.topInset,
                  MobileComposerLayout.sideInset,
                  MobileComposerLayout.bottomGap,
                ),
                child: buildComposerInput(
                  mobileMaxHeight:
                      constraints.maxHeight -
                      MobileComposerLayout.topInset -
                      MobileComposerLayout.bottomGap -
                      mobileSafeBarHeight,
                ),
              ),
              if (mobileSafeBarHeight > 0)
                SizedBox(height: mobileSafeBarHeight),
            ],
          );
        },
      );
    }

    final Widget composerInput = buildComposerInput();

    final Widget? composerSafeBar = showComposerSafeBar
        ? Container(
            height: safeAreaBottom,
            decoration: BoxDecoration(
              color: context.colors.backgroundSecondaryLighter,
            ),
          )
        : null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColoredBox(
          color: context.colors.backgroundSecondaryLighter,
          child: Padding(
            padding: const EdgeInsets.all(WideComposerLayout.boxInset),
            child: ListenableBuilder(
              listenable: _voiceRecording,
              builder: (BuildContext context, Widget? _) {
                return WideComposerFloatingBox(
                  focused: _composerFocused && !isFluxerMobileOs,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (hasWideActionStack)
                        _buildWideComposerActionStack(
                          context: context,
                          channelId: channelId,
                          guildId: guildId,
                          replyTo: replyTo,
                          editingMessage: editingMessage,
                          replyMentioning: replyMentioning,
                          chatNotifier: chatNotifier,
                        ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: _voiceRecording.isActive
                              ? 0
                              : WideComposerLayout.densePaddingYFor(
                                  touchPrimary: isTouchPrimaryInput(ref),
                                ),
                        ),
                        child: composerInput,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        ?composerSafeBar,
      ],
    );
  }

  Widget _buildWideComposerActionStack({
    required BuildContext context,
    required String channelId,
    required String guildId,
    required Message? replyTo,
    required Message? editingMessage,
    required bool replyMentioning,
    required ChatViewModel chatNotifier,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: wideComposerActionStackColor(context),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(WideComposerLayout.boxRadius),
        ),
        border: Border(
          bottom: BorderSide(
            color: wideComposerRingColor(context, focused: false),
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GiftChatSendBar(channelId: channelId),
          if (_slashSession.focusedSlot != null)
            SlashCommandParamBar(
              session: _slashSession,
              onClear: _clearSlashSession,
            ),
          if (replyTo != null)
            ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: WideComposerLayout.actionRowMinHeight,
              ),
              child: ReplyInputBar(
                replyTo: replyTo,
                guildId: guildId,
                shouldReplyMention: replyMentioning,
                onToggleMention: (bool mentioning) =>
                    chatNotifier.setReplyMentioning(mentioning: mentioning),
                onCancel: chatNotifier.cancelReply,
                wideComposerAction: true,
              ),
            ),
          if (editingMessage != null)
            ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: WideComposerLayout.actionRowMinHeight,
              ),
              child: EditingInputBar(
                onCancel: chatNotifier.cancelEdit,
                wideComposerAction: true,
              ),
            ),
          ChannelAttachmentArea(channelId: channelId),
          ComposerPendingStickerBar(channelId: channelId),
        ],
      ),
    );
  }

  bool _watchHasPendingSticker(String channelId) => ref.watch(
    pendingComposerStickerProvider.select(
      (Map<String, StickerEntry> staged) => staged.containsKey(channelId),
    ),
  );

  String _resolveHintText() {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isEditing = ref.read(
      chatViewModelProvider.select((s) => s.editingMessage != null),
    );
    if (isEditing) {
      return l10n.chatEditMessageHint;
    }
    final String channelId = _composerDisplayChannelId();
    final Channel? channel = resolveGuildChannel(ref, channelId);
    if (channel != null) {
      if (channel.isThread &&
          threadOwnerBlocked(channel, ref.read(blockedUserIdsProvider))) {
        return readThreadTitleText(ref, channel, l10n);
      }
      return l10n.channelComposerHint(channel.name);
    }
    final ComposerWatch? dm = ref.read(composerWatchProvider(channelId));
    if (dm != null) {
      if (dm.isPersonalNotes) {
        return l10n.personalNotesComposerHint;
      }
      if (dm.isGroup) {
        final String? groupName = dm.name?.trim();
        if (groupName != null && groupName.isNotEmpty) {
          return l10n.groupDmNamedComposerHint(groupName);
        }
        return l10n.groupDmComposerHint;
      }
      return l10n.dmComposerHint(dm.recipientDisplayName);
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (currentUserId != null && channelId == currentUserId) {
      return l10n.personalNotesComposerHint;
    }
    return l10n.composerHint;
  }

  Widget _voiceComposerMorph({
    required bool recording,
    required Widget recordingChild,
    required Widget idleChild,
  }) {
    return AnimatedSwitcher(
      duration: context.motion.panel,
      switchInCurve: context.motion.emphasizedCurve,
      switchOutCurve: context.motion.curve,
      layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
        return Stack(
          alignment: Alignment.bottomCenter,
          clipBehavior: Clip.none,
          children: <Widget>[...previousChildren, ?currentChild],
        );
      },
      child: KeyedSubtree(
        key: ValueKey<bool>(recording),
        child: recording
            ? FluxerConstrainedUiTextScale(child: recordingChild)
            : idleChild,
      ),
    );
  }

  Widget _buildLargeLayout(
    BuildContext context,
    ChannelMessagePermissions perms,
  ) {
    final String channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final bool hasAttachments = ref.watch(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).select(
        (CloudComposerAttachments attachments) => attachments.items.isNotEmpty,
      ),
    );
    final Message? replyTo = ref.watch(
      chatViewModelProvider.select((ChatViewState state) => state.replyingTo),
    );
    final Message? editingMessage = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState state) => state.editingMessage,
      ),
    );
    final bool hasPendingSticker = _watchHasPendingSticker(channelId);
    final bool hasWideActionStack =
        replyTo != null ||
        editingMessage != null ||
        hasAttachments ||
        hasPendingSticker ||
        _slashSession.focusedSlot != null;
    final int maxMessageLength = ref.watch(maxMessageLengthProvider);
    final int premiumMaxLength = ref.watch(premiumMaxMessageLengthProvider);
    final (
      bool showGifButton,
      bool showMemesButton,
      bool showStickersButton,
      bool showEmojiButton,
    ) = ref.watch(
      advancedPreferencesProvider.select(
        (AdvancedPreferencesState s) => (
          s.showGifButton,
          s.showMemesButton,
          s.showStickersButton,
          s.showEmojiButton,
        ),
      ),
    );
    final AdvancedPreferencesState composerButtonPrefs =
        AdvancedPreferencesState(
          showGifButton: showGifButton,
          showMemesButton: showMemesButton,
          showStickersButton: showStickersButton,
          showEmojiButton: showEmojiButton,
        );
    final bool gifEnabled = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.gifEnabled,
      ),
    );
    final List<ExpressionPickerTab> composerButtonTabs =
        composerInputButtonVisibleTabs(
          perms: perms,
          advanced: composerButtonPrefs,
          gifEnabled: gifEnabled,
        );
    final List<ExpressionPickerTab> popoutTabs = expressionPanelVisibleTabs(
      perms,
      gifEnabled: gifEnabled,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool touchActions = isTouchPrimaryInput(ref);
    final bool composerEnabled = perms.isComposerEnabled;
    final String hintText = perms.showsNoSendPermissionHint
        ? l10n.channelNoSendPermissionHint
        : _resolveHintText();
    final bool plusAvailable = touchActions
        ? perms.canShowAttachControls || _watchCanCreatePoll(channelId, perms)
        : perms.isComposerEnabled;
    final InputDecoration inputDecoration = _composerDesktopInputDecoration(
      context: context,
      hintText: hintText,
      enabled: composerEnabled,
      touchPrimary: touchActions,
    );
    return ListenableBuilder(
      listenable: _voiceRecording,
      builder: (BuildContext context, Widget? _) {
        final bool recording = _voiceRecording.isActive;
        final FluxerButtonSize actionSize = touchActions
            ? FluxerButtonSize.small
            : FluxerButtonSize.compact;
        final EdgeInsets wideRowPadding = WideComposerLayout.denseRowPadding(
          touchPrimary: touchActions,
        );
        return _voiceComposerMorph(
          recording: recording,
          recordingChild: VoiceMessageRecordingBar(
            controller: _voiceRecording,
            actionSize: actionSize,
            contentPadding: wideRowPadding.copyWith(
              top: WideComposerLayout.densePaddingYFor(
                touchPrimary: touchActions,
              ),
              bottom: WideComposerLayout.densePaddingYFor(
                touchPrimary: touchActions,
              ),
            ),
            backgroundShape: VoiceMessageRecordingBar.wideBackgroundShape(
              hasActionStack: hasWideActionStack,
            ),
            trailing: ComposerSendAndVoiceButton(
              perms: perms,
              hasSendable: false,
              isOverCharacterLimit: false,
              useHoldToRecord: false,
              voiceRecording: _voiceRecording,
              onSend: () => unawaited(_onSendPressed()),
              onNoSendPermission: _showNoSendPermissionToast,
            ),
          ),
          idleChild: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints rowConstraints) {
              final bool showAllButtons =
                  touchActions ||
                  rowConstraints.maxWidth - wideRowPadding.horizontal >
                      _kComposerShowAllButtonsMinWidth;
              return Padding(
                padding: wideRowPadding,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: actionSize.height),
                  child: Row(
                    crossAxisAlignment: touchActions
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    children: <Widget>[
                      _composerSlot(
                        context: context,
                        visible: plusAvailable,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Builder(
                              builder: (BuildContext attachContext) {
                                if (!touchActions && _slashSession.isActive) {
                                  return ComposerSlashClearButton(
                                    tooltip: l10n.composerCommandClear,
                                    onPressed: () {
                                      _clearSlashSession();
                                      _refocusComposerAfterSlashClear();
                                    },
                                  );
                                }
                                return _buildComposerActionButton(
                                  context: context,
                                  icon: PhosphorIconsBold.plus,
                                  iconSize: 20,
                                  tooltip: !touchActions
                                      ? l10n.composerPlusMenuOpen
                                      : perms.isAttachEnabled
                                      ? l10n.chatAttachmentSourceBrowse
                                      : l10n.composerPlusCreatePoll,
                                  onPressed: plusAvailable
                                      ? () => unawaited(
                                          _onAttachPressed(attachContext),
                                        )
                                      : null,
                                );
                              },
                            ),
                            SizedBox(
                              width: touchActions
                                  ? WideComposerLayout.actionGap
                                  : WideComposerLayout.mouseContentGap,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: touchActions
                            ? _buildComposerField(
                                context: context,
                                channelId: channelId,
                                perms: perms,
                                maxMessageLength: maxMessageLength,
                                premiumMaxLength: premiumMaxLength,
                                minLines: 1,
                                maxLines: 5,
                                decoration: inputDecoration,
                              )
                            : ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxHeight:
                                      MediaQuery.sizeOf(context).height *
                                      _kComposerMaxViewportFraction,
                                ),
                                child: _buildComposerField(
                                  context: context,
                                  channelId: channelId,
                                  perms: perms,
                                  maxMessageLength: maxMessageLength,
                                  premiumMaxLength: premiumMaxLength,
                                  minLines: 1,
                                  maxLines: _kComposerDesktopMaxLines,
                                  decoration: inputDecoration,
                                  fitLinesToHeight: true,
                                ),
                              ),
                      ),
                      SizedBox(
                        width: touchActions
                            ? WideComposerLayout.actionGap
                            : WideComposerLayout.mouseContentGap,
                      ),
                      ListenableBuilder(
                        listenable: _controller,
                        builder: (BuildContext context, Widget? child) {
                          final String sendableWire = _sendableWireText();
                          final bool hasSendable =
                              composerHasSendableContent(
                                ref,
                                channelId,
                                sendableWire,
                              ) ||
                              _slashSession.isActive;
                          final bool isOverCharacterLimit =
                              _composerContentLength(sendableWire) >
                              maxMessageLength;
                          if (!touchActions) {
                            return _buildDesktopTrailingActions(
                              context: context,
                              channelId: channelId,
                              perms: perms,
                              composerButtonTabs: showAllButtons
                                  ? composerButtonTabs
                                  : <ExpressionPickerTab>[
                                      for (final ExpressionPickerTab tab
                                          in composerButtonTabs)
                                        if (tab == ExpressionPickerTab.emojis)
                                          tab,
                                    ],
                              popoutTabs: popoutTabs,
                              hasSendable: hasSendable,
                              isOverCharacterLimit: isOverCharacterLimit,
                            );
                          }
                          return Wrap(
                            alignment: WrapAlignment.end,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: WideComposerLayout.actionGap,
                            children: <Widget>[
                              if (!hasSendable)
                                _composerSlot(
                                  context: context,
                                  visible: composerButtonTabs.isNotEmpty,
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: _buildLargeExpressionPickerActions(
                                    context: context,
                                    channelId: channelId,
                                    perms: perms,
                                    composerButtonTabs: composerButtonTabs,
                                    popoutTabs: popoutTabs,
                                  ),
                                ),
                              if (!touchActions)
                                const WideComposerVoiceSeparator(),
                              ComposerSendAndVoiceButton(
                                perms: perms,
                                hasSendable: hasSendable,
                                isOverCharacterLimit: isOverCharacterLimit,
                                useHoldToRecord: false,
                                voiceRecording: _voiceRecording,
                                onSend: () => unawaited(_onSendPressed()),
                                onNoSendPermission: _showNoSendPermissionToast,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDesktopTrailingActions({
    required BuildContext context,
    required String channelId,
    required ChannelMessagePermissions perms,
    required List<ExpressionPickerTab> composerButtonTabs,
    required List<ExpressionPickerTab> popoutTabs,
    required bool hasSendable,
    required bool isOverCharacterLimit,
  }) {
    final bool showSendButton = ref.watch(
      advancedPreferencesProvider.select(
        (AdvancedPreferencesState s) => s.showMessageSendButton,
      ),
    );
    final bool slowmodeBlocked = ref.watch(
      isSlowmodeBlockedProvider(
        channelId,
      ).select((AsyncValue<bool> value) => value.value ?? false),
    );
    final bool sendEnabled =
        perms.isComposerEnabled &&
        hasSendable &&
        !isOverCharacterLimit &&
        !slowmodeBlocked;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: WideComposerLayout.actionGap,
      children: <Widget>[
        _composerSlot(
          context: context,
          visible: composerButtonTabs.isNotEmpty || popoutTabs.isNotEmpty,
          alignment: AlignmentDirectional.centerEnd,
          child: _buildLargeExpressionPickerActions(
            context: context,
            channelId: channelId,
            perms: perms,
            composerButtonTabs: composerButtonTabs,
            popoutTabs: popoutTabs,
          ),
        ),
        if (showSendButton && perms.isComposerEnabled) ...<Widget>[
          const WideComposerVoiceSeparator(),
          _composerOpacity(
            context: context,
            enabled: sendEnabled,
            child: WideComposerMouseButton(
              icon: PhosphorIconsRegular.paperPlaneRight,
              tooltip: FluxerLocalizations.of(context).composerSendMessage,
              keybindCombo: const KeybindCombo(key: 'Enter'),
              onPressed: sendEnabled ? () => unawaited(_onSendPressed()) : null,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLargeExpressionPickerActions({
    required BuildContext context,
    required String channelId,
    required ChannelMessagePermissions perms,
    required List<ExpressionPickerTab> composerButtonTabs,
    required List<ExpressionPickerTab> popoutTabs,
  }) {
    final bool touchActions = isTouchPrimaryInput(ref);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    _lastComposerEnabled = perms.isComposerEnabled;
    Widget pickerButton({
      required ExpressionPickerTab tab,
      required IconData icon,
      required String tooltip,
      required KeybindAction keybindAction,
    }) {
      return _buildComposerActionButton(
        context: context,
        icon: icon,
        tooltip: tooltip,
        keybindAction: keybindAction,
        active: !touchActions && _openPickerTab == tab,
        expanded: touchActions ? null : _openPickerTab == tab,
        leadingTouchGap: _touchGapBeforeWideExpressionButton(
          composerButtonTabs,
          tab,
        ),
        onPressed: perms.isComposerEnabled
            ? () => _toggleExpressionPickerTab(tab)
            : null,
      );
    }

    return FluxerEmojiPickerPopout(
      key: _expressionPickerKey,
      visibleTabs: popoutTabs,
      channelId: channelId,
      crossAxisOffset: kExpressionPickerComposerCrossOffset,
      onEmojiSelected: (emoji) => _insertEmoji(emoji.name, emoji.surrogates),
      onGifSelected: _handleGifSelection,
      onStickerSelected: _handleStickerSelection,
      onFavoriteMemeSelected: (selection) {
        _handleFavoriteMemeSelection(selection);
        if (selection.autoSend) {
          _expressionPickerKey.currentState?.close();
        }
      },
      onTabChanged: (_) => _syncOpenPickerTab(),
      onOpenChanged: (_) => _syncOpenPickerTab(),
      returnFocusNode: _focusNode,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: touchActions ? 0 : WideComposerLayout.mouseActionGap,
        children: [
          for (final (
                ExpressionPickerTab tab,
                IconData icon,
                KeybindAction keybindAction,
              )
              in _kComposerPickerButtons)
            if (composerButtonTabs.contains(tab))
              pickerButton(
                tab: tab,
                icon: icon,
                tooltip: expressionTabLabel(tab, l10n),
                keybindAction: keybindAction,
              ),
        ],
      ),
    );
  }

  void _syncOpenPickerTab() {
    final FluxerEmojiPickerPopoutState? picker =
        _expressionPickerKey.currentState;
    final ExpressionPickerTab? tab = picker != null && picker.isOpen
        ? picker.selectedTab
        : null;
    if (mounted && tab != _openPickerTab) {
      setState(() => _openPickerTab = tab);
    }
  }

  bool _toggleExpressionPickerTab(ExpressionPickerTab tab) =>
      _expressionPickerKey.currentState?.toggleTab(tab) ?? false;

  bool _toggleExpressionPickerFromKeybind(ExpressionPickerTab tab) =>
      mounted && _lastComposerEnabled && _toggleExpressionPickerTab(tab);

  Widget _buildComposerInput({
    required BuildContext context,
    required ChatViewModel chatNotifier,
    required ChannelMessagePermissions perms,
    required String channelId,
    required bool isPanelOpen,
    required Widget? mobileHeader,
    double mobileMaxHeight = double.infinity,
  }) {
    final Widget composerField = ComposerAutocompleteField(
      key: _composerFieldKey,
      controller: _controller,
      focusNode: _focusNode,
      channelId: channelId,
      enabled: perms.isComposerEnabled,
      renderMode: widget.autocompletePanelHost != null
          ? AutocompleteRenderMode.inStack
          : AutocompleteRenderMode.overlay,
      panelHost: widget.autocompletePanelHost,
      panelScrollController: widget.autocompletePanelScrollController,
      slashSession: _slashSession,
      onSelectGif: (GifPickerGif gif) {
        _handleGifSelection(FluxerSelectedGif(url: gif.url, autoSend: true));
      },
      onSelectSticker: _handleStickerSelection,
      onSelectMeme: (FavoriteMeme meme) {
        _handleFavoriteMemeSelection(
          FavoriteMemeSelection(meme: meme, autoSend: true),
        );
      },
      child: isMobileLayout(context)
          ? _buildMobileLayout(
              context,
              perms,
              header: mobileHeader,
              maxHeight: mobileMaxHeight,
            )
          : _buildLargeLayout(context, perms),
    );
    final bool panelClosing = ref.watch(composerPanelClosingProvider);
    if (!isMobileLayout(context) || !isPanelOpen || panelClosing) {
      return composerField;
    }
    return ExcludeFocus(child: composerField);
  }

  Widget _buildMobileLayout(
    BuildContext context,
    ChannelMessagePermissions perms, {
    required Widget? header,
    required double maxHeight,
  }) {
    final String channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    ref.watch(
      cloudUploadControllerProvider(
        readAccountUserId(ref),
        channelId,
      ).select((CloudComposerAttachments a) => a.items.length),
    );
    final bool isAttachmentPanelOpen = ref.watch(attachmentPanelProvider);
    final bool plusAvailable =
        _watchCanCreatePoll(channelId, perms) || perms.isAttachEnabled;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    final int maxMessageLength = ref.watch(maxMessageLengthProvider);
    final int premiumMaxLength = ref.watch(premiumMaxMessageLengthProvider);
    final InputDecoration mobileDecoration = _mobileComposerInputDecoration(
      context: context,
      hintText: perms.showsNoSendPermissionHint
          ? l10n.channelNoSendPermissionHint
          : _resolveHintText(),
      enabled: perms.isComposerEnabled,
    );
    return ListenableBuilder(
      listenable: _voiceRecording,
      builder: (BuildContext context, Widget? _) {
        final bool recording = _voiceRecording.isActive;
        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            MobileComposerBar(
              key: const ValueKey<String>('mobile-composer-bar'),
              header: header,
              maxHeight: maxHeight,
              headerMaxHeight: mobileComposerHeaderMaxHeight(
                screenHeight: MediaQuery.sizeOf(context).height,
                topInset: MediaQuery.paddingOf(context).top,
                keyboardHeight: math.max(
                  resolvedKeyboardInsetBottom(context),
                  ref.watch(
                    bottomInputSlotProvider.select(
                      (BottomInputSlotState state) => state.slotHeight,
                    ),
                  ),
                ),
              ),
              child: _voiceComposerMorph(
                recording: recording,
                recordingChild: VoiceMessageRecordingBar(
                  controller: _voiceRecording,
                  actionSize: FluxerButtonSize.compact,
                  rowExtent: MobileComposerLayout.sendExtent,
                  contentPadding: MobileComposerLayout.rowPadding,
                  backgroundShape:
                      VoiceMessageRecordingBar.mobileBackgroundShape(
                        hasHeader: header != null,
                      ),
                  trailing: ComposerSendAndVoiceButton(
                    perms: perms,
                    hasSendable: false,
                    isOverCharacterLimit: false,
                    useHoldToRecord: true,
                    voiceRecording: _voiceRecording,
                    onSend: () => unawaited(_onSendPressed()),
                    onNoSendPermission: _showNoSendPermissionToast,
                  ),
                ),
                idleChild: Padding(
                  padding: MobileComposerLayout.rowPadding,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      _composerSlot(
                        context: context,
                        visible: plusAvailable,
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: MobileComposerLayout.attachGap,
                          ),
                          child: _mobileComposerButtonCell(
                            _composerOpacity(
                              context: context,
                              enabled: plusAvailable,
                              child: MobileComposerIconButton(
                                key: const ValueKey<String>(
                                  'mobile-composer-attach',
                                ),
                                icon: PhosphorIconsBold.plus,
                                turns: isAttachmentPanelOpen
                                    ? MobileComposerLayout.attachOpenTurns
                                    : 0,
                                semanticLabel: isAttachmentPanelOpen
                                    ? l10n.composerCloseAttachmentPanel
                                    : perms.isAttachEnabled
                                    ? l10n.chatAttachmentSourceBrowse
                                    : l10n.composerPlusCreatePoll,
                                onPressed: plusAvailable
                                    ? () => unawaited(_onAttachPressed(context))
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: MobileComposerTextGrowth(
                          child: _buildComposerField(
                            context: context,
                            channelId: channelId,
                            perms: perms,
                            maxMessageLength: maxMessageLength,
                            premiumMaxLength: premiumMaxLength,
                            minLines: 1,
                            maxLines: MobileComposerLayout.maxLines,
                            decoration: mobileDecoration,
                            cursorColor: context.colors.interactiveNormal,
                            fitLinesToHeight: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: MobileComposerLayout.trailingGap),
                      _composerSlot(
                        context: context,
                        visible: perms.isComposerEnabled,
                        alignment: AlignmentDirectional.centerEnd,
                        child: _mobileComposerButtonCell(
                          _buildMobilePickerButton(context, perms),
                        ),
                      ),
                      _composerSlot(
                        context: context,
                        visible: perms.isComposerEnabled,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const SizedBox(
                              width: MobileComposerLayout.trailingGap,
                            ),
                            SizedBox.square(
                              dimension: MobileComposerLayout.sendExtent,
                              child: ListenableBuilder(
                                listenable: _controller,
                                builder: (BuildContext context, Widget? child) {
                                  final String sendableWire =
                                      _sendableWireText();
                                  final bool hasSendable =
                                      composerHasSendableContent(
                                        ref,
                                        channelId,
                                        sendableWire,
                                      ) ||
                                      _slashSession.isActive;
                                  final bool isOverCharacterLimit =
                                      _composerContentLength(sendableWire) >
                                      maxMessageLength;
                                  return ComposerSendAndVoiceButton(
                                    perms: perms,
                                    hasSendable: hasSendable,
                                    isOverCharacterLimit: isOverCharacterLimit,
                                    size: FluxerButtonSize.small,
                                    useHoldToRecord: true,
                                    voiceRecording: _voiceRecording,
                                    onSend: () => unawaited(_onSendPressed()),
                                    onNoSendPermission:
                                        _showNoSendPermissionToast,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (recording && !_voiceRecording.isLocked)
              PositionedDirectional(
                end: 8,
                top: -52,
                child: VoiceMessageLockChip(controller: _voiceRecording),
              ),
          ],
        );
      },
    );
  }

  Widget _mobileComposerButtonCell(Widget child) {
    return SizedBox(
      width: MobileComposerLayout.buttonExtent,
      height: MobileComposerLayout.sendExtent,
      child: Center(child: child),
    );
  }

  void _handleGifSelection(FluxerSelectedGif selection) {
    if (selection.autoSend) {
      _clearSlashSession();
      _controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
      unawaited(
        ref
            .read(chatViewModelProvider.notifier)
            .sendStandaloneMessage(selection.url),
      );
      return;
    }

    _insertGifUrl(selection.url);
    _focusNode.requestFocus();
  }

  void _handleStickerSelection(StickerEntry sticker) {
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    final String channelId = chatState.channelId;
    final bool hasDraft =
        _slashSession.isActive ||
        chatState.editingMessage != null ||
        hasVisibleContent(_sendableWireText());
    final bool hasAttachments = ref
        .read(cloudUploadControllerProvider(readAccountUserId(ref), channelId))
        .items
        .isNotEmpty;
    if (hasDraft || hasAttachments) {
      ref
          .read(pendingComposerStickerProvider.notifier)
          .stage(channelId, sticker);
    } else {
      ref.read(pendingComposerStickerProvider.notifier).clear(channelId);
      unawaited(
        ref.read(chatViewModelProvider.notifier).sendStickerMessage(sticker),
      );
    }
    ref.read(expressionPanelProvider.notifier).close();
    _focusNode.requestFocus();
  }

  void _handleFavoriteMemeSelection(FavoriteMemeSelection selection) {
    unawaited(_processFavoriteMemeSelection(selection));
  }

  Future<void> _processFavoriteMemeSelection(
    FavoriteMemeSelection selection,
  ) async {
    final meme = selection.meme;
    if (selection.autoSend) {
      _clearSlashSession();
      _controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
    }
    if (!selection.autoSend) {
      _insertGifUrl(meme.shareUrl);
      _focusNode.requestFocus();
      return;
    }

    final perms = await _currentPermissions();
    if (_hasProviderShareUrl(meme)) {
      await ref
          .read(chatViewModelProvider.notifier)
          .sendStandaloneMessage(meme.shareUrl);
    } else if (perms.canShowAttachControls && perms.canShowEmbedControls) {
      await ref
          .read(chatViewModelProvider.notifier)
          .sendFavoriteMemeMessage(meme);
    } else {
      _insertGifUrl(meme.url);
    }

    ref.read(expressionPanelProvider.notifier).close();
    _focusNode.requestFocus();
  }

  bool _hasProviderShareUrl(FavoriteMeme meme) =>
      (meme.klipySlug?.trim().isNotEmpty ?? false) ||
      (meme.tenorSlugId?.trim().isNotEmpty ?? false);

  Future<ChannelMessagePermissions> _currentPermissions() async {
    final channelId = ref.read(
      chatViewModelProvider.select((state) => state.channelId),
    );
    return readChannelMessagePermissionsForComposer(ref, channelId);
  }

  void _insertGifUrl(String url) {
    final text = _controller.text;
    final selection = _controller.selection;
    final start = selection.isValid
        ? _clampOffset(selection.start, text.length)
        : text.length;
    final end = selection.isValid
        ? _clampOffset(selection.end, text.length)
        : text.length;
    final selectionStart = start < end ? start : end;
    final selectionEnd = start < end ? end : start;
    final needsLeadingSpace =
        selectionStart > 0 &&
        !_isWhitespace(text.substring(selectionStart - 1, selectionStart));
    final needsTrailingSpace =
        selectionEnd >= text.length ||
        !_isWhitespace(text.substring(selectionEnd, selectionEnd + 1));
    final insertText =
        '${needsLeadingSpace ? ' ' : ''}$url'
        '${needsTrailingSpace ? ' ' : ''}';
    final newText = text.replaceRange(selectionStart, selectionEnd, insertText);
    _controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: selectionStart + insertText.length,
      ),
    );
  }

  bool _isWhitespace(String text) => text.trim().isEmpty;

  int _clampOffset(int value, int max) {
    if (value < 0) {
      return 0;
    }
    if (value > max) {
      return max;
    }
    return value;
  }

  void _insertEmoji(String name, String surrogates) {
    _controller.insertEmoji(name, surrogates);
    scheduleComposerScrollToEnd(
      _composerScrollController,
      isMounted: () => mounted,
    );
  }

  void _clearSlashSession() {
    if (_slashSession.isActive) {
      _slashSession.clear();
    }
  }

  void _showNoSendPermissionToast() {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.channelNoSendPermissionHint,
            variant: FluxerToastVariant.warning,
          ),
        );
  }

  void _showOverCharacterLimitToast() =>
      showComposerTooLongToast(ref, FluxerLocalizations.of(context));

  Future<void> _onSendPressed() async {
    final String channelId = ref.read(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final String rawWireText = _slashSession.isActive
        ? _slashSession.toWireText()
        : _controller.toAcceptedWireText();
    final String wireText = _slashSession.isActive
        ? rawWireText
        : _sendableWireText();
    if (_slashSession.isActive && !_slashSession.isSubmitValid) {
      _slashSession.markRequiredError();
      return;
    }
    if (!_slashSession.isActive &&
        wireTextLostContentAfterSanitize(
          rawWireText: rawWireText,
          sanitizedWireText: wireText,
        )) {
      _showCorruptedCustomEmojiToast();
      return;
    }
    if (!composerHasSendableContent(ref, channelId, wireText)) {
      return;
    }
    if (_isOverCharacterLimit(ref)) {
      _showOverCharacterLimitToast();
      return;
    }
    final ChatViewModel vm = ref.read(chatViewModelProvider.notifier);
    final bool isEditing = ref.read(
      chatViewModelProvider.select((s) => s.editingMessage != null),
    );
    if (isEditing) {
      FluxerHaptics.send();
      _resetComposerInputAfterSend();
      unawaited(vm.sendMessage(text: wireText.trim()));
      return;
    }

    final ComposerCommand command = parseComposerCommand(wireText);

    if (composerCommandDispatchKind(command) ==
        ComposerCommandDispatch.blocked) {
      return;
    }

    if (command is ComposerReactionShorthand) {
      if (await _tryReactionShorthand(channelId, command) || !mounted) {
        return;
      }
    }

    if (command is! ComposerReplaceCommand) {
      final Duration? slowmodeRemaining = _activeSlowmodeRemainingForSend(
        channelId,
      );
      if (slowmodeRemaining != null) {
        ref.read(slowmodeIndicatorShakeProvider.notifier).requestShake();
        ref
            .read(slowmodeRateLimitedAlertProvider.notifier)
            .show(slowmodeRemaining);
        return;
      }
    }

    if (command is ComposerReplaceCommand) {
      _clearSlashSession();
      _controller.clear();
      vm.updateMessageText('');
      await vm.applyComposerReplace(
        source: command.source,
        replacement: command.replacement,
        global: command.global,
      );
      return;
    }

    if (composerCommandDispatchKind(command) ==
        ComposerCommandDispatch.executed) {
      FluxerHaptics.send();
      _clearSlashSession();
      _controller.clear();
      vm.updateMessageText('');
      final String? guildId = ref.read(contextualGuildIdProvider);
      await executeComposerSideEffect(
        ref: ref,
        command: command,
        channelId: channelId,
        guildId: guildId,
        l10n: FluxerLocalizations.of(context),
      );
      return;
    }

    final _CustomEmojiSendContext emojiContext = _readCustomEmojiSendContext(
      channelId,
    );
    final String innerContent = switch (command) {
      ComposerMeCommand(:final content) => content,
      ComposerSpoilerCommand(:final content) => content,
      ComposerTtsCommand(:final content) => content,
      ComposerContentSend(:final content) => content,
      ComposerReactionShorthand() => wireText,
      ComposerReplaceCommand() => wireText,
      ComposerNickCommand() ||
      ComposerKickCommand() ||
      ComposerBanCommand() ||
      ComposerMsgCommand() ||
      ComposerMediaSearchCommand() => wireText,
    };
    final String resolved = resolveTypedCustomEmojiShortcodes(
      innerContent,
      emojiContext.lookupMarkdown,
    );
    final String baseContent = switch (command) {
      ComposerMeCommand() => wrapMe(resolved),
      ComposerSpoilerCommand() => wrapSpoiler(resolved),
      ComposerTtsCommand() => resolved,
      ComposerContentSend() => resolved,
      ComposerReactionShorthand() => resolved,
      ComposerReplaceCommand() => resolved,
      ComposerNickCommand() ||
      ComposerKickCommand() ||
      ComposerBanCommand() ||
      ComposerMsgCommand() ||
      ComposerMediaSearchCommand() => resolved,
    };
    final bool tts =
        command is ComposerTtsCommand &&
        ref.read(appearancePreferencesProvider).enableTtsCommand;

    if (emojiContext.blocksContent(baseContent)) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: l10n.composerEmojiUnavailable,
              variant: FluxerToastVariant.warning,
            ),
          );
      return;
    }
    FluxerHaptics.send();
    final bool proceed = await _confirmMentionsIfNeeded(channelId, baseContent);
    if (!proceed) {
      return;
    }

    final StickerEntry? pendingSticker = ref
        .read(pendingComposerStickerProvider.notifier)
        .take(channelId);
    _resetComposerInputAfterSend();
    unawaited(
      vm.sendMessage(
        text: baseContent.trim(),
        tts: tts,
        stickerIds: <String>[?pendingSticker?.id],
      ),
    );
  }

  Future<bool> _tryReactionShorthand(
    String channelId,
    ComposerReactionShorthand command,
  ) async {
    if (ref
        .read(cloudUploadControllerProvider(readAccountUserId(ref), channelId))
        .items
        .isNotEmpty) {
      return false;
    }
    final _CustomEmojiSendContext emojiContext = _readCustomEmojiSendContext(
      channelId,
    );
    final ReactionShorthandEmoji? reaction = resolveReactionShorthand(
      command.token,
      unicodeByName: EmojiRegistry.resolveSync,
      unicodeBySurrogates: (String surrogates) =>
          EmojiRegistry.entryBySurrogates(surrogates) == null
          ? null
          : surrogates,
      customEmojiMarkdown: emojiContext.lookupMarkdown,
    );
    if (reaction == null) {
      return false;
    }
    final bool reacted = await ref
        .read(chatViewModelProvider.notifier)
        .reactWithShorthand(reaction);
    if (!reacted || !mounted) {
      return reacted;
    }
    _clearSlashSession();
    _controller.clear();
    ref.read(chatViewModelProvider.notifier).updateMessageText('');
    return true;
  }

  _CustomEmojiSendContext _readCustomEmojiSendContext(String channelId) {
    final List<GuildEmojiEntry> allEmojis =
        ref.read(allGuildEmojisForPickerProvider).value ?? const [];
    if (allEmojis.isEmpty) {
      return const _CustomEmojiSendContext.empty();
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    final bool isDirectChat =
        isPersonalNotesChannelRoute(
          channelId: channelId,
          currentUserId: currentUserId,
        ) ||
        findDmById(ref.read(dmViewModelProvider).conversations, channelId) !=
            null;
    final bool hasGlobalEmojiAccess =
        ref.read(
          instanceFeatureEnabledProvider(LimitKeys.featureGlobalExpressions),
        ) &&
        readChannelMessagePermissionsForComposer(
          ref,
          channelId,
        ).canUseExternalEmojis;
    final String? activeGuildId = ref.read(contextualGuildIdProvider);
    final Map<String, String> displayNames = buildCustomEmojiDisplayNames(
      emojis: allEmojis,
      guildIds: [
        for (final Guild guild in ref.read(guildListViewModelProvider).guilds)
          guild.id,
      ],
      activeGuildId: activeGuildId,
      reservedNamesLower: EmojiRegistry.reservedNamesLower,
    );
    final Map<String, String> markdownByName = <String, String>{};
    final Set<String> knownIds = <String>{};
    final Set<String> usableIds = <String>{};
    for (final GuildEmojiEntry emoji in allEmojis) {
      knownIds.add(emoji.id);
      if (composerCanUseGuildEmoji(
        emoji: emoji,
        hasGlobalEmojiAccess: hasGlobalEmojiAccess,
        isDirectChat: isDirectChat,
        activeGuildId: activeGuildId,
      )) {
        usableIds.add(emoji.id);
        markdownByName.putIfAbsent(
          customEmojiDisplayName(emoji, displayNames).toLowerCase(),
          () => emoji.markdown,
        );
      }
    }
    return _CustomEmojiSendContext(
      markdownByName: markdownByName,
      knownIds: knownIds,
      usableIds: usableIds,
    );
  }

  Future<bool> _confirmMentionsIfNeeded(
    String channelId,
    String content,
  ) async {
    final String? guildId = ref.read(contextualGuildIdProvider);
    if (guildId == null || guildId.isEmpty) {
      return true;
    }
    Guild? guild;
    for (final Guild candidate in ref.read(guildListViewModelProvider).guilds) {
      if (candidate.id == guildId) {
        guild = candidate;
        break;
      }
    }
    if (guild == null) {
      return true;
    }
    final bool mentionsEveryone = content.contains('@everyone');
    final bool mentionsHere = content.contains('@here');
    if (!mentionsEveryone &&
        !mentionsHere &&
        !kRoleMentionWirePattern.hasMatch(content)) {
      return true;
    }
    final int bits = await readEffectiveGuildChannelPermissionBits(
      container: ref.container,
      channelId: channelId,
    );
    final bool canMentionEveryone = hasPermission(
      bits,
      PermissionBits.mentionEveryone,
    );
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final List<db.Member> members = await database.memberDao.getMembers(
      guildId,
    );
    final List<db.Role> roles = await database.roleDao.getRoles(guildId);
    final Map<String, db.Role> roleById = <String, db.Role>{
      for (final db.Role role in roles) role.id: role,
    };
    final LargeRoleMentionImpact? roleImpact = largestLargeRoleMentionImpact(
      members: members,
      roleById: roleById,
      guildId: guildId,
      content: content,
      canMentionEveryone: canMentionEveryone,
    );
    if (!mentionsEveryone && !mentionsHere && roleImpact == null) {
      return true;
    }
    if (mentionsEveryone || mentionsHere) {
      try {
        ref
            .read(gatewayConnectionProvider)
            .requestChannelMemberCounts(
              guildId: guildId,
              channelIds: <String>[channelId],
            );
      } on Object {
        // Fall back to stored guild counts.
      }
    }
    if (!mounted) {
      return false;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ChannelMemberCounts? liveCounts = ref
        .read(channelMemberCountCacheProvider.notifier)
        .getCounts(guildId, channelId);
    final int memberCount = liveCounts?.memberCount ?? guild.memberCount;
    final int onlineCount = liveCounts?.onlineCount ?? guild.onlineCount;
    String? description;
    if (canMentionEveryone &&
        mentionsEveryone &&
        memberCount > kMentionConfirmThreshold) {
      description = l10n.mentionConfirmEveryoneBody(memberCount);
    } else if (canMentionEveryone &&
        mentionsHere &&
        onlineCount > kMentionConfirmThreshold) {
      description = l10n.mentionConfirmHereBody(onlineCount);
    } else if (roleImpact != null) {
      description = l10n.mentionConfirmRoleBody(
        roleImpact.memberCount,
        roleImpact.roleName,
      );
    }
    if (description == null) {
      return true;
    }
    final bool? confirmed = isMobileLayout(context)
        ? await FluxerConfirmSheet.show(
            context,
            title: l10n.mentionConfirmTitle,
            description: description,
            confirmLabel: l10n.mentionConfirmButton,
            isDanger: true,
            onConfirm: () {},
          )
        : await FluxerConfirmModal.show(
            context,
            title: l10n.mentionConfirmTitle,
            description: description,
            confirmLabel: l10n.mentionConfirmButton,
            isDanger: true,
            onConfirm: () {},
          );
    return confirmed ?? false;
  }

  void _closeComposerPanelsAndFocusComposer() {
    _keyboardSession.closePanelsAndFocusComposer();
  }

  void _prepareComposerPanelFromKeyboard() {
    _keyboardSession.preparePanelFromKeyboard();
  }

  bool _watchCanCreatePoll(String channelId, ChannelMessagePermissions perms) {
    final bool canCreatePoll = ref.watch(canCreatePollProvider(channelId));
    return canCreatePoll && perms.isComposerEnabled;
  }

  Future<void> _onAttachPressed(BuildContext context) async {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final bool usesInlinePanel = usesInlineAttachmentPanel(
      isNativeMobileOs: isFluxerNativeMobileOs,
      isMobileLayout: isMobileLayout(context),
    );
    if ((usesInlinePanel || isTouchPrimaryInput(ref)) &&
        !readChannelMessagePermissionsForComposer(
          ref,
          channelId,
        ).isAttachEnabled) {
      await showCreatePollSheet(context, ref, channelId: channelId);
      return;
    }
    if (usesInlinePanel) {
      if (ref.read(attachmentPanelProvider)) {
        _closeComposerPanelsAndFocusComposer();
        return;
      }
      _prepareComposerPanelFromKeyboard();
      ref.read(expressionPanelProvider.notifier).close();
      ref.read(attachmentPanelProvider.notifier).open();
      FocusScope.of(context).unfocus();
      return;
    }
    ref.read(attachmentPanelProvider.notifier).close();
    if (!isTouchPrimaryInput(ref)) {
      await _showDesktopPlusMenu(context);
      return;
    }
    final ComposerAttachSource? source = await showComposerAttachSourceMenu(
      context,
      canCreatePoll: ref.read(canCreatePollProvider(channelId)),
    );
    if (source == null || !mounted) {
      return;
    }
    await _pickAttachments(source: source);
  }

  Future<void> _showDesktopPlusMenu(BuildContext anchorContext) async {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final ChannelMessagePermissions perms =
        readChannelMessagePermissionsForComposer(ref, channelId);
    final String wireText = _slashSession.isActive ? '' : _sendableWireText();
    final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
    final bool canCreateThread =
        channel != null &&
        canStartThreadIn(
          channel,
          ref.read(parentThreadActorProvider(channel.guildId, channel.id)),
        );
    final bool canSendGift = ref.read(premiumGiftBillingNavVisibleProvider);
    final KeybindMenuShortcut? voiceShortcut = watchKeybindMenuShortcuts(
      ref,
    )[KeybindAction.chatSendVoiceMessage];
    await showComposerPlusMenu(
      anchorContext,
      actions: ComposerPlusMenuActions(
        canSendMessages: perms.isComposerEnabled,
        canAttachFiles: perms.isAttachEnabled,
        voiceMessageShortcut: voiceShortcut?.label,
        onUploadFile: () =>
            unawaited(_pickAttachments(source: ComposerAttachSource.files)),
        onUploadAsFile: hasVisibleContent(wireText)
            ? () => unawaited(_uploadMessageAsFile(channelId, wireText))
            : null,
        onCreateThread: canCreateThread
            ? () => unawaited(
                showCreateThreadSheet(context, ref, parent: channel),
              )
            : null,
        onCreatePoll: ref.read(canCreatePollProvider(channelId))
            ? () => unawaited(
                showCreatePollSheet(context, ref, channelId: channelId),
              )
            : null,
        onSendGift: canSendGift
            ? () => unawaited(openChatGift(context, ref, channelId))
            : null,
        onSendVoiceMessage: perms.isVoiceEnabled
            ? () => unawaited(
                _voiceRecording.startLocked(
                  context: context,
                  channelId: channelId,
                ),
              )
            : null,
      ),
    );
  }

  void _startVoiceMessageFromKeybind() {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final ChannelMessagePermissions perms =
        readChannelMessagePermissionsForComposer(ref, channelId);
    if (!perms.isVoiceEnabled) {
      return;
    }
    unawaited(
      _voiceRecording.startLocked(context: context, channelId: channelId),
    );
  }

  Future<void> _uploadMessageAsFile(String channelId, String wireText) async {
    final FileUploadValidationResult result = await addPastedTextAsAttachment(
      ref: ref,
      channelId: channelId,
      text: wireText,
    );
    if (!mounted) {
      return;
    }
    if (!result.isValid) {
      _toastUploadValidation(result);
      return;
    }
    _controller.clear();
    ref.read(chatViewModelProvider.notifier).updateMessageText('');
    _focusNode.requestFocus();
  }

  void _focusComposerAfterReplyOrEdit({required bool forEdit}) {
    if (isComposerPanelOpen(
      expressionPanelOpen: ref.read(expressionPanelProvider),
      attachmentPanelOpen: ref.read(attachmentPanelProvider),
    )) {
      _closeComposerPanelsAndFocusComposer();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) {
        return;
      }
      if (forEdit) {
        await _textSession.applyWireTextForEdit(
          stripPrivateUseCharacters(
            ref.read(chatViewModelProvider).messageText,
          ),
        );
      } else {
        _controller.selection = TextSelection.collapsed(
          offset: _controller.text.length,
        );
      }
      scheduleComposerScrollToEnd(
        _composerScrollController,
        isMounted: () => mounted,
      );
      if (!_focusNode.hasFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  Widget _buildMobilePickerButton(
    BuildContext context,
    ChannelMessagePermissions perms,
  ) {
    final bool isPanelOpen = ref.watch(expressionPanelProvider);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    return _composerOpacity(
      context: context,
      enabled: perms.isComposerEnabled,
      child: MobileComposerIconButton(
        key: const ValueKey<String>('mobile-composer-emoji'),
        icon: isPanelOpen
            ? PhosphorIconsFill.keyboard
            : PhosphorIconsFill.smiley,
        semanticLabel: isPanelOpen
            ? l10n.composerShowKeyboard
            : l10n.composerOpenExpressionPicker,
        onPressed: !perms.isComposerEnabled
            ? null
            : () {
                if (isPanelOpen) {
                  _closeComposerPanelsAndFocusComposer();
                } else {
                  _prepareComposerPanelFromKeyboard();
                  ref.read(attachmentPanelProvider.notifier).close();
                  ref.read(expressionPanelProvider.notifier).open();
                  FocusScope.of(context).unfocus();
                }
              },
      ),
    );
  }

  Future<void> _addPickedFiles(List<ComposerUploadFile> files) async {
    final String channelId = ref.read(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final CloudUploadController notifier = ref.read(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
    );
    final FileUploadValidationResult result = await notifier.addFiles(files);
    if (mounted) {
      _toastUploadValidation(result);
    }
  }

  Future<void> _pickAttachments({required ComposerAttachSource source}) async {
    switch (source) {
      case ComposerAttachSource.gallery:
        final String channelId = ref.read(chatViewModelProvider).channelId;
        final GallerySelectionChange change = await pickNativeGallerySelection(
          attachments: ref
              .read(
                cloudUploadControllerProvider(
                  readAccountUserId(ref),
                  channelId,
                ),
              )
              .items,
        );
        final FileUploadValidationResult result = await ref
            .read(
              cloudUploadControllerProvider(
                readAccountUserId(ref),
                channelId,
              ).notifier,
            )
            .applyGallerySelection(change);
        if (mounted) {
          _toastUploadValidation(result);
        }
      case ComposerAttachSource.files:
        await _addPickedFiles(await pickNativeFileUploads());
      case ComposerAttachSource.poll:
        await showCreatePollSheet(
          context,
          ref,
          channelId: ref.read(chatViewModelProvider).channelId,
        );
    }
  }

  void _toastUploadValidation(FileUploadValidationResult result) {
    if (!mounted) {
      return;
    }
    final FileUploadValidationCopy? copy = fileUploadValidationCopy(
      FluxerLocalizations.of(context),
      result,
      maxAttachments: kMaxAttachmentsPerMessage,
      maxFileBytes: ref.read(maxAttachmentFileBytesProvider),
    );
    if (copy == null) {
      return;
    }
    unawaited(showErrorDialog(context, title: copy.title, body: copy.body));
  }
}
