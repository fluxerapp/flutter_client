import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable, mapEquals;
import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/local_day_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/semantics_enabled_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/inline_message_edit.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_media_menu_target.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/message_translation.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/crosspost_community_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/message_reactions_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/publish_message_sheets.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_list_renderer.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_audio.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_gift.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_invite.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_link.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_rich.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_theme.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_video.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/spoiler_wrap.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/menu_target/message_media_menu_region.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_bottom_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/message_actions/message_context_menu.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/quick_reaction_loader.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/quick_reaction_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/swipe_to_open_channel_details.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/swipe_to_reply.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/author_context_menu.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/author_tap_target.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/message_author_name.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/crosspost_publish_nudge.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/double_tap_exemption.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/forward_indicator.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/forwarded_message_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/inline_edit/message_editor.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/long_press_highlight.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_action_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_row_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/selection/message_list_selection_area.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/sticker_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/timestamp/timestamp_tooltip.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/translation_indicator.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/details_drawer_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_spoiler_sync_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/inline_message_edit_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/spoiler_reveal_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/translation_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/utils/attachments/uploading_attachment_utils.dart';
import 'package:fluxer_app/features/chat/utils/channel_details_handheld.dart';
import 'package:fluxer_app/features/chat/utils/embeds/embed_render_utils.dart';
import 'package:fluxer_app/features/chat/utils/embeds/gallery_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/features/chat/utils/messages/action_permissions.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/chat/utils/messages/double_tap_reaction.dart';
import 'package:fluxer_app/features/chat/utils/messages/spoiler_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/system_message_text.dart';
import 'package:fluxer_app/features/chat/utils/messages/timestamp_format.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/forum/domain/forum_channel.dart';
import 'package:fluxer_app/features/guilds/providers/role_providers.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/presentation/widgets/role_icon.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/message_ui_preferences_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/create_thread_sheet.dart';
import 'package:fluxer_app/features/threads/presentation/thread_messages.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/providers/member_icon_role_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_app/shared/utils/input_modality.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_markdown/fluxer_markdown.dart';

const _kMentionColor = Color.from(
  alpha: 1,
  red: 234 / 255,
  green: 197 / 255,
  blue: 50 / 255,
);

const _kJumpHighlightBg = Color.fromRGBO(59, 130, 246, 0.1);

const double _kMentionHoverOverlayAlpha = (0.14 - 0.1) / (1 - 0.1);

const double _kMessageActionBarOffset = 48;

const _kJumpHighlightBarWidth = 2.0;
const _kJumpHighlightFadeCurve = Cubic(0.32, 0.72, 0, 1);
const _kJumpHighlightFadeDuration = Duration(milliseconds: 320);

const _kReplyRowHeight = 18.0;

const _kReplyBottomGap = 4.0;

const _kCompactReplyBottomGap = 1.0;

const double _kReplySpineAvatarCenter = 21;

const double _kReplySpineMixWeight = 0.82;

const double _kMessageSendingOpacity = 0.5;

const double _kHeaderTimestampGap = 2.4;

const double _kHeaderTimestampOpacity = 0.6;

const double _kReplySpineTerminalGap = 3;

@immutable
class MessageRenderSettings {
  const MessageRenderSettings({
    required this.activeGuildId,
    required this.renderEmbeds,
    required this.renderReactions,
    required this.inlineAttachmentMedia,
    required this.renderSpoilers,
    required this.revealSpoilers,
    required this.chatPreferences,
    required this.messageGroupSpacing,
    this.messageDisplayCompact = false,
    this.showUserAvatarsInCompactMode = false,
    this.markdown = MessageMarkdownSettings.defaults,
  });

  final String? activeGuildId;
  final bool renderEmbeds;
  final bool renderReactions;
  final bool inlineAttachmentMedia;
  final RenderSpoilers renderSpoilers;
  final bool revealSpoilers;
  final ChatPreferencesState chatPreferences;
  final double messageGroupSpacing;
  final bool messageDisplayCompact;
  final bool showUserAvatarsInCompactMode;
  final MessageMarkdownSettings markdown;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MessageRenderSettings &&
          runtimeType == other.runtimeType &&
          activeGuildId == other.activeGuildId &&
          renderEmbeds == other.renderEmbeds &&
          renderReactions == other.renderReactions &&
          inlineAttachmentMedia == other.inlineAttachmentMedia &&
          renderSpoilers == other.renderSpoilers &&
          revealSpoilers == other.revealSpoilers &&
          chatPreferences == other.chatPreferences &&
          messageGroupSpacing == other.messageGroupSpacing &&
          messageDisplayCompact == other.messageDisplayCompact &&
          showUserAvatarsInCompactMode == other.showUserAvatarsInCompactMode &&
          markdown == other.markdown;

  @override
  int get hashCode => Object.hash(
    activeGuildId,
    renderEmbeds,
    renderReactions,
    inlineAttachmentMedia,
    renderSpoilers,
    revealSpoilers,
    chatPreferences,
    messageGroupSpacing,
    messageDisplayCompact,
    showUserAvatarsInCompactMode,
    markdown,
  );
}

class MessageItem extends ConsumerStatefulWidget {
  final Message message;
  final bool isGrouped;
  final String? currentUserId;
  final VoidCallback? onReply;
  final VoidCallback? onForward;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final FluxerSelectCallback? onDeleteSelect;
  final VoidCallback? onRemoveAllReactions;
  final bool canDelete;
  final bool canAddReactions;
  final bool canPinMessage;
  final bool canManageMessages;
  final bool canSendMessages;
  final bool isDmChannel;
  final VoidCallback? onRetry;
  final VoidCallback? onDeleteFailed;
  final VoidCallback? onDismissClientSystem;
  final VoidCallback? onMarkAsUnread;
  final VoidCallback? onReport;
  final ReactionToggleCallback? onReaction;
  final ValueChanged<Attachment>? onDeleteAttachment;
  final ValueChanged<Attachment>? onEditAttachmentAltText;
  final bool inboxPreviewMode;
  final bool allowAuthorProfileInPreview;
  final bool hideMentionHighlight;
  final bool previewContentOnly;
  final TextStyle? previewTextStyle;
  final bool isJumpHighlighted;
  final bool isSendDisabled;

  final bool swipeToReplyEnabled;

  final String? previewRoleGuildId;

  final bool isPreviewing;

  final MessageRenderSettings? renderSettings;

  const MessageItem({
    required this.message,
    this.isGrouped = false,
    this.currentUserId,
    this.onReply,
    this.onForward,
    this.onEdit,
    this.onDelete,
    this.onDeleteSelect,
    this.onRemoveAllReactions,
    this.canDelete = false,
    this.canAddReactions = true,
    this.canPinMessage = false,
    this.canManageMessages = false,
    this.canSendMessages = true,
    this.isDmChannel = false,
    this.isSendDisabled = false,
    this.onRetry,
    this.onDeleteFailed,
    this.onDismissClientSystem,
    this.onMarkAsUnread,
    this.onReport,
    this.onReaction,
    this.onDeleteAttachment,
    this.onEditAttachmentAltText,
    this.inboxPreviewMode = false,
    this.allowAuthorProfileInPreview = false,
    this.hideMentionHighlight = false,
    this.previewContentOnly = false,
    this.previewTextStyle,
    this.isJumpHighlighted = false,
    this.swipeToReplyEnabled = true,
    this.previewRoleGuildId,
    this.isPreviewing = false,
    this.renderSettings,
    super.key,
  });

  @override
  ConsumerState<MessageItem> createState() => _MessageItemState();
}

class _MessageItemState extends ConsumerState<MessageItem> {
  final _hovered = ValueNotifier<bool>(false);
  final _pressHighlight = ValueNotifier<bool>(false);
  final _reactionPickerKey = GlobalKey<FluxerEmojiPickerPopoutState>();
  final _reactionPickerOpen = ValueNotifier<bool>(false);
  final _actionBarHovered = ValueNotifier<bool>(false);
  final _moreMenuOpen = ValueNotifier<bool>(false);
  final _shiftHeld = ValueNotifier<bool>(false);
  final _contextMenuOpen = ValueNotifier<bool>(false);
  final _keyboardFocused = ValueNotifier<bool>(false);
  final _hoverAllowed = ValueNotifier<bool>(true);
  ValueListenable<bool>? _hoverGate;
  bool _pendingKeyboardFocused = false;
  Offset? _altClickOrigin;
  final LayerLink _actionBarLink = LayerLink();
  final OverlayPortalController _actionBarPortal = OverlayPortalController();
  bool _listeningForShift = false;
  final MessageDoubleTapExemption _doubleTapExemption =
      MessageDoubleTapExemption();
  bool _animateJumpHighlight = false;

  Message? _semanticLabelMessage;
  MessageSemanticsInput? _semanticLabelInput;
  FluxerLocalizations? _semanticLabelL10n;
  bool _semanticLabelSending = false;
  bool _semanticLabelFailed = false;
  bool _semanticLabelRevealSpoilers = false;
  bool _spokenSpoilersRevealed = false;
  String? _semanticLabel;
  Message? _semanticActionsMessage;
  Object? _semanticActionsKey;
  Map<CustomSemanticsAction, VoidCallback>? _semanticActions;

  FluxerSpoilerSyncController get _spoilerSyncController =>
      ref.watch(channelSpoilerSyncProvider(widget.message.channelId));

  late final Listenable _hoverState = Listenable.merge([
    _hovered,
    _reactionPickerOpen,
    _actionBarHovered,
    _moreMenuOpen,
    _contextMenuOpen,
    _keyboardFocused,
    _hoverAllowed,
  ]);

  late final Listenable _actionBarContentState = Listenable.merge([
    _shiftHeld,
    _reactionPickerOpen,
    _moreMenuOpen,
  ]);

  bool get _pointerEngaged =>
      (_hoverAllowed.value && (_hovered.value || _actionBarHovered.value)) ||
      _moreMenuOpen.value;

  bool get _actionBarActive =>
      _pointerEngaged ||
      _reactionPickerOpen.value ||
      (_hoverAllowed.value && _keyboardFocused.value);

  bool get _rowHoverActive =>
      _pointerEngaged ||
      _contextMenuOpen.value ||
      (_hoverAllowed.value && _keyboardFocused.value);

