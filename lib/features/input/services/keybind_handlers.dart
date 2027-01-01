import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/bookmarks/utils/saved_message_actions.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/modals/pin_message_confirm_modal.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/delete_message_confirm_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/forward_message_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/unpin_message_confirm_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/embed_suppression.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_link.dart';
import 'package:fluxer_app/features/dm/presentation/create_dm_flow.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/presentation/modals/add_guild_modal.dart';
import 'package:fluxer_app/features/guilds/utils/guild_settings_actions.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keyboard_shortcuts_cheatsheet_modal.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/input/services/keybind_app_handlers.dart';
import 'package:fluxer_app/features/input/services/keybind_message_actions.dart';
import 'package:fluxer_app/features/input/services/keybind_navigation.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/sheets/bottom_sheet.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_providers.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/picker_sheet.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/features/voice/tts/locale_utils.dart';
import 'package:fluxer_app/features/voice/utils/callkit/incoming_call_actions.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

void registerKeybindHandlers({
  required WidgetRef ref,
  required BuildContext context,
}) {
  final KeybindHandlerRegistry registry = ref.read(
    keybindHandlerRegistryProvider,
  );
  final KeybindNavigation nav = KeybindNavigation(ref);
  ProviderContainer chat() => ref.read(chatPanesProvider.notifier).focused;
  ComposerFocusCoordinator composerFocus() =>
      chat().read(composerFocusCoordinatorProvider);

  bool toggleExpressionPicker(ExpressionPickerTab tab) {
    if (!isMobileLayout(context)) {
      return composerFocus().toggleExpressionPicker(tab);
    }
    chat().read(expressionPanelTabProvider.notifier).setTab(tab);
    chat().read(expressionPanelProvider.notifier).open();
    return true;
  }

  Future<bool> jumpUnread({
    required bool previous,
    required bool mentionsOnly,
  }) async {
    if (!context.mounted) {
      return false;
    }
    final List<QuickSwitcherUnreadChannel> unread = await _loadUnread(ref);
    if (!context.mounted) {
      return false;
    }
    return await nav.goUnreadChannel(
      context: context,
      previous: previous,
      mentionsOnly: mentionsOnly,
      unread: unread,
    );
  }

  Message? focusedMessage() {
    return lookupFocusedMessage(
      chat().read(focusedMessageProvider),
      chat().read(chatViewModelProvider).messages,
    );
  }

  Future<bool> withFocusedMessage(
    FutureOr<bool> Function(Message message) action,
  ) async {
    final Message? message = focusedMessage();
    if (message == null) {
      return false;
    }
    return await action(message);
  }

  registry
    ..register(KeybindAction.systemToggleShortcutsOverlay, () async {
      if (KeyboardShortcutsCheatsheetModal.closeIfOpen()) {
        return true;
      }
      final BuildContext? rootContext = rootNavigatorKey.currentContext;
      if (!context.mounted ||
          (rootContext != null && Navigator.of(rootContext).canPop())) {
        return false;
      }
      await KeyboardShortcutsCheatsheetModal.show(context);
      return true;
    })
    ..register(KeybindAction.systemToggleSettings, () async {
      if (!context.mounted) {
        return false;
      }
      await UserSettingsModal.show(context);
      return true;
    })
    ..register(KeybindAction.navQuickSwitcher, () async {
      if (!context.mounted) {
        return false;
      }
      await QuickSwitcherBottomSheet.toggle(context, ref);
      return true;
    })
    ..register(KeybindAction.navAddGuild, () async {
      if (!context.mounted) {
        return false;
      }
      await showAddGuildModal(context, ref);
      return true;
    })
    ..register(KeybindAction.navGuildPrev, () async {
      nav.goToAdjacentGuild(previous: true);
      return true;
    })
    ..register(KeybindAction.navGuildNext, () async {
      nav.goToAdjacentGuild(previous: false);
      return true;
    })
    ..register(KeybindAction.navChannelPrev, () async {
      if (!context.mounted) {
        return false;
      }
      await nav.goToAdjacentChannel(context: context, previous: true);
      return true;
    })
    ..register(KeybindAction.navChannelNext, () async {
      if (!context.mounted) {
        return false;
      }
      await nav.goToAdjacentChannel(context: context, previous: false);
      return true;
    })
    ..register(KeybindAction.navHistoryBack, () async {
      if (!context.mounted) {
        return false;
      }
      if (ShellTabStrip.isAvailable(context, ref)) {
        ref.read(locationTabsProvider.notifier).goBack();
        return true;
      }
      return await nav.goHistory(context: context, back: true);
    })
    ..register(KeybindAction.navHistoryForward, () async {
      if (!context.mounted) {
        return false;
      }
      if (ShellTabStrip.isAvailable(context, ref)) {
        ref.read(locationTabsProvider.notifier).goForward();
        return true;
      }
      return await nav.goHistory(context: context, back: false);
    })
    ..register(KeybindAction.navToggleLastGuildDms, () async {
      nav.toggleLastGuildAndDms();
      return true;
    })
    ..register(KeybindAction.navGuildTabPrev, () async {
      nav.goToAdjacentGuildTab(previous: true);
      return true;
    })
    ..register(KeybindAction.navGuildTabNext, () async {
      nav.goToAdjacentGuildTab(previous: false);
      return true;
    })
    ..register(KeybindAction.navCurrentCall, () async {
      if (!context.mounted) {
        return false;
      }
      await nav.goToCurrentCall(context: context);
      return true;
    })
    ..register(KeybindAction.navGuildSlot1, () async {
      nav.goToGuildSlot(1);
      return true;
    })
    ..register(KeybindAction.navGuildSlot2, () async {
      nav.goToGuildSlot(2);
      return true;
    })
    ..register(KeybindAction.navGuildSlot3, () async {
      nav.goToGuildSlot(3);
      return true;
    })
    ..register(KeybindAction.navGuildSlot4, () async {
      nav.goToGuildSlot(4);
      return true;
    })
    ..register(KeybindAction.navGuildSlot5, () async {
      nav.goToGuildSlot(5);
      return true;
    })
    ..register(KeybindAction.navGuildSlot6, () async {
      nav.goToGuildSlot(6);
      return true;
    })
    ..register(KeybindAction.navGuildSlot7, () async {
      nav.goToGuildSlot(7);
      return true;
    })
    ..register(KeybindAction.navGuildSlot8, () async {
      nav.goToGuildSlot(8);
      return true;
    })
    ..register(KeybindAction.navGuildSlot9, () async {
      nav.goToGuildSlot(9);
      return true;
    })
    ..register(KeybindAction.chatFocusTextarea, () async {
      composerFocus().requestComposerFocus();
      return true;
    })
    ..register(KeybindAction.chatToggleMemberList, () async {
      final String? channelId = ref.read(activeChannelIdProvider);
      if (channelId == null) {
        return false;
      }
      final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
      ref
          .read(channelListViewModelProvider.notifier)
          .toggleMemberList(channelId: channelId, channelType: channel?.type);
      return true;
    })
    ..register(
      KeybindAction.chatToggleEmoji,
      () async => toggleExpressionPicker(ExpressionPickerTab.emojis),
    )
    ..register(
      KeybindAction.chatToggleGif,
      () async => toggleExpressionPicker(ExpressionPickerTab.gifs),
    )
    ..register(
      KeybindAction.chatToggleSticker,
      () async => toggleExpressionPicker(ExpressionPickerTab.stickers),
    )
    ..register(
      KeybindAction.chatToggleFavorites,
      () async => toggleExpressionPicker(ExpressionPickerTab.memes),
    )
    ..register(KeybindAction.chatTogglePins, () async {
      chat()
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.togglePins);
      return true;
    })
    ..register(KeybindAction.chatUpload, () async {
      chat()
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.triggerUpload);
      return true;
    })
    ..register(KeybindAction.chatScrollUp, () async {
      chat()
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.scrollPageUp);
      return true;
    })
    ..register(KeybindAction.chatScrollDown, () async {
      chat()
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.scrollPageDown);
      return true;
    })
    ..register(KeybindAction.chatJumpOldestUnread, () async {
      await chat().read(chatViewModelProvider.notifier).jumpToFirstUnread();
      return true;
    })
    ..register(KeybindAction.chatNewDm, () async {
      if (!context.mounted) {
        return false;
      }
      await CreateDmFlow.show(context);
      return true;
    })
    ..register(KeybindAction.chatCopyChannelLink, () async {
      final String? channelId = chat().read(activeChannelIdProvider);
      if (channelId == null || !context.mounted) {
        return false;
      }
      final String? guildId = chat().read(activeGuildIdProvider);
      await copyToClipboard(
        context: context,
        value: channelLink(channelId, guildId),
      );
      return true;
    })
    ..register(KeybindAction.chatMarkGuildRead, () async {
      final String? guildId = ref.read(activeGuildIdProvider);
      if (guildId == null) {
        return false;
      }
      await markGuildAsRead(
        guildId,
        ref.read(fluxerDatabaseProvider),
        ref.read(fluxerClientProvider),
      );
      return true;
    })
    ..register(KeybindAction.chatMarkChannelRead, () async {
      final String? channelId = chat().read(activeChannelIdProvider);
      if (channelId == null) {
        return false;
      }
      final unread = ref.read(channelUnreadProvider(channelId)).value;
      if (unread == null || !unread.hasUnreadMessages) {
        return false;
      }
      final repo = ref.read(readStateRepositoryProvider);
      final String? messageId = await repo.latestAckableMessageId(channelId);
      if (messageId == null) {
        return false;
      }
      ref.read(readStateWriteBatcherProvider)
        ..setCursorManual(channelId, manual: false, clearSticky: true)
        ..enqueueAck(
          channelId: channelId,
          messageId: messageId,
          clearSticky: true,
        );
      ref
          .read(ackBatcherProvider)
          .queue(
            channelId: channelId,
            messageId: messageId,
            immediate: true,
            hadMentions: false,
          );
      return true;
    })
    ..register(KeybindAction.chatToggleInbox, () async {
      ref.read(fluxerRouterProvider).go('/notifications');
      return true;
    })
    ..register(KeybindAction.chatMarkInboxRead, () async {
      final List<UnreadInboxEntry> entries = await ref.read(
        unreadInboxChannelListProvider.future,
      );
      if (entries.isEmpty) {
        return false;
      }
      final NotificationsRepository repo = ref.read(
        notificationsRepositoryProvider,
      );
      await repo.markAllInboxChannelsAsRead(<UnreadInboxEntry>[entries.first]);
      ref.invalidate(unreadInboxChannelListProvider);
      return true;
    })
    ..register(KeybindAction.miscSearch, () async {
      final String? channelId = ref.read(activeChannelIdProvider);
      final String? guildId = ref.read(activeGuildIdProvider);
      if (channelId == null) {
        return false;
      }
      ref
          .read(channelHeaderSearchProvider.notifier)
          .requestOpen(channelId: channelId, guildId: guildId);
      return true;
    })
    ..register(KeybindAction.voiceToggleMute, () async {
      final VoiceCallAnnouncer announcer = ref.read(
        voiceCallAnnouncerProvider.notifier,
      );
      await ref.read(voiceSessionProvider.notifier).toggleSelfMute();
      announcer.announceSelfMute();
      return true;
    })
    ..register(KeybindAction.voiceToggleDeafen, () async {
      final VoiceCallAnnouncer announcer = ref.read(
        voiceCallAnnouncerProvider.notifier,
      );
      await ref.read(voiceSessionProvider.notifier).toggleSelfDeafen();
      announcer.announceSelfDeafen();
      return true;
    })
    ..register(KeybindAction.voiceToggleVideo, () async {
      if (!ref.read(voiceSessionProvider).isConnected) {
        return false;
      }
      await ref.read(voiceSessionProvider.notifier).toggleSelfVideo();
      return true;
    })
    ..register(KeybindAction.voiceToggleScreenShare, () async {
      if (!ref.read(voiceSessionProvider).isConnected) {
        return false;
      }
      if (!context.mounted) {
        return false;
      }
      await startOrStopScreenShare(context, ref);
      return true;
    })
    ..register(
      KeybindAction.voiceToggleSoundboard,
      () async => context.mounted && toggleSoundboard(context, ref),
    )
    ..register(KeybindAction.voiceDisconnect, () async {
      if (!ref.read(voiceSessionProvider).isInVoice) {
        return false;
      }
      await ref.read(voiceSessionProvider.notifier).leaveVoice();
      return true;
    })
    ..register(KeybindAction.voiceAnswerCall, () async {
      final List<String> pending = ref.read(
        pendingIncomingVoiceChannelIdsProvider,
      );
      if (pending.isEmpty || !context.mounted) {
        return false;
      }
      await executeAcceptIncomingVoiceCall(ref, context, pending.first);
      return true;
    })
    ..register(KeybindAction.voiceDeclineCall, () async {
      final List<String> pending = ref.read(
        pendingIncomingVoiceChannelIdsProvider,
      );
      if (pending.isEmpty || !context.mounted) {
        return false;
      }
      await executeDeclineIncomingVoiceCall(ref, context, pending.first);
      return true;
    })
    ..register(KeybindAction.voicePushToTalk, () async {
      if (!ref.read(voicePushToTalkActiveProvider)) {
        return false;
      }
      ref.read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
      return true;
    })
    ..register(KeybindAction.voicePushToMute, () async {
      if (!ref.read(voiceSessionProvider).isInVoice) {
        return false;
      }
      ref
          .read(voiceTransmitHoldProvider.notifier)
          .setPushToMuteHeld(held: true);
      return true;
    })
    ..register(KeybindAction.voiceToggleVad, () async {
      await ref.read(keybindPreferencesProvider.notifier).toggleTransmitMode();
      return true;
    })
    ..register(KeybindAction.voicePushToTalkPriority, () async {
      if (!ref.read(voicePushToTalkActiveProvider)) {
        return false;
      }
      ref.read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
      ref
          .read(voicePrioritySpeakerProvider.notifier)
          .setPrioritySpeakerHeld(held: true);
      return true;
    })
    ..register(KeybindAction.voicePriorityVad, () async {
      if (ref.read(voicePushToTalkActiveProvider)) {
        return false;
      }
      ref
          .read(voicePrioritySpeakerProvider.notifier)
          .setPrioritySpeakerHeld(held: true);
      return true;
    })
    ..registerRelease(KeybindAction.voicePushToTalk, () {
      ref.read(voiceTransmitHoldProvider.notifier).releasePushToTalk();
    })
    ..registerRelease(KeybindAction.voicePushToMute, () {
      ref
          .read(voiceTransmitHoldProvider.notifier)
          .setPushToMuteHeld(held: false);
    })
    ..registerRelease(KeybindAction.voicePushToTalkPriority, () {
      ref.read(voiceTransmitHoldProvider.notifier).releasePushToTalk();
      ref
          .read(voicePrioritySpeakerProvider.notifier)
          .setPrioritySpeakerHeld(held: false);
    })
    ..registerRelease(KeybindAction.voicePriorityVad, () {
      ref
          .read(voicePrioritySpeakerProvider.notifier)
          .setPrioritySpeakerHeld(held: false);
    })
    ..register(KeybindAction.messageEdit, () {
      return withFocusedMessage((Message message) {
        final ChatViewModel model = chat().read(chatViewModelProvider.notifier)
          ..startEdit(message);
        if (!model.isInlineEditActive) {
          composerFocus().requestComposerFocus();
        }
        return true;
      });
    })
    ..register(KeybindAction.messageReply, () {
      return withFocusedMessage((Message message) {
        chat().read(chatViewModelProvider.notifier).startReply(message);
        composerFocus().requestComposerFocus();
        return true;
      });
    })
    ..register(KeybindAction.messageDelete, () {
      return withFocusedMessage((Message message) async {
        if (!context.mounted) {
          return false;
        }
        await showDeleteMessageConfirmSheet(context, ref, message: message);
        return true;
      });
    })
    ..register(KeybindAction.messageMarkUnread, () {
      return withFocusedMessage((Message message) async {
        await chat()
            .read(chatViewModelProvider.notifier)
            .markMessageUnread(message.id);
        return true;
      });
    })
    ..register(KeybindAction.messagePin, () {
      return withFocusedMessage((Message message) async {
        if (!context.mounted) {
          return false;
        }
        if (message.isPinned) {
          await showUnpinMessageConfirmSheet(
            context,
            ref,
            channelId: message.channelId,
            messageId: message.id,
          );
        } else {
          await showPinMessageConfirmModal(context, ref, message: message);
        }
        return true;
      });
    })
    ..register(KeybindAction.messageReact, () async {
      if (focusedMessage() == null) {
        return false;
      }
      chat()
          .read(chatKeybindEffectsProvider.notifier)
          .emit(ChatKeybindEffect.addReaction);
      return true;
    })
    ..register(KeybindAction.messageForward, () {
      return withFocusedMessage((Message message) async {
        if (message.isPoll || !context.mounted) {
          return false;
        }
        await showForwardMessageSheet(context, message: message);
        return true;
      });
    })
    ..register(KeybindAction.messageSpeak, () {
      return withFocusedMessage((Message message) async {
        if (!context.mounted) {
          return false;
        }
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        final FluxerTtsService tts = ref.read(
          fluxerTtsServiceProvider.notifier,
        );
        if (!ref.read(fluxerTtsServiceProvider).isSpeakingMessage(message.id) &&
            !await tts.isSupported()) {
          ref
              .read(toastProvider.notifier)
              .show(
                FluxerToast(
                  message: l10n.accessibilityTtsUnsupportedDescription,
                  variant: FluxerToastVariant.warning,
                ),
              );
          return true;
        }
        final appearance = ref.read(appearancePreferencesProvider);
        await tts.speakMessage(
          message: message,
          rate: appearance.ttsRate,
          locale: formatTtsLocaleTag(ref.read(effectiveAppLocaleProvider)),
        );
        return true;
      });
    })
    ..register(KeybindAction.messageCopyText, () {
      return withFocusedMessage((Message message) async {
        final String text = message.content.trim();
        if (text.isEmpty || !context.mounted) {
          return false;
        }
        await copyToClipboard(context: context, value: text);
        return true;
      });
    })
    ..register(KeybindAction.messageReplyPrev, () async {
      final bool handled = stepAdjacentReply(ref, direction: -1);
      if (handled) {
        composerFocus().requestComposerFocus();
      }
      return handled;
    })
    ..register(KeybindAction.messageReplyNext, () async {
      final bool handled = stepAdjacentReply(ref, direction: 1);
      if (handled) {
        composerFocus().requestComposerFocus();
      }
      return handled;
    })
    ..register(KeybindAction.messageEditPrev, () async {
      final bool handled = stepAdjacentEdit(ref, direction: -1);
      if (handled) {
        composerFocus().requestComposerFocus();
      }
      return handled;
    })
    ..register(KeybindAction.messageEditNext, () async {
      final bool handled = stepAdjacentEdit(ref, direction: 1);
      if (handled) {
        composerFocus().requestComposerFocus();
      }
      return handled;
    })
    ..register(KeybindAction.messageBookmark, () {
      return withFocusedMessage((Message message) async {
        if (!message.isUserMessage ||
            !message.supportsInteractiveActions ||
            !context.mounted) {
          return false;
        }
        await toggleSavedMessageBookmark(
          ref: ref,
          l10n: FluxerLocalizations.of(context),
          channelId: message.channelId,
          messageId: message.id,
        );
        return true;
      });
    })
    ..register(KeybindAction.messageToggleEmbeds, () {
      return withFocusedMessage((Message message) async {
        if (!canToggleEmbedsFromKeybind(ref, message)) {
          return false;
        }
        await toggleMessageEmbedSuppression(ref: ref, message: message);
        return true;
      });
    })
    ..register(KeybindAction.messageCopyLink, () {
      return withFocusedMessage((Message message) async {
        if (!message.supportsInteractiveActions || !context.mounted) {
          return false;
        }
        await copyToClipboard(
          context: context,
          value: messageLink(
            channelId: message.channelId,
            messageId: message.id,
            guildId: ref
                .read(chatPanesProvider.notifier)
                .chatFor(message.channelId)
                .read(activeGuildIdProvider),
          ),
        );
        return true;
      });
    })
    ..register(KeybindAction.messageCopyId, () {
      return withFocusedMessage((Message message) async {
        if (!context.mounted) {
          return false;
        }
        await copyToClipboard(context: context, value: message.id);
        return true;
      });
    })
    ..register(KeybindAction.messageFocusTextarea, () async {
      ref.read(keyboardModeProvider.notifier).exit();
      chat().read(focusedMessageProvider.notifier).clear();
      composerFocus().requestComposerFocus();
      return true;
    })
    ..register(
      KeybindAction.navUnreadPrev,
      () => jumpUnread(previous: true, mentionsOnly: false),
    )
    ..register(
      KeybindAction.navUnreadNext,
      () => jumpUnread(previous: false, mentionsOnly: false),
    )
    ..register(
      KeybindAction.navMentionPrev,
      () => jumpUnread(previous: true, mentionsOnly: true),
    )
    ..register(
      KeybindAction.navMentionNext,
      () => jumpUnread(previous: false, mentionsOnly: true),
    );
  registerAppKeybindHandlers(ref: ref, context: context, registry: registry);
}

Future<List<QuickSwitcherUnreadChannel>> _loadUnread(WidgetRef ref) {
  final dmState = ref.read(dmViewModelProvider);
  return ref
      .read(quickSwitcherRepositoryProvider)
      .getUnreadChannels(
        currentUserId: ref.read(currentUserIdProvider),
        conversations: dmState.conversations,
      );
}
