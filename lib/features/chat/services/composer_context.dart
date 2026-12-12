import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/autocomplete_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/composer/watch_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/pending_composer_sticker_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_attachment_flow.dart';
import 'package:fluxer_app/features/chat/services/composer_expression_insert.dart';
import 'package:fluxer_app/features/chat/services/composer_key_handling.dart';
import 'package:fluxer_app/features/chat/services/composer_keyboard_session.dart';
import 'package:fluxer_app/features/chat/services/composer_mention_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_send_flow.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/chat/services/composer_text_session.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_panel.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_scroll.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/utils/thread_title.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/input/inline_token_clipboard.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class ComposerContext {
  ComposerContext({
    required this._context,
    required this._ref,
    required this._widget,
    required this._mounted,
    required this._setState,
  });

  final BuildContext Function() _context;
  final WidgetRef Function() _ref;
  final ChannelTextarea Function() _widget;
  final bool Function() _mounted;
  final void Function(VoidCallback fn) _setState;

  BuildContext get context => _context();

  WidgetRef get ref => _ref();

  ChannelTextarea get widget => _widget();

  bool get mounted => _mounted();

  void setState(VoidCallback fn) => _setState(fn);

  late final ComposerMentionController controller;

  final ComposerSlashSession slashSession = ComposerSlashSession();

  late FocusNode focusNode;

  late final ComposerTextSession textSession;

  late final ComposerKeyboardSession keyboardSession;

  final ScrollController composerScrollController = ScrollController();

  final GlobalKey<ComposerAutocompleteFieldState> composerFieldKey =
      GlobalKey<ComposerAutocompleteFieldState>();

  late final VoiceMessageRecordingController voiceRecording;

  final expressionPickerKey = GlobalKey<FluxerEmojiPickerPopoutState>();

  bool lastComposerEnabled = false;

  bool composerFocused = false;

  ExpressionPickerTab? openPickerTab;

  final ValueNotifier<bool> showComposerCounter = ValueNotifier<bool>(false);

  late final VoidCallback requestComposerFocus;

  late final ComposerFocusCoordinator composerFocus;

  ProviderSubscription<int>? chatKeybindEffectsSubscription;

  void onComposerControllerChanged() {
    textSession.onControllerChanged();
    syncComposerCounterPadding();
  }

  void prepareVoiceRecordingUi() {
    if (!mounted) {
      return;
    }
    focusNode.unfocus();
    ref.read(expressionPanelProvider.notifier).close();
    ref.read(attachmentPanelProvider.notifier).close();
  }

  void syncComposerCounterPadding() {
    final int maxMessageLength = ref.read(maxMessageLengthProvider);
    final bool show =
        send.composerContentLength(send.sendableWireText()) >
        (maxMessageLength * 0.8).floor();
    if (show == showComposerCounter.value) {
      return;
    }
    showComposerCounter.value = show;
  }

  void resetComposerInputAfterSend() {
    closeAttachmentPanelAfterSend();
    insert.clearSlashSession();
    if (showComposerCounter.value) {
      showComposerCounter.value = false;
    }
    textSession.resetAfterSend();
  }

  void closeAttachmentPanelAfterSend() {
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

  void onComposerChannelChanged() {
    if (voiceRecording.isActive) {
      unawaited(voiceRecording.cancel());
    }
    keyboardSession.onChannelChanged();
    textSession.onChannelChanged();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      keyboardSession.resyncViewInsetsFromContext(context);
    });
  }

  String composerDisplayChannelId() {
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

  void onSlashSessionChanged() {
    if (!mounted) {
      return;
    }
    setState(() {});
  }

  void clearComposerForBlockedAccess() {
    focusNode.unfocus();
    if (controller.toWireText().isNotEmpty) {
      controller.clear();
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

  Future<void> handleUnblock(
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

  void handleComposerFocusChange() {
    final bool focused = focusNode.hasFocus;
    if (composerFocused != focused) {
      setState(() => composerFocused = focused);
    }
    if (!focused) {
      keyboardSession.handleFocusLost();
    }
  }

  String resolveHintText(FluxerLocalizations l10n) {
    final bool isEditing = ref.read(
      chatViewModelProvider.select((s) => s.editingMessage != null),
    );
    if (isEditing) {
      return l10n.chatEditMessageHint;
    }
    final String channelId = composerDisplayChannelId();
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

  void syncOpenPickerTab() {
    final FluxerEmojiPickerPopoutState? picker =
        expressionPickerKey.currentState;
    final ExpressionPickerTab? tab = picker != null && picker.isOpen
        ? picker.selectedTab
        : null;
    if (mounted && tab != openPickerTab) {
      setState(() => openPickerTab = tab);
    }
  }

  bool toggleExpressionPickerTab(ExpressionPickerTab tab) =>
      expressionPickerKey.currentState?.toggleTab(tab) ?? false;

  void openFavoritesPickerFromRequest() {
    if (!mounted ||
        !lastComposerEnabled ||
        !ref.read(favoritesEnabledProvider) ||
        !composerFocus.isActiveComposer(requestComposerFocus)) {
      return;
    }
    if (isMobileLayout(context)) {
      ref
          .read(expressionPanelTabProvider.notifier)
          .setTab(ExpressionPickerTab.memes);
      ref.read(expressionPanelProvider.notifier).open();
      return;
    }
    final FluxerEmojiPickerPopoutState? picker =
        expressionPickerKey.currentState;
    if (picker != null &&
        picker.widget.visibleTabs.contains(ExpressionPickerTab.memes)) {
      picker.open(tab: ExpressionPickerTab.memes);
    }
  }

  bool toggleExpressionPickerFromKeybind(ExpressionPickerTab tab) =>
      mounted && lastComposerEnabled && toggleExpressionPickerTab(tab);

  void startVoiceMessageFromKeybind() {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final ChannelMessagePermissions perms =
        readChannelMessagePermissionsForComposer(ref, channelId);
    if (!perms.isVoiceEnabled) {
      return;
    }
    unawaited(
      voiceRecording.startLocked(context: context, channelId: channelId),
    );
  }

  void focusComposerAfterReplyOrEdit({required bool forEdit}) {
    if (isComposerPanelOpen(
      expressionPanelOpen: ref.read(expressionPanelProvider),
      attachmentPanelOpen: ref.read(attachmentPanelProvider),
    )) {
      send.closeComposerPanelsAndFocusComposer();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) {
        return;
      }
      if (forEdit) {
        await textSession.applyWireTextForEdit(
          stripPrivateUseCharacters(
            ref.read(chatViewModelProvider).messageText,
          ),
        );
      } else {
        controller.selection = TextSelection.collapsed(
          offset: controller.text.length,
        );
      }
      scheduleComposerScrollToEnd(
        composerScrollController,
        isMounted: () => mounted,
      );
      if (!focusNode.hasFocus) {
        focusNode.requestFocus();
      }
    });
  }

  late final ComposerKeyHandling keys = ComposerKeyHandling(this);
  late final ComposerSendFlow send = ComposerSendFlow(this);
  late final ComposerExpressionInsert insert = ComposerExpressionInsert(this);
  late final ComposerAttachmentFlow attachments = ComposerAttachmentFlow(this);
}