  void _syncKeyboardFocused(bool focused) {
    if (_pendingKeyboardFocused == focused) {
      return;
    }
    _pendingKeyboardFocused = focused;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _keyboardFocused.value = _pendingKeyboardFocused;
      }
    });
  }

  void _handleAltPointerDown(PointerDownEvent event) {
    _altClickOrigin =
        event.kind == PointerDeviceKind.mouse &&
            event.buttons == kPrimaryMouseButton &&
            HardwareKeyboard.instance.isAltPressed
        ? event.position
        : null;
  }

  void _handleAltPointerUp(PointerUpEvent event) {
    final Offset? origin = _altClickOrigin;
    _altClickOrigin = null;
    if (origin == null ||
        (event.position - origin).distance > kTouchSlop ||
        !HardwareKeyboard.instance.isAltPressed) {
      return;
    }
    widget.onMarkAsUnread?.call();
  }

  void _setAuthorMenuOpen(bool open) {
    if (!mounted) {
      return;
    }
    _contextMenuOpen.value = open;
    if (!open) {
      _hovered.value = false;
    }
  }

  MessageAuthorMenuTarget? _authorMenuTarget(Message msg) {
    if (widget.inboxPreviewMode ||
        msg.isSystemMessage ||
        msg.isCrosspostCopy ||
        msg.authorId.isEmpty) {
      return null;
    }
    return MessageAuthorMenuTarget(
      userId: msg.authorId,
      channelId: msg.channelId,
      guildId: _guildIdForMessageActions(),
      webhookId: msg.isWebhookMessage ? msg.webhookId : null,
      message: msg,
    );
  }

  @override
  void initState() {
    super.initState();
    _hoverState.addListener(_syncActionBarPortal);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hoverGate == null) {
      final ValueListenable<bool> gate = windowHoverControlsOf(context);
      _hoverGate = gate..addListener(_syncHoverAllowed);
      _hoverAllowed.value = gate.value;
    }
  }

  void _syncHoverAllowed() {
    final ValueListenable<bool>? gate = _hoverGate;
    if (gate != null && mounted) {
      _hoverAllowed.value = gate.value;
    }
  }

  void _syncActionBarPortal() {
    if (!mounted) {
      return;
    }
    final bool active = _actionBarActive;
    if (active && !_actionBarPortal.isShowing) {
      _actionBarPortal.show();
    } else if (!active && _actionBarPortal.isShowing) {
      _actionBarPortal.hide();
    }
    _setShiftListening(active);
  }

  void _setShiftListening(bool listen) {
    if (listen == _listeningForShift) {
      return;
    }
    _listeningForShift = listen;
    if (listen) {
      _shiftHeld.value = HardwareKeyboard.instance.isShiftPressed;
      HardwareKeyboard.instance.addHandler(_handleShiftKey);
    } else {
      HardwareKeyboard.instance.removeHandler(_handleShiftKey);
      _shiftHeld.value = false;
    }
  }

  bool _handleShiftKey(KeyEvent event) {
    _shiftHeld.value = HardwareKeyboard.instance.isShiftPressed;
    return false;
  }

  @override
  void didUpdateWidget(MessageItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isJumpHighlighted != widget.isJumpHighlighted) {
      _animateJumpHighlight = true;
    }
    if (oldWidget.message.displayedContent != widget.message.displayedContent) {
      _spokenSpoilersRevealed = false;
    }
  }

  @override
  void dispose() {
    _hoverState.removeListener(_syncActionBarPortal);
    _hoverGate?.removeListener(_syncHoverAllowed);
    if (_listeningForShift) {
      HardwareKeyboard.instance.removeHandler(_handleShiftKey);
    }
    _hovered.dispose();
    _pressHighlight.dispose();
    _reactionPickerOpen.dispose();
    _actionBarHovered.dispose();
    _moreMenuOpen.dispose();
    _shiftHeld.dispose();
    _contextMenuOpen.dispose();
    _keyboardFocused.dispose();
    _hoverAllowed.dispose();
    super.dispose();
  }

  void _addReactionFromPicker(FluxerSelectedEmoji emoji) {
    final onReaction = widget.onReaction;
    if (onReaction != null) {
      dispatchSelectedEmojiReaction(emoji, onReaction);
    }
  }

  void _openReactionPickerSheet(BuildContext context, {String? channelId}) {
    unawaited(
      openReactionPickerSheet(
        context,
        channelId: channelId,
        onEmojiSelected: _addReactionFromPicker,
      ),
    );
  }

  List<Widget> _authorTags(BuildContext context, Message msg) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<Widget> tags = <Widget>[];
    if (msg.isCrosspostCopy) {
      tags.add(FluxerUserTag(isSystem: false, label: l10n.userTagCommunity));
    } else if (messageAuthorShowsUserTag(
      authorIsBot: msg.authorIsBot,
      authorIsSystem: msg.authorIsSystem,
    )) {
      tags.add(
        FluxerUserTag(
          isSystem: messageAuthorUserTagIsSystem(
            authorIsSystem: msg.authorIsSystem,
          ),
        ),
      );
    }
    final ({String? parentId, String? ownerId})? thread = ref.watch(
      channelByIdProvider(msg.channelId).select((AsyncValue<Channel?> value) {
        final Channel? channel = value.value;
        return channel != null && channel.isThread
            ? (parentId: channel.parentId, ownerId: channel.ownerId)
            : null;
      }),
    );
    final String? parentId = thread?.parentId;
    if (parentId != null &&
        isForumPostOwner(
          threadOwnerId: thread?.ownerId,
          parentIsThreadOnly: ref.watch(
            channelByIdProvider(parentId).select(
              (AsyncValue<Channel?> value) =>
                  value.value?.isThreadOnly ?? false,
            ),
          ),
          authorId: msg.authorId,
        )) {
      tags.add(FluxerUserTag(isSystem: false, label: l10n.userTagOp));
    }
    return tags;
  }

  bool _canPublish(Message message) {
    final Channel? channel = ref
        .read(channelByIdProvider(message.channelId))
        .value;
    return canPublishMessage(
      message: message,
      channelType: channel?.type,
      isOwnMessage:
          widget.currentUserId != null &&
          message.authorId == widget.currentUserId,
      canSendMessages: widget.canSendMessages,
      canManageMessages: widget.canManageMessages,
      isDmChannel: widget.isDmChannel,
      isSendDisabled: widget.isSendDisabled,
    );
  }

  bool _canOpenAuthorProfile(Message msg) {
    if (widget.inboxPreviewMode && !widget.allowAuthorProfileInPreview) {
      return false;
    }
    if (msg.isCrosspostCopy) {
      return true;
    }
    if (msg.isSystemMessage) {
      return false;
    }
    return msg.authorId.isNotEmpty;
  }

  void _openAuthorProfile(BuildContext context, Message msg) {
    if (!_canOpenAuthorProfile(msg)) {
      return;
    }
    if (msg.isCrosspostCopy) {
      unawaited(
        CrosspostCommunitySheet.show(
          context,
          channelId: msg.channelId,
          messageId: msg.id,
        ),
      );
      return;
    }
    final String? guildId =
        widget.previewRoleGuildId ?? ref.read(contextualGuildIdProvider);
    unawaited(
      FluxerUserProfileSheet.show(
        context,
        userId: msg.authorId,
        guildId: guildId,
        isWebhook: msg.isWebhookMessage,
        message: msg.isWebhookMessage ? msg : null,
      ),
    );
  }

  void _handleAction(MessageAction? action, {required bool isMobile}) {
    if (action == null) {
      return;
    }
    if (action == MessageAction.addReaction && !isMobile) {
      _hovered.value = true;
      _reactionPickerOpen.value = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _reactionPickerKey.currentState?.open();
      });
      return;
    }
    unawaited(
      dispatchMessageAction(
        ref: ref,
        context: context,
        message: widget.message,
        action: action,
        callbacks: _videoActionScope.callbacks,
        previewRoleGuildId: widget.previewRoleGuildId,
      ),
    );
  }

  MessageMediaActionScope get _videoActionScope =>
      _mediaActionScopeFor(widget.message);

  MessageMediaActionScope get _forwardedSnapshotActionScope {
    final MessageSnapshot snapshot = widget.message.messageSnapshots.first;
    return _mediaActionScopeFor(
      widget.message.copyWith(
        attachments: snapshot.attachments,
        embeds: snapshot.embeds,
      ),
    );
  }

  MessageMediaActionScope _mediaActionScopeFor(Message message) {
    return MessageMediaActionScope(
      message: message,
      previewRoleGuildId: widget.previewRoleGuildId,
      callbacks: MessageActionCallbacks(
        onReply: widget.onReply,
        onForward: widget.onForward,
        onEdit: widget.onEdit,
        onDelete: widget.onDelete,
        onRetry: widget.onRetry,
        onDeleteFailed: widget.onDeleteFailed,
        onMarkAsUnread: widget.onMarkAsUnread,
        onRemoveAllReactions: widget.onRemoveAllReactions,
        onReport: widget.onReport,
        onAddReaction: () => _openReactionPickerSheet(
          context,
          channelId: widget.message.channelId,
        ),
        onDeleteAttachment: widget.onDeleteAttachment,
        onEditAttachmentAltText: widget.onEditAttachmentAltText,
      ),
      permissions: MessageActionPermissions(
        isOwnMessage:
            widget.currentUserId != null &&
            widget.message.authorId == widget.currentUserId,
        isDmChannel: widget.isDmChannel,
        canDelete: widget.canDelete,
        canReport: _canReportThisMessage,
        canAddReactions: widget.canAddReactions,
        canPinMessage: widget.canPinMessage,
        canManageMessages: widget.canManageMessages,
        canSendMessages: widget.canSendMessages,
        developerMode: ref.read(
          userSettingsViewModelProvider.select((s) => s.developerMode),
        ),
        isSendDisabled: widget.isSendDisabled,
        canPublish: _canPublish(message),
        isPreviewing: widget.isPreviewing,
      ),
    );
  }

  bool get _canReportThisMessage =>
      widget.message.isReportable &&
      widget.message.authorId != widget.currentUserId;

  String? _guildIdForMessageActions() {
    return widget.previewRoleGuildId ??
        widget.renderSettings?.activeGuildId ??
        resolveGuildIdForChannel(ref, widget.message.channelId);
  }

  void _dispatchQuickReaction(QuickReactionItem item) {
    switch (item) {
      case UnicodeQuickReaction(:final emoji):
        widget.onReaction?.call(emoji);
      case CustomQuickReaction(:final emoji):
        widget.onReaction?.call(
          emoji.name,
          emojiId: emoji.id,
          animated: emoji.animated,
        );
    }
  }

  Future<void> _showActions(BuildContext context, Offset globalPosition) async {
    try {
      final RenderObject? renderObject = context.findRenderObject();
      final String? linkUrl = renderObject is RenderBox
          ? fluxerMarkdownLinkHrefAt(renderObject, globalPosition)
          : null;
      final MessageMediaMenuTarget? mediaTarget = renderObject is RenderBox
          ? messageMediaMenuTargetAt(renderObject, globalPosition)
          : null;
      FluxerHaptics.medium();
      final String? guildId = _guildIdForMessageActions();
      final MessageAction? action = await showMessageBottomSheet(
        context,
        message: widget.message,
        isOwnMessage: widget.message.authorId == widget.currentUserId,
        isDmChannel: widget.isDmChannel,
        canDelete: widget.canDelete,
        canReport: _canReportThisMessage,
        canAddReactions: widget.canAddReactions,
        canPinMessage: widget.canPinMessage,
        canManageMessages: widget.canManageMessages,
        canSendMessages: widget.canSendMessages,
        developerMode: ref.read(
          userSettingsViewModelProvider.select((s) => s.developerMode),
        ),
        isSendDisabled: widget.isSendDisabled,
        canPublish: _canPublish(widget.message),
        quickReactionChannelId: widget.message.channelId,
        quickReactionGuildId: guildId,
        onQuickReaction: _dispatchQuickReaction,
        attachmentCallbacks: _videoActionScope.callbacks,
        isPreviewing: widget.isPreviewing,
        linkUrl: linkUrl,
        mediaTarget: mediaTarget,
        hostRef: ref,
      );
      _dispatchMenuAction(
        action,
        modifiers: FluxerKeyModifiers.none,
        isMobile: true,
      );
    } finally {
      if (mounted) {
        _pressHighlight.value = false;
      }
    }
  }

  Future<void> _showContextMenu(
    BuildContext context,
    Offset position, {
    Rect? anchorRect,
    String? selectedText,
  }) async {
    final String? guildId = _guildIdForMessageActions();
    final String selectionText =
        selectedText ??
        MessageListSelectionArea.maybeOf(context)?.takeSelectionSnapshot() ??
        '';
    final RenderObject? renderObject = anchorRect == null
        ? context.findRenderObject()
        : null;
    final String? linkUrl = renderObject is RenderBox
        ? fluxerMarkdownLinkHrefAt(renderObject, position)
        : null;
    final MessageMediaMenuTarget? mediaTarget = renderObject is RenderBox
        ? messageMediaMenuTargetAt(renderObject, position)
        : null;
    final ValueNotifier<bool> openFlag =
        (anchorRect == null ? _contextMenuOpen : _moreMenuOpen)..value = true;
    MessageMenuSelection? selection;
    try {
      selection = await showMessageContextMenu(
        context,
        position: position,
        anchorRect: anchorRect,
        hostRef: ref,
        message: widget.message,
        permissions: _videoActionScope.permissions,
        callbacks: _videoActionScope.callbacks,
        onQuickReaction: _dispatchQuickReaction,
        quickReactionChannelId: widget.message.channelId,
        quickReactionGuildId: guildId,
        linkUrl: linkUrl,
        selectedText: selectionText,
        mediaTarget: mediaTarget,
      );
    } finally {
      if (mounted) {
        _hovered.value = false;
        openFlag.value = false;
      }
    }
    if (!mounted) {
      return;
    }
    _dispatchMenuAction(
      selection?.action,
      modifiers: selection?.modifiers ?? FluxerKeyModifiers.none,
      isMobile: false,
    );
  }

  void _openMoreMenu(BuildContext buttonContext) {
    if (_moreMenuOpen.value) {
      return;
    }
    final RenderObject? box = buttonContext.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Rect anchor = box.localToGlobal(Offset.zero) & box.size;
    unawaited(_showContextMenu(context, anchor.topLeft, anchorRect: anchor));
  }

  void _copyCombinedMessageId() {
    unawaited(
      copyToClipboard(
        context: context,
        value: '${widget.message.channelId}-${widget.message.id}',
      ),
    );
  }

  void _requestDelete(FluxerKeyModifiers modifiers) {
    final FluxerSelectCallback? onDeleteSelect = widget.onDeleteSelect;
    if (onDeleteSelect != null) {
      onDeleteSelect(modifiers);
      return;
    }
    widget.onDelete?.call();
  }

  void _dispatchMenuAction(
    MessageAction? action, {
    required FluxerKeyModifiers modifiers,
    required bool isMobile,
  }) {
    if (action == MessageAction.delete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _requestDelete(modifiers);
        }
      });
      return;
    }
    if (!context.mounted) {
      return;
    }
    if (action == MessageAction.copyMessageId && modifiers.shift) {
      _copyCombinedMessageId();
      return;
    }
    _handleAction(action, isMobile: isMobile);
  }

  @override
  Widget build(BuildContext context) {
    final msg = widget.message;
    if (msg.isClientSystemMessage && msg.authorId == fluxerBotUserId) {
      return _buildClientSystemMessageRow(
        context,
        msg,
        isGrouped: widget.isGrouped,
      );
    }
    final bool contentOnly = widget.previewContentOnly;
    final isGrouped = widget.isGrouped || contentOnly;
    final isMobile = isMobileLayout(context);
    final bool desktop = usesDesktopPointerUi(context);
    final bool showDesktopActionBar =
        !isMobile && desktop && !widget.inboxPreviewMode;
    final MessageRenderSettings? settings = widget.renderSettings;
    final guildId =
        widget.previewRoleGuildId ??
        (settings != null
            ? settings.activeGuildId
            : ref.watch(contextualGuildIdProvider));
    final bool renderEmbeds =
        settings?.renderEmbeds ??
        ref.watch(userSettingsViewModelProvider.select((s) => s.renderEmbeds));
    final bool renderReactions =
        settings?.renderReactions ??
        ref.watch(
          userSettingsViewModelProvider.select((s) => s.renderReactions),
        );
    final bool inlineAttachmentMedia =
        settings?.inlineAttachmentMedia ??
        ref.watch(
          userSettingsViewModelProvider.select((s) => s.inlineAttachmentMedia),
        );
    final RenderSpoilers renderSpoilers =
        settings?.renderSpoilers ??
        ref.watch(
          userSettingsViewModelProvider.select((s) => s.renderSpoilers),
        );
    final bool revealSpoilers =
        settings?.revealSpoilers ??
        switch (renderSpoilers) {
          RenderSpoilers.always => true,
          RenderSpoilers.ifModerator =>
            ref.watch(spoilerAutoRevealProvider(msg.channelId)).value ?? false,
          RenderSpoilers.onClick || RenderSpoilers.$unknown => false,
        };
    final ChatPreferencesState chatPreferences =
        settings?.chatPreferences ?? ref.watch(chatPreferencesProvider);
    final bool messageDisplayCompact =
        settings?.messageDisplayCompact ??
        ref.watch(
          userSettingsViewModelProvider.select((s) => s.messageDisplayCompact),
        );
    final bool showUserAvatarsInCompactMode =
        settings?.showUserAvatarsInCompactMode ??
        ref.watch(
          appearancePreferencesProvider.select(
            (s) => s.showUserAvatarsInCompactMode,
          ),
        );
    final bool prefersPersistedAuthor = messagePrefersPersistedAuthorDisplay(
      msg,
    );
    final bool shouldHighlightMention =
        msg.isMentioned &&
        !widget.hideMentionHighlight &&
        !isStageSystemMessageType(msg.type);
    final bool showJumpHighlight =
        widget.isJumpHighlighted && !widget.inboxPreviewMode;
    final bool isKeyboardFocused =
        !widget.inboxPreviewMode &&
        ref.watch(keyboardModeProvider) &&
        ref.watch(
          focusedMessageProvider.select(
            (FocusedMessageState state) => state.messageId == msg.id,
          ),
        );
    _syncKeyboardFocused(isKeyboardFocused && showDesktopActionBar);
    final bool showMentionHighlight = shouldHighlightMention;
    final bool mentionJumpHighlight =
        showMentionHighlight &&
        showJumpHighlight &&
        !MediaQuery.disableAnimationsOf(context);
    final bool hasLeftAccentBar = showJumpHighlight || showMentionHighlight;
    final Color rowBackgroundColor = showMentionHighlight
        ? _kMentionColor.withValues(alpha: mentionJumpHighlight ? 0.14 : 0.1)
        : showJumpHighlight
        ? _kJumpHighlightBg
        : Colors.transparent;
    final BoxBorder? rowBorder = showMentionHighlight
        ? const BorderDirectional(
            start: BorderSide(color: _kMentionColor, width: 2),
          )
        : showJumpHighlight
        ? BorderDirectional(
            start: BorderSide(
              color: context.colors.brandPrimaryLight,
              width: _kJumpHighlightBarWidth,
            ),
          )
        : null;
    final Color? hoverTintColor = mentionJumpHighlight
        ? null
        : showMentionHighlight
        ? _kMentionColor.withValues(alpha: _kMentionHoverOverlayAlpha)
        : showJumpHighlight
        ? null
        : context.colors.backgroundModifierHover;
    final bool isFailed = msg.hasFailed;
    final bool isSending = msg.isSending;
    final bool hasUploadingPlaceholderAttachments =
        _hasUploadingPlaceholderAttachments(msg);
    final bool dimEntireMessage =
        isSending && !hasUploadingPlaceholderAttachments;
    final bool dimMessagePartsExceptAttachments =
        isSending && hasUploadingPlaceholderAttachments;

    final bool canEditOwnMessage =
        widget.onEdit != null &&
        msg.authorId == widget.currentUserId &&
        msg.isUserMessage &&
        msg.hasEditableContent;
    final doubleTapAction = ref.watch(
      doubleTapActionPreferencesProvider.select(
        (state) => state.effectiveAction,
      ),
    );
    final bool touchInput = ref.watch(inputModalityProvider);
    final bool doubleClickEnabled =
        !touchInput &&
        desktop &&
        !widget.inboxPreviewMode &&
        !isFailed &&
        !isSending &&
        msg.isUserMessage &&
        widget.canSendMessages &&
        (canEditOwnMessage || widget.onReply != null) &&
        ref.watch(
          interfaceExtrasPreferencesProvider.select(
            (InterfaceExtrasState state) =>
                state[InterfaceExtraFlag.messageDoubleClickActions],
          ),
        );
    final bool doubleTapEnabled =
        touchInput &&
        !widget.inboxPreviewMode &&
        !isFailed &&
        !isSending &&
        messageDoubleTapEnabled(
          action: doubleTapAction,
          canAddReactions: widget.canAddReactions,
          onReaction: widget.onReaction,
          canEditOwnMessage: canEditOwnMessage,
          onEdit: widget.onEdit,
        );
    final rowGestures = FluxerGestureDetector(
      onTapUp: isFailed && !desktop && !widget.inboxPreviewMode
          ? (details) =>
                unawaited(_showActions(context, details.globalPosition))
          : null,
      onLongPressStart: !desktop && !widget.inboxPreviewMode
          ? (details) {
              _pressHighlight.value = true;
              unawaited(_showActions(context, details.globalPosition));
            }
          : null,
      onSecondaryTapUp: desktop && !widget.inboxPreviewMode
          ? (details) => _showContextMenu(context, details.globalPosition)
          : null,
      child: Listener(
        onPointerDown: desktop && !widget.inboxPreviewMode
            ? _handleAltPointerDown
            : null,
        onPointerUp: desktop && !widget.inboxPreviewMode
            ? _handleAltPointerUp
            : null,
        child: MouseRegion(
          onEnter: (_) => _hovered.value = true,
          onExit: (_) {
            if (!_reactionPickerOpen.value &&
                !_moreMenuOpen.value &&
                !_contextMenuOpen.value) {
              _hovered.value = false;
            }
          },
          child: _messageRowChrome(
            decoration: BoxDecoration(
              color: rowBackgroundColor,
              border: rowBorder,
            ),
            hoverTintColor: hoverTintColor,
            tintOnKeyboardFocus: !showMentionHighlight,
            padding: contentOnly
                ? EdgeInsets.zero
                : widget.inboxPreviewMode
                ? EdgeInsetsDirectional.only(
                    start: hasLeftAccentBar ? 7 : 8,
                    end: 8,
                    top: isGrouped ? 2 : 8,
                    bottom: isGrouped ? 2 : 8,
                  )
                : EdgeInsetsDirectional.only(
                    start: hasLeftAccentBar ? 14 : kMessageRowPaddingHorizontal,
                    end: showDesktopActionBar
                        ? kMessageRowPaddingHorizontal +
                              _kMessageActionBarOffset
                        : kMessageRowPaddingHorizontal,
                    top: 2,
                    bottom: 2,
                  ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!contentOnly &&
                        (!isGrouped || messageDisplayCompact) &&
                        msg.isReply)
                      _wrapMessageSendingDim(
                        dim: dimMessagePartsExceptAttachments,
                        child: _buildReplyRow(
                          msg,
                          guildId: guildId,
                          messageDisplayCompact: messageDisplayCompact,
                          showCompactTimestampColumn: messageDisplayCompact,
                        ),
                      ),
                    if (!contentOnly &&
                        (!isGrouped || messageDisplayCompact) &&
                        msg.isForwarded &&
                        !msg.hasForwardSnapshots &&
                        msg.forwardedFrom != null)
                      _wrapMessageSendingDim(
                        dim: dimMessagePartsExceptAttachments,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: messageDisplayCompact
                                ? compactMessageBodyStart(
                                    timestampColumnWidth:
                                        _compactTimestampColumnWidth(context),
                                  )
                                : kMessageAvatarColumnWidth,
                          ),
                          child: ForwardIndicator(source: msg.forwardedFrom!),
                        ),
                      ),
                    if (messageDisplayCompact && !contentOnly)
                      _MessageAuthorScope(
                        message: msg,
                        guildId: guildId,
                        currentUserId: widget.currentUserId,
                        prefersPersistedAuthor: prefersPersistedAuthor,
                        builder:
                            (
                              GuildUserDisplay authorDisplay,
                              Color? authorRoleColor,
                              MemberRole? iconRole,
                            ) => _buildCompactMessageRow(
                              context,
                              msg,
                              isMobile,
                              isGrouped: isGrouped,
                              authorDisplay: authorDisplay,
                              authorRoleColor: authorRoleColor,
                              iconRole: iconRole,
                              showUserAvatarsInCompactMode:
                                  showUserAvatarsInCompactMode,
                              dimMessagePartsExceptAttachments:
                                  dimMessagePartsExceptAttachments,
                              renderEmbeds: renderEmbeds,
                              renderReactions: renderReactions,
                              inlineAttachmentMedia: inlineAttachmentMedia,
                              revealSpoilers: revealSpoilers,
                              chatPreferences: chatPreferences,
                            ),
                      )
                    else if (isGrouped)
                      _buildGroupedRow(
                        context,
                        msg,
                        isMobile,
                        dimMessagePartsExceptAttachments:
                            dimMessagePartsExceptAttachments,
                        renderEmbeds: renderEmbeds,
                        renderReactions: renderReactions,
                        inlineAttachmentMedia: inlineAttachmentMedia,
                        revealSpoilers: revealSpoilers,
                        chatPreferences: chatPreferences,
                      )
                    else
                      _MessageAuthorScope(
                        message: msg,
                        guildId: guildId,
                        currentUserId: widget.currentUserId,
                        prefersPersistedAuthor: prefersPersistedAuthor,
                        builder:
                            (
                              GuildUserDisplay authorDisplay,
                              Color? authorRoleColor,
                              MemberRole? iconRole,
                            ) => _buildMainRow(
                              context,
                              msg,
                              authorDisplay,
                              authorRoleColor,
                              iconRole,
                              isMobile,
                              dimMessagePartsExceptAttachments:
                                  dimMessagePartsExceptAttachments,
                              renderEmbeds: renderEmbeds,
                              renderReactions: renderReactions,
                              inlineAttachmentMedia: inlineAttachmentMedia,
                              revealSpoilers: revealSpoilers,
                              chatPreferences: chatPreferences,
                            ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final Widget rowWithActionBar = showDesktopActionBar
        ? OverlayPortal(
            controller: _actionBarPortal,
            overlayChildBuilder: (BuildContext overlayContext) =>
                _buildActionBarOverlay(overlayContext, isFailed: isFailed),
            child: CompositedTransformTarget(
              link: _actionBarLink,
              child: rowGestures,
            ),
          )
        : rowGestures;
    final body = RawGestureDetector(
      gestures: <Type, GestureRecognizerFactory>{
        if (doubleTapEnabled || doubleClickEnabled)
          _MessageDoubleTapGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<
                _MessageDoubleTapGestureRecognizer
              >(
                () => _MessageDoubleTapGestureRecognizer(
                  ignoresPointer: (int pointer) =>
                      pointer == _doubleTapExemption.pointer,
                  debugOwner: this,
                ),
                (_MessageDoubleTapGestureRecognizer recognizer) {
                  recognizer.onDoubleTap = doubleClickEnabled
                      ? () => canEditOwnMessage
                            ? widget.onEdit?.call()
                            : widget.onReply?.call()
                      : () => dispatchDoubleTapMessageAction(
                          ref: ref,
                          action: doubleTapAction,
                          onReaction: widget.onReaction,
                          onEdit: canEditOwnMessage ? widget.onEdit : null,
                        );
                },
              ),
      },
      child: MessageDoubleTapExemptionScope(
        exemption: _doubleTapExemption,
        child: rowWithActionBar,
      ),
    );
    final onReply = widget.onReply;
    final Widget semanticBody = _MessageSemantics(
      message: msg,
      guildId: guildId,
      currentUserId: widget.currentUserId,
      label: (MessageSemanticsInput input) => _messageSemanticLabel(
        context,
        msg,
        input: input,
        isSending: isSending,
        isFailed: isFailed,
        revealSpoilers: revealSpoilers || _spokenSpoilersRevealed,
      ),
      actions: (MessageSemanticsInput input) => _messageSemanticActions(
        context,
        msg,
        input: input,
        desktop: desktop,
        canEditOwnMessage: canEditOwnMessage,
        revealSpoilers: revealSpoilers,
        guildId: guildId,
      ),
      onActivate: widget.inboxPreviewMode
          ? null
          : () => _openActionsFromSemantics(context, desktop: desktop),
      child: body,
    );
    final bool hasChannelDetailsSession = ref.watch(
      channelDetailsDrawerProvider.select((session) => session != null),
    );
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final bool channelDetailsDrawerBlocksSwipe = ref.watch(
      channelDetailsDrawerRevealProvider.select(
        (double revealPixels) => channelDetailsDrawerBlocksMessageSwipe(
          hasDrawerSession: hasChannelDetailsSession,
          revealPixels: revealPixels,
          screenWidth: screenWidth,
        ),
      ),
    );
    final bool swipeToOpenChannelDetails =
        handheldChannelDetailsGesturesApply(context) &&
        ref.watch(
          swipeRightToLeftActionPreferencesProvider.select(
            (state) =>
                state.effectiveAction ==
                SwipeRightToLeftActionPreference.channelDetails,
          ),
        );
    if (!touchInput || widget.inboxPreviewMode) {
      return _wrapMessageSendingDim(
        dim: dimEntireMessage,
        child: _wrapKeyboardFocus(
          focused: isKeyboardFocused,
          child: semanticBody,
        ),
      );
    }
    if (swipeToOpenChannelDetails) {
      return _wrapMessageSendingDim(
        dim: dimEntireMessage,
        child: _wrapKeyboardFocus(
          focused: isKeyboardFocused,
          child: SwipeToOpenChannelDetails(
            enabled:
                !channelDetailsDrawerBlocksSwipe && widget.swipeToReplyEnabled,
            channel: ref.read(channelByIdProvider(msg.channelId)).value,
            dm: findDmById(
              ref.read(dmViewModelProvider.select((s) => s.conversations)),
              msg.channelId,
            ),
            child: semanticBody,
          ),
        ),
      );
    }
    if (onReply == null) {
      return _wrapMessageSendingDim(
        dim: dimEntireMessage,
        child: _wrapKeyboardFocus(
          focused: isKeyboardFocused,
          child: semanticBody,
        ),
      );
    }
    return _wrapMessageSendingDim(
      dim: dimEntireMessage,
      child: _wrapKeyboardFocus(
        focused: isKeyboardFocused,
        child: SwipeToReply(
          enabled: widget.canSendMessages && widget.swipeToReplyEnabled,
          onReply: onReply,
          onEdit: canEditOwnMessage ? widget.onEdit : null,
          child: semanticBody,
        ),
      ),
    );
  }

  Widget _wrapKeyboardFocus({required bool focused, required Widget child}) {
    if (!focused) {
      return child;
    }
    return FluxerFocusRing(focused: true, child: child);
  }

  String _messageSemanticLabel(
    BuildContext context,
    Message msg, {
    required MessageSemanticsInput input,
    required bool isSending,
    required bool isFailed,
    required bool revealSpoilers,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? cached = _semanticLabel;
    if (cached != null &&
        identical(msg, _semanticLabelMessage) &&
        input == _semanticLabelInput &&
        identical(l10n, _semanticLabelL10n) &&
        isSending == _semanticLabelSending &&
        isFailed == _semanticLabelFailed &&
        revealSpoilers == _semanticLabelRevealSpoilers) {
      return cached;
    }
    final StringBuffer label = StringBuffer(
      messageAccessibilityDescription(
        msg,
        l10n,
        author: input.author,
        timestamp: input.timestamp,
        userName: (String id) => input.userNames[id],
        roleName: (String id) => input.roleNames[id],
        channelName: (String id) => input.channelNames[id],
        revealSpoilers: revealSpoilers,
        isSilent: (msg.flags & MessageFlagBits.suppressNotifications) != 0,
        currentUserId: widget.currentUserId,
      ),
    );
    if (isSending) {
      label.write(l10n.messageAccessibilitySendingSuffix);
    } else if (isFailed) {
      label.write(l10n.messageAccessibilityFailedSuffix);
    }
    _semanticLabelMessage = msg;
    _semanticLabelInput = input;
    _semanticLabelL10n = l10n;
    _semanticLabelSending = isSending;
    _semanticLabelFailed = isFailed;
    _semanticLabelRevealSpoilers = revealSpoilers;
    return _semanticLabel = label.toString();
  }

  void _openActionsFromSemantics(
    BuildContext context, {
    required bool desktop,
  }) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Offset center = box.localToGlobal(box.size.center(Offset.zero));
    if (desktop) {
      unawaited(_showContextMenu(context, center));
    } else {
      unawaited(_showActions(context, center));
    }
  }

  Map<CustomSemanticsAction, VoidCallback> _messageSemanticActions(
    BuildContext context,
    Message msg, {
    required MessageSemanticsInput input,
    required bool desktop,
    required bool canEditOwnMessage,
    required bool revealSpoilers,
    required String? guildId,
  }) {
    final Map<CustomSemanticsAction, VoidCallback>? cached = _semanticActions;
    final Object cacheKey = Object.hash(
      input,
      desktop,
      canEditOwnMessage,
      revealSpoilers,
      _spokenSpoilersRevealed,
      widget.canSendMessages,
      widget.canAddReactions,
    );
    if (cached != null &&
        identical(msg, _semanticActionsMessage) &&
        cacheKey == _semanticActionsKey) {
      return cached;
    }
    final String author = input.author;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool interactive =
        !widget.inboxPreviewMode && msg.supportsInteractiveActions;
    final bool isMobile = !desktop;
    void dispatch(MessageAction action) => _dispatchMenuAction(
      action,
      modifiers: FluxerKeyModifiers.none,
      isMobile: isMobile,
    );
    final List<String> links = messageAccessibilityLinks(msg.content);
    _semanticActionsMessage = msg;
    _semanticActionsKey = cacheKey;
    return _semanticActions = <CustomSemanticsAction, VoidCallback>{
      if (interactive && widget.canSendMessages && widget.onReply != null)
        CustomSemanticsAction(label: l10n.chatMessageReply): () =>
            dispatch(MessageAction.reply),
      if (interactive && widget.canAddReactions && widget.onReaction != null)
        CustomSemanticsAction(label: l10n.chatMessageAddReaction): () =>
            dispatch(MessageAction.addReaction),
      if (interactive && canEditOwnMessage)
        CustomSemanticsAction(label: l10n.chatMessageEdit): () =>
            dispatch(MessageAction.edit),
      if (!widget.inboxPreviewMode && msg.content.trim().isNotEmpty)
        CustomSemanticsAction(label: l10n.chatMessageCopyText): () =>
            dispatch(MessageAction.copyText),
      if (msg.hasFailed && widget.onRetry != null)
        CustomSemanticsAction(label: l10n.retry): widget.onRetry!,
      if (_canOpenAuthorProfile(msg))
        CustomSemanticsAction(label: l10n.messageA11yViewProfile(author)): () =>
            _openAuthorProfile(context, msg),
      for (final MapEntry<String, String> mention in input.userNames.entries)
        if (mention.key != msg.authorId && mention.value.isNotEmpty)
          CustomSemanticsAction(
            label: l10n.messageA11yViewProfile(mention.value),
          ): () => unawaited(
            FluxerUserProfileSheet.show(
              context,
              userId: mention.key,
              guildId: guildId,
            ),
          ),
      if (!revealSpoilers &&
          !_spokenSpoilersRevealed &&
          MessageContentPatterns.spoiler.hasMatch(msg.displayedContent))
        CustomSemanticsAction(label: l10n.messageA11yReadSpoilers): () =>
            setState(() => _spokenSpoilersRevealed = true),
      for (final String url in links)
        CustomSemanticsAction(
          label: l10n.messageA11yOpenLink(messageAccessibilityLinkTarget(url)),
        ): () =>
            unawaited(handleExternalLinkTap(context, url)),
    };
  }

  bool _hasUploadingPlaceholderAttachments(Message msg) {
    return msg.attachments.any(isUploadingPlaceholderAttachment);
  }

  Widget _wrapMessageSendingDim({required bool dim, required Widget child}) {
    if (!dim) {
      return child;
    }
    return Opacity(opacity: _kMessageSendingOpacity, child: child);
  }

  Widget _messageRowChrome({
    required Decoration decoration,
    required EdgeInsetsGeometry padding,
    required Color? hoverTintColor,
    required bool tintOnKeyboardFocus,
    required Widget child,
  }) {
    final Widget stacked = Stack(
      children: [
        Positioned.fill(
          child: ValueListenableBuilder<bool>(
            valueListenable: _pressHighlight,
            builder: (context, active, _) {
              return MessageLongPressHighlight(active: active);
            },
          ),
        ),
        Positioned.fill(
          child: ListenableBuilder(
            listenable: _hoverState,
            builder: (context, _) {
              final bool tinted = tintOnKeyboardFocus
                  ? _rowHoverActive
                  : _pointerEngaged || _contextMenuOpen.value;
              if (!tinted || hoverTintColor == null) {
                return const SizedBox.shrink();
              }
              return ColoredBox(color: hoverTintColor);
            },
          ),
        ),
        Padding(padding: padding, child: child),
      ],
    );
    final Duration duration = context.motion.slow == Duration.zero
        ? Duration.zero
        : _kJumpHighlightFadeDuration;
    if (duration == Duration.zero ||
        (!_animateJumpHighlight && !widget.isJumpHighlighted) ||
        MediaQuery.disableAnimationsOf(context)) {
      return DecoratedBox(decoration: decoration, child: stacked);
    }
    return AnimatedContainer(
      duration: duration,
      curve: _kJumpHighlightFadeCurve,
      decoration: decoration,
      onEnd: () {
        if (!mounted || widget.isJumpHighlighted) {
          return;
        }
        setState(() => _animateJumpHighlight = false);
      },
      child: stacked,
    );
  }

  Widget _buildReplyRow(
    Message msg, {
    required String? guildId,
    bool messageDisplayCompact = false,
    bool showCompactTimestampColumn = false,
  }) {
    final double replyRowHeight = MediaQuery.textScalerOf(
      context,
    ).scale(_kReplyRowHeight);
    final Color spineColor = fluxerCssColorMix(
      context.colors.textChatMuted,
      Colors.black,
      _kReplySpineMixWeight,
    );
    if (messageDisplayCompact) {
      final double compactAreaHeight = replyRowHeight + _kCompactReplyBottomGap;
      final double contentStart = showCompactTimestampColumn
          ? compactMessageBodyStart(
              timestampColumnWidth: _compactTimestampColumnWidth(context),
            )
          : 0;
      return SizedBox(
        height: compactAreaHeight,
        child: CustomPaint(
          painter: CompactReplyConnectorPainter(
            spineCenterX: kCompactReplySpineInlineOffset,
            lineTop: replyRowHeight / 2,
            lineBottom: compactAreaHeight + _kReplySpineTerminalGap,
            horizontalEnd: contentStart - _kReplySpineTerminalGap,
            color: spineColor,
            textDirection: Directionality.of(context),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: contentStart,
              bottom: _kCompactReplyBottomGap,
            ),
            child: SizedBox(
              height: replyRowHeight,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: InlineReplyPreview(
                  message: msg,
                  guildId: guildId,
                  currentUserId: widget.currentUserId,
                  messageDisplayCompact: messageDisplayCompact,
                ),
              ),
            ),
          ),
        ),
      );
    }
    final double replyAreaHeight = replyRowHeight + _kReplyBottomGap;
    final double lineTop = replyRowHeight / 2;
    final double lineBottom = replyAreaHeight + _kReplySpineTerminalGap;
    const horizontalEnd = kMessageAvatarColumnWidth - _kReplySpineTerminalGap;
    const replyContentLeft = kMessageAvatarColumnWidth;

    return SizedBox(
      height: replyAreaHeight,
      child: CustomPaint(
        painter: ReplyConnectorPainter(
          avatarCenterX: _kReplySpineAvatarCenter,
          lineTop: lineTop,
          lineBottom: lineBottom,
          horizontalEnd: horizontalEnd,
          color: spineColor,
          textDirection: Directionality.of(context),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: replyContentLeft,
            bottom: _kReplyBottomGap,
          ),
          child: SizedBox(
            height: replyRowHeight,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: InlineReplyPreview(
                message: msg,
                guildId: guildId,
                currentUserId: widget.currentUserId,
                messageDisplayCompact: messageDisplayCompact,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildMessageContent(
    BuildContext context,
    Message msg,
    bool isMobile, {
    required bool dimMessagePartsExceptAttachments,
    required bool renderEmbeds,
    required bool renderReactions,
    required bool inlineAttachmentMedia,
    required bool revealSpoilers,
    required ChatPreferencesState chatPreferences,
  }) {
    Widget wrapPart(Widget child) => _wrapMessageSendingDim(
      dim: dimMessagePartsExceptAttachments,
      child: child,
    );
    final attachmentSize = chatPreferences.attachmentMediaDimensionSize;

    final bool inlineEditing =
        !widget.inboxPreviewMode &&
        ref.watch(
          inlineMessageEditProvider.select(
            (Map<String, InlineMessageEdit> edits) =>
                edits[msg.channelId]?.messageId == msg.id,
          ),
        );

    return [
      if (inlineEditing)
        Listener(
          onPointerDown: (PointerDownEvent event) =>
              _doubleTapExemption.pointer = event.pointer,
          child: InlineMessageEditor(
            key: ValueKey<String>('inline-edit-${msg.id}'),
            message: msg,
          ),
        )
      else if ((msg.content.isNotEmpty || msg.isCrosspostSourceDeleted) &&
          !msg.shouldHideContent(renderEmbeds: renderEmbeds))
        wrapPart(
          _buildMessageTextWithEditedTag(
            context,
            msg,
            isMobile: isMobile,
            revealSpoilers: revealSpoilers,
          ),
        ),
      if (!widget.inboxPreviewMode) CrosspostPublishNudge(message: msg),
      if (msg.hasForwardSnapshots)
        wrapPart(
          ForwardedMessageContent(
            message: msg,
            snapshot: msg.messageSnapshots.first,
            renderEmbeds: renderEmbeds,
            inlineAttachmentMedia: inlineAttachmentMedia,
            revealSpoilers: revealSpoilers,
            chatPreferences: chatPreferences,
            spoilerSyncController: _spoilerSyncController,
            mediaActionScope: _forwardedSnapshotActionScope,
          ),
        ),
      ...msg.invites.map(
        (code) => wrapPart(
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: EmbedInvite(code: code),
          ),
        ),
      ),
      ...msg.gifts.map(
        (code) => wrapPart(
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: EmbedGift(code: code),
          ),
        ),
      ),
      ...msg.themes.map(
        (_) => wrapPart(
          const Padding(padding: EdgeInsets.only(top: 4), child: EmbedTheme()),
        ),
      ),
      if (msg.poll case final MessagePoll poll)
        wrapPart(PollCard(message: msg, poll: poll)),
      if (msg.attachments.isNotEmpty)
        AttachmentListRenderer(
          attachments: msg.attachments,
          inlineAttachmentMedia: inlineAttachmentMedia,
          dimensionSize: attachmentSize,
          revealSpoilers: revealSpoilers,
          spoilerSyncController: _spoilerSyncController,
          messageId: msg.id,
          messageNonce: msg.clientNonce,
          messageSendFailed: msg.hasFailed,
          channelId: msg.channelId,
          messageFlags: msg.flags,
          mediaActionScope: _videoActionScope,
        ),
      if (renderEmbeds && !msg.suppressEmbeds)
        ...() {
          final EmbedGalleryIndex galleryIndex = EmbedGalleryIndex(msg.embeds);
          return msg.embeds.indexed
              .where((entry) => !galleryIndex.isDuplicateAt(entry.$1))
              .map((entry) {
                final int embedIndex = entry.$1;
                final embed = entry.$2;
                final spoilerSyncKeys = spoilerSyncKeysForMessageEmbed(
                  messageContent: msg.content,
                  embed: embed,
                );
                return wrapPart(
                  _buildEmbed(
                    embed,
                    galleryIndex: galleryIndex,
                    isSpoiler: spoilerSyncKeys.isNotEmpty,
                    spoilerSyncKeys: spoilerSyncKeys,
                    revealSpoilers: revealSpoilers,
                    dimensionSize: chatPreferences.embedMediaDimensionSize,
                    channelId: msg.channelId,
                    messageId: msg.id,
                    embedIndex: embedIndex,
                  ),
                );
              });
        }(),
      if (msg.hasStickers)
        wrapPart(
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final MessageSticker sticker in msg.stickers)
                  MessageStickerImage(sticker: sticker),
              ],
            ),
          ),
        ),
      if (renderReactions && msg.reactions.isNotEmpty)
        wrapPart(
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Listener(
              onPointerDown: (PointerDownEvent event) =>
                  _doubleTapExemption.pointer = event.pointer,
              child: MessageReactionsBar(
                message: widget.inboxPreviewMode ? null : msg,
                reactions: msg.reactions,
                channelId: msg.channelId,
                onReactionTap: (emoji, {emojiId, animated = false}) => widget
                    .onReaction
                    ?.call(emoji, emojiId: emojiId, animated: animated),
                onReactionLongPress: widget.inboxPreviewMode
                    ? null
                    : (reaction) {
                        unawaited(
                          showMessageReactionsSheet(
                            context,
                            message: msg,
                            initialReaction: reaction,
                          ),
                        );
                      },
                showAddReaction:
                    widget.canAddReactions &&
                    msg.supportsInteractiveActions &&
                    !widget.inboxPreviewMode,
                isMobile: isMobile,
              ),
            ),
          ),
        ),
      if (!widget.inboxPreviewMode && messageMayCarryThread(msg))
        wrapPart(
          MessageThreadChip(
            message: msg,
            guildId:
                widget.previewRoleGuildId ??
                widget.renderSettings?.activeGuildId,
          ),
        ),
      if (msg.flags & messageFlagFailedToMentionSomeRolesInThread != 0)
        wrapPart(ThreadFailedToMentionRolesNote(message: msg)),
      if (msg.hasFailed) wrapPart(_buildDeliveryStatus(context, msg)),
    ];
  }

  Widget _buildDeliveryStatus(BuildContext context, Message msg) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(
            PhosphorIconsBold.warningCircle,
            size: 14,
            color: context.colors.textDanger,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              usesDesktopPointerUi(context)
                  ? l10n.chatMessageFailedToSend
                  : l10n.chatMessageFailedToSendTapForOptions,
              style: context.textStyles.smallText.copyWith(
                color: context.colors.textDanger,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageTextWithEditedTag(
    BuildContext context,
    Message msg, {
    required bool isMobile,
    required bool revealSpoilers,
  }) {
    Widget markdown = MessageMarkdown(
      data: msg.isCrosspostSourceDeleted
          ? FluxerLocalizations.of(context).chatMessageOriginalDeleted
          : msg.displayedContent,
      messageId: msg.id,
      baseStyle: widget.previewTextStyle,
      selectable:
          !isTouchPrimaryInput(ref) ||
          ((widget.renderSettings?.markdown.enableTextSelection ??
                  ref.watch(
                    advancedPreferencesProvider.select(
                      (AdvancedPreferencesState s) => s.enableTextSelection,
                    ),
                  )) &&
              !isMobile),
      onSecondaryTapUp:
          usesDesktopPointerUi(context) && !widget.inboxPreviewMode
          ? (TapUpDetails details, String selectedText) => _showContextMenu(
              context,
              details.globalPosition,
              selectedText: selectedText,
            )
          : null,
      channelId: msg.channelId,
      mentionChannels: msg.mentionChannels,
      revealSpoilers: revealSpoilers,
      spoilerSyncController: _spoilerSyncController,
      trailingInlineWidget: msg.isEdited
          ? _buildEditedLabel(context, msg)
          : null,
    );
    if (msg.hasFailed && msg.content.trim().isNotEmpty) {
      markdown = DefaultTextStyle(
        style: context.textStyles.messageText.copyWith(
          color: context.colors.textDanger,
        ),
        child: markdown,
      );
    }
    final bool isTranslating = ref.watch(
      translatingMessageIdsProvider.select(
        (Set<String> ids) => ids.contains(msg.id),
      ),
    );
    markdown = ExcludeSemantics(child: markdown);
    final MessageTranslation? translation = msg.translation;
    if (!msg.hasValidTranslation && !isTranslating) {
      return markdown;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        markdown,
        if (isTranslating)
          const MessageTranslatingIndicator()
        else if (translation != null)
          MessageTranslationIndicator(
            translation: translation,
            onToggleOriginal: () => _toggleTranslationOriginal(msg),
          ),
      ],
    );
  }

  void _toggleTranslationOriginal(Message msg) {
    unawaited(() async {
      final Message updated = await ref
          .read(messageTranslationServiceProvider)
          .setShowOriginal(
            message: msg,
            showOriginal: !(msg.translation?.showOriginal ?? false),
          );
      ref
          .read(chatViewModelProvider.notifier)
          .applyMessageTranslation(
            messageId: updated.id,
            translation: updated.translation,
          );
    }());
  }

  Widget _buildEditedLabel(BuildContext context, Message msg) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget label = DefaultTextStyle(
      style: context.textStyles.smallText.copyWith(
        color: context.colors.textChatMuted,
        fontSize: 10,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(padding: EdgeInsets.only(bottom: 2), child: Text(' ')),
          Text(l10n.chatMessageEdited),
        ],
      ),
    );
    final DateTime? editedTimestamp = msg.editedTimestamp;
    if (editedTimestamp == null) {
      return label;
    }
    return MessageTimestampTooltip(
      timestamp: editedTimestamp,
      showDelay: null,
      child: label,
    );
  }

  TextStyle _compactTimestampStyle(
    BuildContext context, {
    FontWeight fontWeight = FontWeight.w400,
  }) => compactTimestampTextStyle(
    base: context.textStyles.timestamp,
    color: context.colors.textPrimaryMuted,
    fontWeight: fontWeight,
  );

  double _compactTimestampColumnWidth(BuildContext context) {
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    return measureCompactTimestampColumnWidth(
      _compactTimestampStyle(context),
      Localizations.localeOf(context).toString(),
      use12Hour: use12Hour,
    );
  }

  Widget _buildCompactTimestamp(
    BuildContext context, {
    required bool isGrouped,
    required String formattedTime,
    required TextStyle style,
  }) {
    final Widget timestamp = ExcludeSemantics(
      child: MessageTimestampTooltip(
        timestamp: widget.message.timestamp,
        child: Text(formattedTime, style: style, softWrap: false, maxLines: 1),
      ),
    );
    if (!isGrouped) {
      return timestamp;
    }
    return ListenableBuilder(
      listenable: _hoverState,
      builder: (context, child) =>
          Opacity(opacity: _rowHoverActive ? 1.0 : 0.0, child: child),
      child: timestamp,
    );
  }

  Widget _buildCompactAuthorPrefix(
    BuildContext context,
    Message msg,
    GuildUserDisplay authorDisplay,
    Color? roleColor, {
    required bool showAvatar,
    MemberRole? iconRole,
  }) {
    final TextStyle nameStyle = context.textStyles.username.copyWith(
      color: roleColor ?? context.colors.textPrimary,
      fontWeight: FontWeight.w500,
    );
    return ExcludeSemantics(
      child: Wrap(
        spacing: kCompactAuthorGap,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ..._authorTags(context, msg),
          if (showAvatar)
            MessageAuthorTapTarget(
              target: _authorMenuTarget(msg),
              onPointerDown: (int pointer) =>
                  _doubleTapExemption.pointer = pointer,
              onMenuOpenChanged: _setAuthorMenuOpen,
              onOpenProfile: _canOpenAuthorProfile(msg)
                  ? (BuildContext anchor) => _openAuthorProfile(anchor, msg)
                  : null,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  end: kCompactTimestampGap,
                ),
                child: FluxerAvatar.user(
                  key: ValueKey<String>('compact-msg-avatar-${msg.authorId}'),
                  fallbackText: authorDisplay.displayName,
                  userId: msg.authorId,
                  imageUrl: authorDisplay.avatarUrl,
                  avatarColor: authorDisplay.avatarColor,
                  showStatus: false,
                  size: kCompactAvatarSize,
                ),
              ),
            ),
          MessageAuthorTapTarget(
            target: _authorMenuTarget(msg),
            onPointerDown: (int pointer) =>
                _doubleTapExemption.pointer = pointer,
            onMenuOpenChanged: _setAuthorMenuOpen,
            onOpenProfile: _canOpenAuthorProfile(msg)
                ? (BuildContext anchor) => _openAuthorProfile(anchor, msg)
                : null,
            child: MessageAuthorName(
              name: authorDisplay.displayName,
              underlineOnHover: _canOpenAuthorProfile(msg),
              style: nameStyle,
            ),
          ),
          if (iconRole != null && iconRole.hasIcon)
            RoleIcon(role: iconRole, size: 16),
          Text(':', style: nameStyle),
        ],
      ),
    );
  }

  Widget _buildCompactMessageRow(
    BuildContext context,
    Message msg,
    bool isMobile, {
    required bool isGrouped,
    required bool showUserAvatarsInCompactMode,
    required bool dimMessagePartsExceptAttachments,
    required bool renderEmbeds,
    required bool renderReactions,
    required bool inlineAttachmentMedia,
    required bool revealSpoilers,
    required ChatPreferencesState chatPreferences,
    GuildUserDisplay? authorDisplay,
    Color? authorRoleColor,
    MemberRole? iconRole,
  }) {
    final bool showCompactMetadata = !isGrouped || !isMobile;
    final bool showsAuthor = authorDisplay != null && showCompactMetadata;
    final bool stackAuthorAboveContent = isMobile && showsAuthor;
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    final String locale = Localizations.localeOf(context).toString();
    final String formattedTime = formatUserTime(
      msg.timestamp.toLocal(),
      locale,
      use12Hour: use12Hour,
    );
    final TextStyle timestampStyle = _compactTimestampStyle(
      context,
      fontWeight: isGrouped && !isMobile ? FontWeight.w500 : FontWeight.w400,
    );
    final double timestampColumnWidth = _compactTimestampColumnWidth(context);
    final double blockContentPadding = showsAuthor && !stackAuthorAboveContent
        ? kCompactTextIndentFromUsername
        : 0;
    final List<Widget> content = _buildMessageContent(
      context,
      msg,
      isMobile,
      dimMessagePartsExceptAttachments: dimMessagePartsExceptAttachments,
      renderEmbeds: renderEmbeds,
      renderReactions: renderReactions,
      inlineAttachmentMedia: inlineAttachmentMedia,
      revealSpoilers: revealSpoilers,
      chatPreferences: chatPreferences,
    );
    final bool hasInlineText =
        msg.content.isNotEmpty &&
        !msg.shouldHideContent(renderEmbeds: renderEmbeds);
    final Widget? inlineText = hasInlineText && content.isNotEmpty
        ? content.first
        : null;
    final List<Widget> blockContent = hasInlineText && content.isNotEmpty
        ? content.sublist(1)
        : content;
    final Widget? compactBody = (showsAuthor || inlineText != null)
        ? _wrapMessageSendingDim(
            dim: dimMessagePartsExceptAttachments,
            child: switch ((stackAuthorAboveContent, showsAuthor)) {
              (true, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showsAuthor)
                    _buildCompactAuthorPrefix(
                      context,
                      msg,
                      authorDisplay,
                      authorRoleColor,
                      iconRole: iconRole,
                      showAvatar: showUserAvatarsInCompactMode,
                    ),
                  ?inlineText,
                ],
              ),
              (false, true) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: kCompactUsernameGap,
                    ),
                    child: _buildCompactAuthorPrefix(
                      context,
                      msg,
                      authorDisplay!,
                      authorRoleColor,
                      iconRole: iconRole,
                      showAvatar: showUserAvatarsInCompactMode,
                    ),
                  ),
                  if (inlineText != null) Expanded(child: inlineText),
                ],
              ),
              (false, false) => inlineText ?? const SizedBox.shrink(),
            },
          )
        : null;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: timestampColumnWidth,
          child: showCompactMetadata
              ? Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _buildCompactTimestamp(
                    context,
                    isGrouped: isGrouped,
                    formattedTime: formattedTime,
                    style: timestampStyle,
                  ),
                )
              : null,
        ),
        const SizedBox(width: kCompactTimestampGap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ?compactBody,
              if (blockContent.isNotEmpty)
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: blockContentPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: blockContent,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroupedRow(
    BuildContext context,
    Message msg,
    bool isMobile, {
    required bool dimMessagePartsExceptAttachments,
    required bool renderEmbeds,
    required bool renderReactions,
    required bool inlineAttachmentMedia,
    required bool revealSpoilers,
    required ChatPreferencesState chatPreferences,
  }) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (!widget.previewContentOnly)
        _wrapMessageSendingDim(
          dim: dimMessagePartsExceptAttachments,
          child: SizedBox(
            width: kMessageAvatarColumnWidth,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: ListenableBuilder(
                listenable: _hoverState,
                builder: (context, child) =>
                    Opacity(opacity: _rowHoverActive ? 1.0 : 0.0, child: child),
                child: _buildGroupedHoverTimestamp(context, msg),
              ),
            ),
          ),
        ),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _buildMessageContent(
            context,
            msg,
            isMobile,
            dimMessagePartsExceptAttachments: dimMessagePartsExceptAttachments,
            renderEmbeds: renderEmbeds,
            renderReactions: renderReactions,
            inlineAttachmentMedia: inlineAttachmentMedia,
            revealSpoilers: revealSpoilers,
            chatPreferences: chatPreferences,
          ),
        ),
      ),
    ],
  );

  Widget _buildGroupedHoverTimestamp(BuildContext context, Message msg) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return ExcludeSemantics(
      child: SizedBox(
        width: kMessageAvatarSize,
        height: kCompactMessageLineHeight,
        child: Transform.translate(
          offset: Offset(rtl ? -8 : 8, 0),
          child: OverflowBox(
            alignment: AlignmentDirectional.centerEnd,
            maxWidth: double.infinity,
            child: MessageTimestampTooltip(
              timestamp: msg.timestamp,
              child: Text(
                formatUserTime(
                  msg.timestamp.toLocal(),
                  Localizations.localeOf(context).toString(),
                  use12Hour: ref.watch(use12HourTimeFormatProvider),
                ),
                softWrap: false,
                maxLines: 1,
                style: context.textStyles.timestamp.copyWith(
                  color: context.colors.textPrimaryMuted,
                  fontSize: kCompactTimestampFontSize,
                  fontWeight: FontWeight.w500,
                  height: kCompactMessageLineHeight / kCompactTimestampFontSize,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSilentIndicator(BuildContext context) {
    final String message = FluxerLocalizations.of(context).chatMessageSilent;
    return Semantics(
      button: true,
      label: message,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => ref
            .read(toastProvider.notifier)
            .show(FluxerToast(message: message)),
        child: Tooltip(
          message: message,
          child: ExcludeSemantics(
            child: PhosphorIcon(
              PhosphorIconsFill.bellSlash,
              size: 14,
              color: context.textStyles.timestamp.color,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainRow(
    BuildContext context,
    Message msg,
    GuildUserDisplay authorDisplay,
    Color? roleColor,
    MemberRole? iconRole,
    bool isMobile, {
    required bool dimMessagePartsExceptAttachments,
    required bool renderEmbeds,
    required bool renderReactions,
    required bool inlineAttachmentMedia,
    required bool revealSpoilers,
    required ChatPreferencesState chatPreferences,
  }) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _wrapMessageSendingDim(
        dim: dimMessagePartsExceptAttachments,
        child: ExcludeSemantics(
          child: MessageAuthorTapTarget(
            target: _authorMenuTarget(msg),
            onPointerDown: (int pointer) =>
                _doubleTapExemption.pointer = pointer,
            onMenuOpenChanged: _setAuthorMenuOpen,
            onOpenProfile: _canOpenAuthorProfile(msg)
                ? (BuildContext anchor) => _openAuthorProfile(anchor, msg)
                : null,
            child: Padding(
              padding: const EdgeInsets.only(top: kMessageAvatarTopPadding),
              child: ExcludeSemantics(
                child: FluxerAvatar.user(
                  key: ValueKey<String>('msg-avatar-${msg.authorId}'),
                  fallbackText: authorDisplay.displayName,
                  userId: msg.authorId,
                  imageUrl: authorDisplay.avatarUrl,
                  avatarColor: authorDisplay.avatarColor,
                  showStatus: false,
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(width: kMessageAvatarTextGap),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _wrapMessageSendingDim(
              dim: dimMessagePartsExceptAttachments,
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: MessageAuthorTapTarget(
                              target: _authorMenuTarget(msg),
                              onPointerDown: (int pointer) =>
                                  _doubleTapExemption.pointer = pointer,
                              onMenuOpenChanged: _setAuthorMenuOpen,
                              onOpenProfile: _canOpenAuthorProfile(msg)
                                  ? (BuildContext anchor) =>
                                        _openAuthorProfile(anchor, msg)
                                  : null,
                              child: MessageAuthorName(
                                name: authorDisplay.displayName,
                                underlineOnHover: _canOpenAuthorProfile(msg),
                                style: context.textStyles.username.copyWith(
                                  color:
                                      roleColor ?? context.colors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          if (iconRole != null && iconRole.hasIcon)
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 4,
                              ),
                              child: RoleIcon(role: iconRole, size: 20),
                            ),
                          for (final Widget tag in _authorTags(
                            context,
                            msg,
                          )) ...[const SizedBox(width: 6), tag],
                        ],
                      ),
                    ),
                    const SizedBox(width: _kHeaderTimestampGap),
                    MessageTimestampTooltip(
                      timestamp: msg.timestamp,
                      child: Text(
                        formatMessageTimestamp(
                          msg.timestamp.toLocal(),
                          FluxerLocalizations.of(context),
                          Localizations.localeOf(context).toString(),
                          use12Hour: ref.watch(use12HourTimeFormatProvider),
                          now: ref.watch(localDayProvider),
                        ),
                        style: context.textStyles.timestamp.copyWith(
                          color: context.colors.textPrimaryMuted.withValues(
                            alpha:
                                context.colors.textPrimaryMuted.a *
                                _kHeaderTimestampOpacity,
                          ),
                        ),
                      ),
                    ),
                    if ((msg.flags & MessageFlagBits.suppressNotifications) !=
                        0) ...[
                      const SizedBox(width: 6),
                      _buildSilentIndicator(context),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 2),
            ..._buildMessageContent(
              context,
              msg,
              isMobile,
              dimMessagePartsExceptAttachments:
                  dimMessagePartsExceptAttachments,
              renderEmbeds: renderEmbeds,
              renderReactions: renderReactions,
              inlineAttachmentMedia: inlineAttachmentMedia,
              revealSpoilers: revealSpoilers,
              chatPreferences: chatPreferences,
            ),
          ],
        ),
      ),
    ],
  );

  Widget _buildClientSystemMessageRow(
    BuildContext context,
    Message msg, {
    required bool isGrouped,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    final TextStyle footerTextStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textTertiary,
    );
    final TextStyle dismissTextStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textLink,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _kJumpHighlightBg,
        border: BorderDirectional(
          start: BorderSide(
            color: context.colors.brandPrimaryLight,
            width: _kJumpHighlightBarWidth,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: kMessageRowPaddingHorizontal + _kJumpHighlightBarWidth,
          end: kMessageRowPaddingHorizontal,
          top: isGrouped ? 2 : 8,
          bottom: isGrouped ? 2 : 8,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isGrouped)
              Padding(
                padding: const EdgeInsets.only(top: kMessageAvatarTopPadding),
                child: FluxerAvatar.user(
                  fallbackText: msg.authorName,
                  userId: msg.authorId,
                  showStatus: false,
                ),
              ),
            if (!isGrouped) const SizedBox(width: kMessageAvatarTextGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isGrouped)
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            msg.authorName,
                            style: context.textStyles.username.copyWith(
                              color: context.colors.textChat,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        for (final Widget tag in _authorTags(context, msg)) ...[
                          const SizedBox(width: 6),
                          tag,
                        ],
                        const SizedBox(width: 8),
                        Text(
                          formatMessageTimestamp(
                            msg.timestamp.toLocal(),
                            l10n,
                            Localizations.localeOf(context).toString(),
                            use12Hour: use12Hour,
                            now: ref.watch(localDayProvider),
                          ),
                          style: context.textStyles.timestamp,
                        ),
                      ],
                    ),
                  if (!isGrouped) const SizedBox(height: 2),
                  MessageMarkdown(
                    data: msg.displayedContent,
                    messageId: msg.id,
                    selectable: !isMobileLayout(context),
                    channelId: msg.channelId,
                    mentionChannels: msg.mentionChannels,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text.rich(
                      TextSpan(
                        style: footerTextStyle,
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(end: 6),
                              child: PhosphorIcon(
                                PhosphorIconsBold.eye,
                                size: 14,
                                color: footerTextStyle.color,
                              ),
                            ),
                          ),
                          TextSpan(text: l10n.chatClientSystemOnlyYouCanSee),
                          const TextSpan(text: ' '),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: MediaQuery.withNoTextScaling(
                              child: FluxerGestureDetector(
                                onTap: widget.onDismissClientSystem,
                                child: Text(
                                  l10n.chatClientSystemDismiss,
                                  style: dismissTextStyle,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmbed(
    Embed embed, {
    required EmbedGalleryIndex galleryIndex,
    required bool isSpoiler,
    required List<String> spoilerSyncKeys,
    required bool revealSpoilers,
    required MediaDimensionSize dimensionSize,
    String? channelId,
    String? messageId,
    int? embedIndex,
  }) {
    final child = switch (embed.type) {
      EmbedType.rich => EmbedRich(
        embed: embed,
        galleryIndex: galleryIndex,
        embedIndex: embedIndex ?? 0,
        dimensionSize: dimensionSize,
        revealSpoilers: revealSpoilers,
        spoilerSyncController: _spoilerSyncController,
        channelId: channelId,
        messageId: messageId,
        videoActionScope: _videoActionScope,
      ),
      EmbedType.image || EmbedType.gifv => EmbedImage(
        embed: embed,
        dimensionSize: dimensionSize,
        channelId: channelId,
        messageId: messageId,
        embedIndex: embedIndex,
        mediaActionScope: _videoActionScope,
      ),
      EmbedType.link => EmbedLink(
        embed: embed,
        galleryIndex: galleryIndex,
        embedIndex: embedIndex ?? 0,
        dimensionSize: dimensionSize,
        revealSpoilers: revealSpoilers,
        spoilerSyncController: _spoilerSyncController,
        channelId: channelId,
        messageId: messageId,
      ),
      EmbedType.video => EmbedVideo(
        embed: embed,
        dimensionSize: dimensionSize,
        channelId: channelId,
        embedIndex: embedIndex,
        videoActionScope: _videoActionScope,
      ),
      EmbedType.audio when embed.hasRichEmbedContent => EmbedRich(
        embed: embed,
        galleryIndex: galleryIndex,
        embedIndex: embedIndex ?? 0,
        dimensionSize: dimensionSize,
        revealSpoilers: revealSpoilers,
        spoilerSyncController: _spoilerSyncController,
        channelId: channelId,
        messageId: messageId,
        videoActionScope: _videoActionScope,
      ),
      EmbedType.audio when shouldRenderMediaOnlyAudioEmbed(embed) => EmbedAudio(
        embed: embed,
        dimensionSize: dimensionSize,
        channelId: channelId,
        embedIndex: embedIndex,
      ),
      EmbedType.audio || EmbedType.pollResult => const SizedBox.shrink(),
    };

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: wrapEmbedSpoiler(
        type: embed.type,
        isSpoiler: isSpoiler,
        revealSpoilers: revealSpoilers,
        spoilerSyncController: _spoilerSyncController,
        spoilerSyncKeys: spoilerSyncKeys,
        child: child,
      ),
    );
  }

  Widget _buildActionBarOverlay(
    BuildContext overlayContext, {
    required bool isFailed,
  }) {
    final TextDirection direction = Directionality.of(overlayContext);
    final Alignment topEnd = AlignmentDirectional.topEnd.resolve(direction);
    final Widget follower = CompositedTransformFollower(
      link: _actionBarLink,
      showWhenUnlinked: false,
      targetAnchor: topEnd,
      followerAnchor: topEnd,
      offset: Offset(
        direction == TextDirection.rtl
            ? kMessageActionBarEndInset
            : -kMessageActionBarEndInset,
        kMessageActionBarTopOffset,
      ),
      child: Align(
        alignment: topEnd,
        child: MouseRegion(
          onEnter: (_) => _actionBarHovered.value = true,
          onExit: (_) {
            if (mounted) {
              _actionBarHovered.value = false;
            }
          },
          child: isFailed
              ? _buildFailedActions(overlayContext)
              : _buildActions(overlayContext),
        ),
      ),
    );
    return clipMessageActionBarToViewport(
      rowContext: context,
      overlayContext: overlayContext,
      child: follower,
    );
  }

  Widget _buildActions(BuildContext context) {
    return Consumer(
      builder: (BuildContext context, WidgetRef ref, _) {
        final (
          bool showMessageActionBar,
          bool showMessageActionBarShiftExpand,
          bool onlyMoreButton,
          bool showQuickReactions,
        ) = ref.watch(
          advancedPreferencesProvider.select(
            (AdvancedPreferencesState s) => (
              s.showMessageActionBar,
              s.showMessageActionBarShiftExpand,
              s.showMessageActionBarOnlyMoreButton,
              s.showMessageActionBarQuickReactions,
            ),
          ),
        );
        if (!showMessageActionBar || widget.message.isSending) {
          return const SizedBox.shrink();
        }
        final bool developerMode = ref.watch(
          userSettingsViewModelProvider.select((s) => s.developerMode),
        );
        final bool canCreateThread = watchCanCreateThreadFromMessage(
          ref,
          widget.message,
        );
        return ListenableBuilder(
          listenable: _actionBarContentState,
          builder: (BuildContext context, _) => MessageActionBar(
            children: onlyMoreButton
                ? <Widget>[_moreActionButton(context)]
                : _actionBarButtons(
                    context,
                    showFullActions:
                        showMessageActionBarShiftExpand && _shiftHeld.value,
                    showQuickReactions: showQuickReactions,
                    developerMode: developerMode,
                    canCreateThread: canCreateThread,
                  ),
          ),
        );
      },
    );
  }

  Widget _moreActionButton(BuildContext context) {
    return Builder(
      builder: (BuildContext buttonContext) => MessageActionBarButton(
        label: FluxerLocalizations.of(context).chatMessageMore,
        active: _moreMenuOpen.value,
        expanded: _moreMenuOpen.value,
        onTap: () => _openMoreMenu(buttonContext),
        child: const PhosphorIcon(PhosphorIconsBold.dotsThree),
      ),
    );
  }

  List<Widget> _actionBarButtons(
    BuildContext context, {
    required bool showFullActions,
    required bool showQuickReactions,
    required bool developerMode,
    required bool canCreateThread,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Message msg = widget.message;
    final bool interactive = msg.supportsInteractiveActions;
    final bool canAddReactions = widget.canAddReactions && interactive;
    final bool isOwnMessage =
        widget.currentUserId != null && msg.authorId == widget.currentUserId;
    final bool showsEditInTail =
        widget.onEdit != null &&
        isOwnMessage &&
        msg.isUserMessage &&
        msg.hasEditableContent;
    final bool canReply =
        widget.onReply != null &&
        msg.isUserMessage &&
        interactive &&
        widget.canSendMessages;
    final bool canDelete =
        widget.canDelete &&
        (widget.onDelete != null || widget.onDeleteSelect != null);
    final bool canPublish = interactive && _canPublish(msg);
    final Widget? replyButton = canReply
        ? MessageActionBarButton(
            label: l10n.chatMessageReply,
            onTap: widget.onReply,
            child: const PhosphorIcon(PhosphorIconsFill.arrowBendUpLeft),
          )
        : null;
    return <Widget>[
      if (canAddReactions && showQuickReactions && !showFullActions)
        MessageQuickReactionItems(
          channelId: msg.channelId,
          guildId: _guildIdForMessageActions(),
          reuseCached: true,
          builder: (BuildContext context, List<QuickReactionItem> items) => Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final QuickReactionItem item in items.take(3))
                MessageActionBarButton(
                  label: quickReactionShortcode(item),
                  onTap: () => _dispatchQuickReaction(item),
                  child: QuickReactionGlyph(
                    item: item,
                    size: kMessageActionBarIconSize,
                  ),
                ),
            ],
          ),
        ),
      if (showFullActions) ...<Widget>[
        if (developerMode)
          MessageActionBarButton(
            label: l10n.chatMessageDebug,
            onTap: () =>
                _handleAction(MessageAction.debugMessage, isMobile: false),
            child: const PhosphorIcon(PhosphorIconsFill.bug),
          ),
        MessageActionBarButton(
          label: l10n.chatMessageCopyMessageId,
          onSelect: (FluxerKeyModifiers modifiers) => modifiers.shift
              ? _copyCombinedMessageId()
              : _handleAction(MessageAction.copyMessageId, isMobile: false),
          child: const PhosphorIcon(PhosphorIconsRegular.snowflake),
        ),
        if (interactive)
          MessageActionBarButton(
            label: l10n.chatMessageCopyMessageLink,
            onTap: () =>
                _handleAction(MessageAction.copyMessageLink, isMobile: false),
            child: const PhosphorIcon(PhosphorIconsBold.link),
          ),
        if (!widget.isPreviewing)
          MessageActionBarButton(
            label: l10n.chatMessageMarkAsUnread,
            onTap: () =>
                _handleAction(MessageAction.markAsUnread, isMobile: false),
            child: const PhosphorIcon(PhosphorIconsFill.envelopeOpen),
          ),
        if (msg.isUserMessage && widget.canPinMessage)
          MessageActionBarButton(
            label: msg.isPinned ? l10n.chatMessageUnpin : l10n.chatMessagePin,
            onTap: () => _handleAction(MessageAction.pin, isMobile: false),
            child: const PhosphorIcon(PhosphorIconsFill.pushPin),
          ),
        if (showsEditInTail) ?replyButton,
      ],
      if (canAddReactions)
        FluxerEmojiPickerPopout(
          key: _reactionPickerKey,
          visibleTabs: const [ExpressionPickerTab.emojis],
          channelId: msg.channelId,
          usageHistory: EmojiUsageHistory.reaction,
          placement: usesDesktopPointerUi(context)
              ? FluxerEmojiPickerPlacement.leftStart
              : FluxerEmojiPickerPlacement.verticalEnd,
          onOpenChanged: (bool open) {
            _reactionPickerOpen.value = open;
            if (!open) {
              _hovered.value = false;
            }
          },
          onEmojiSelected: _addReactionFromPicker,
          child: MessageActionBarButton(
            label: l10n.chatMessageAddReaction,
            active: _reactionPickerOpen.value,
            expanded: _reactionPickerOpen.value,
            onTap: () => _reactionPickerKey.currentState?.toggle(),
            child: const PhosphorIcon(PhosphorIconsFill.smiley),
          ),
        ),
      if (showsEditInTail)
        MessageActionBarButton(
          label: l10n.chatMessageEdit,
          onTap: widget.onEdit,
          child: const PhosphorIcon(PhosphorIconsFill.pencilSimple),
        )
      else
        ?replyButton,
      if (msg.isUserMessage &&
          interactive &&
          !msg.isPoll &&
          widget.onForward != null)
        MessageActionBarButton(
          label: l10n.chatMessageForward,
          onTap: widget.onForward,
          child: const PhosphorIcon(PhosphorIconsFill.arrowBendUpRight),
        ),
      if (canPublish)
        MessageActionBarButton(
          label: msg.isCrossposted
              ? l10n.chatMessagePublished
              : l10n.chatMessagePublish,
          disabled: msg.isCrossposted,
          onTap: () => unawaited(
            publishMessage(ref: ref, context: context, message: msg),
          ),
          child: const PhosphorIcon(PhosphorIconsFill.megaphone),
        ),
      if (canCreateThread)
        MessageActionBarButton(
          label: l10n.threadCreate,
          onTap: () =>
              _handleAction(MessageAction.createThread, isMobile: false),
          child: const PhosphorIcon(PhosphorIconsFill.chats),
        ),
      if (showFullActions && canDelete)
        MessageActionBarButton(
          label: l10n.chatMessageDelete,
          danger: true,
          onSelect: _requestDelete,
          child: const PhosphorIcon(PhosphorIconsFill.trash),
        )
      else
        _moreActionButton(context),
    ];
  }

  Widget _buildFailedActions(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return MessageActionBar(
      children: <Widget>[
        MessageActionBarButton(
          label: l10n.retry,
          onTap: widget.onRetry,
          child: const PhosphorIcon(PhosphorIconsFill.arrowsClockwise),
        ),
        MessageActionBarButton(
          label: l10n.chatMessageDeleteFailed,
          danger: true,
          onTap: widget.onDeleteFailed,
          child: const PhosphorIcon(PhosphorIconsFill.trash),
        ),
      ],
    );
  }
}

class _MessageDoubleTapGestureRecognizer extends DoubleTapGestureRecognizer {
  _MessageDoubleTapGestureRecognizer({
    required this.ignoresPointer,
    super.debugOwner,
  }) : super(supportedDevices: kTouchPointerDeviceKinds);

  final bool Function(int pointer) ignoresPointer;

  @override
  bool isPointerAllowed(PointerDownEvent event) =>
      !ignoresPointer(event.pointer) &&
      !_hitsTappableTextSpan(event) &&
      super.isPointerAllowed(event);

  static bool _hitsTappableTextSpan(PointerDownEvent event) {
    final HitTestResult result = HitTestResult();
    GestureBinding.instance.hitTestInView(result, event.position, event.viewId);
    return result.path.any(
      (HitTestEntry entry) =>
          entry.target is TextSpan &&
          (entry.target as TextSpan).recognizer != null,
    );
  }
}

@immutable
class MessageSemanticsInput {
  const MessageSemanticsInput({
    required this.author,
    required this.timestamp,
    required this.userNames,
    required this.roleNames,
    required this.channelNames,
  });

  final String author;
  final String timestamp;
  final Map<String, String> userNames;
  final Map<String, String> roleNames;
  final Map<String, String> channelNames;

  @override
  bool operator ==(Object other) =>
      other is MessageSemanticsInput &&
      other.author == author &&
      other.timestamp == timestamp &&
      mapEquals(other.userNames, userNames) &&
      mapEquals(other.roleNames, roleNames) &&
      mapEquals(other.channelNames, channelNames);

  @override
  int get hashCode => Object.hash(
    author,
    timestamp,
    Object.hashAllUnordered(userNames.values),
    Object.hashAllUnordered(roleNames.values),
    Object.hashAllUnordered(channelNames.values),
  );
}

class _MessageSemantics extends ConsumerWidget {
  const _MessageSemantics({
    required this.message,
    required this.guildId,
    required this.currentUserId,
    required this.label,
    required this.actions,
    required this.onActivate,
    required this.child,
  });

  final Message message;
  final String? guildId;
  final String? currentUserId;
  final String Function(MessageSemanticsInput input) label;
  final Map<CustomSemanticsAction, VoidCallback> Function(
    MessageSemanticsInput input,
  )
  actions;
  final VoidCallback? onActivate;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(semanticsEnabledProvider)) {
      return Semantics(container: true, child: child);
    }
    final String author = watchMessageAuthorDisplay(
      ref: ref,
      message: message,
      guildId: guildId,
      currentUserId: currentUserId,
    ).displayName;
    final String timestamp = formatMessageTimestamp(
      message.timestamp.toLocal(),
      FluxerLocalizations.of(context),
      Localizations.localeOf(context).toString(),
      use12Hour: ref.watch(use12HourTimeFormatProvider),
      now: ref.watch(localDayProvider),
    );
    final String content = message.displayedContent;
    final Map<String, String> userNames = <String, String>{
      for (final String id in messageMentionIds(
        content,
        MessageContentPatterns.userMention,
      ))
        id: watchMentionUserDisplayName(
          ref: ref,
          userId: id,
          channelId: message.channelId,
          guildId: guildId,
        ),
    };
    final Map<String, String> roleNames = <String, String>{
      for (final String id in messageMentionIds(
        content,
        MessageContentPatterns.roleMention,
      ))
        if (ref.watch(roleByIdProvider(id).select((async) => async.value?.name))
            case final String name)
          id: name,
    };
    final Map<String, String> channelNames = <String, String>{
      for (final String id in messageMentionIds(
        content,
        MessageContentPatterns.channelMention,
      ))
        if (ref.watch(
              channelByIdProvider(id).select((async) => async.value?.name),
            )
            case final String name)
          id: name,
    };
    final MessageSemanticsInput input = MessageSemanticsInput(
      author: author,
      timestamp: timestamp,
      userNames: userNames,
      roleNames: roleNames,
      channelNames: channelNames,
    );
    return Semantics(
      container: true,
      label: label(input),
      customSemanticsActions: actions(input),
      onTap: onActivate,
      child: child,
    );
  }
}

class _MessageAuthorScope extends ConsumerWidget {
  const _MessageAuthorScope({
    required this.message,
    required this.guildId,
    required this.currentUserId,
    required this.prefersPersistedAuthor,
    required this.builder,
  });

  final Message message;
  final String? guildId;
  final String? currentUserId;
  final bool prefersPersistedAuthor;
  final Widget Function(
    GuildUserDisplay display,
    Color? roleColor,
    MemberRole? iconRole,
  )
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Color? authorRoleColor;
    MemberRole? iconRole;
    if (guildId != null && !prefersPersistedAuthor) {
      authorRoleColor = ref.watch(
        memberRoleColorProvider((message.authorId, guildId!)),
      );
      iconRole = ref.watch(
        memberIconRoleProvider((message.authorId, guildId!)),
      );
    }
    final GuildUserDisplay authorDisplay = watchMessageAuthorDisplay(
      ref: ref,
      message: message,
      guildId: guildId,
      currentUserId: currentUserId,
    );
    return builder(authorDisplay, authorRoleColor, iconRole);
  }
}
