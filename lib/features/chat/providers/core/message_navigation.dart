import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/pagination.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_reply_preference_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MessageNavigation {
  MessageNavigation(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  String? userComposerModeMessageId;

  void startReply(Message message) {
    unawaited(_startReply(message));
  }

  Future<void> _startReply(Message message) async {
    final Message? editing = state.editingMessage;
    if (editing != null && !await _ctx.drafts.endEditRestoringDraft(editing)) {
      return;
    }
    final String channelId = state.channelId;
    final bool replyMentioning = await defaultReplyMentionFor(
      message: message,
      channelId: channelId,
    );
    userComposerModeMessageId = message.id;
    state = state.copyWith(
      replyingTo: message,
      replyMentioning: replyMentioning,
      editingMessage: null,
    );
    unawaited(_ctx.drafts.flushComposerDraftSave());
  }

  bool takeUserComposerModeChange(String messageId) {
    if (userComposerModeMessageId != messageId) {
      return false;
    }
    userComposerModeMessageId = null;
    return true;
  }

  void setReplyMentioning({required bool mentioning}) {
    if (state.replyMentioning == mentioning) {
      return;
    }
    state = state.copyWith(replyMentioning: mentioning);
    unawaited(_ctx.drafts.flushComposerDraftSave());
  }

  void cancelReply() {
    state = state.copyWith(replyingTo: null, replyMentioning: false);
    unawaited(_ctx.drafts.flushComposerDraftSave());
  }

  Future<void> prepareReplyInChannel(Message message) async {
    final String channelId = message.channelId;
    if (state.channelId == channelId) {
      await _startReply(message);
      return;
    }
    final ({String text, Message? reply, bool? replyMentioning}) draft =
        await _ctx.drafts.loadComposerDraft(channelId);
    await _ctx.drafts.persistComposerDraftForChannel(
      channelId: channelId,
      content: draft.text,
      reply: message,
      replyMentioning: await defaultReplyMentionFor(
        message: message,
        channelId: channelId,
      ),
    );
  }

  Future<bool> defaultReplyMentionFor({
    required Message message,
    required String channelId,
  }) async {
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final String? guildId = await guildIdForChannel(channelId);
    final String? currentUserId = ref.read(currentUserIdProvider);
    final bool isOwnMessage =
        currentUserId != null && message.authorId == currentUserId;
    final MentionReplyPreferences preference =
        await resolveMentionReplyPreferenceFromDb(
          database: database,
          authorId: message.authorId,
          guildId: guildId,
        );
    return getDefaultReplyMention(
      isOwnMessage: isOwnMessage,
      guildId: guildId,
      preference: preference,
    );
  }

  Future<String?> guildIdForChannel(String channelId) async {
    if (channelId.isEmpty) {
      return null;
    }
    final db.Channel? channel = await ref
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(channelId);
    final String guildId = channel?.guildId ?? '';
    if (guildId.isEmpty) {
      return null;
    }
    return guildId;
  }

  void scrollToMessage(String messageId) {
    talker.debug('[ChatViewModel] scrollToMessage $messageId');
    _ctx.switcher.revealCollapsedGroupForMessageIfNeeded(messageId);
    final version = (state.scrollToMessageSignal?.$2 ?? 0) + 1;
    state = state.copyWith(scrollToMessageSignal: (messageId, version));
  }

  void scrollToBottom() {
    state = state.copyWith(
      scrollToBottomSignal: state.scrollToBottomSignal + 1,
    );
  }

  int scrollToBottomSignalAfterSend() {
    final bool scrollOnSend = ref
        .read(advancedPreferencesProvider)
        .scrollToBottomOnMessageSend;
    if (!scrollOnSend) {
      return state.scrollToBottomSignal;
    }
    return state.scrollToBottomSignal + 1;
  }

  Future<void> goToRepliedMessage({
    required String channelId,
    required String messageId,
  }) async {
    if (channelId != state.channelId) {
      await _navigateToChannelMessage(
        channelId: channelId,
        messageId: messageId,
      );
      return;
    }
    _ctx.switcher.highlightJumpMessage(messageId);
    if (state.messages.any((Message m) => m.id == messageId)) {
      scrollToMessage(messageId);
      return;
    }
    final int jumpGeneration = ++_ctx.channelSwitchGeneration;
    _ctx.windowGeneration++;
    bool isCurrentJump() =>
        jumpGeneration == _ctx.channelSwitchGeneration &&
        state.channelId == channelId;
    final int swapToken = _ctx.realtime.armWindowSwap(channelId);
    final int fetchOrdinal = _ctx.mutations.beginPageFetch();
    state = state.copyWith(isSyncingMessages: true);
    try {
      const int aroundLimit = kPageSize;
      final page = await ref
          .read(messageRepositoryProvider)
          .loadMessagePage(
            channelId: channelId,
            around: messageId,
            limit: aroundLimit,
          );
      if (!isCurrentJump()) {
        return;
      }
      if (page.messages.isEmpty) {
        return;
      }
      final bool aroundTargetMissing = !page.messages.any(
        (Message message) => message.id == messageId,
      );
      if (aroundTargetMissing) {
        talker.warning(
          '[ChatViewModel] around target $messageId '
          'not found in response channel=$channelId '
          'pageSize=${page.messages.length}',
        );
      }
      final ({bool hasMoreNewer, bool needsTailProbe}) newerConsult = await _ctx
          .pagination
          .hasNewerMessagesThanChannel(
            page.messages.last.id,
            detachedWindow: !aroundPageReachesLiveTail(
              anchorId: messageId,
              page: page.messages,
              limit: aroundLimit,
            ),
          );
      final bool hasMoreNewer = newerConsult.hasMoreNewer;
      if (!isCurrentJump()) {
        return;
      }
      await _ctx.realtime.hydrateMembersForLoadedMessages(
        channelId,
        page.messages,
        embeddedReplyParents: page.embeddedReplyParents,
      );
      if (!isCurrentJump()) {
        return;
      }
      final bool applied = await _ctx.realtime.commitWindowSwap(
        swapToken,
        channelId,
        fetchOrdinal,
        isCurrentJump,
        () {
          state = state.copyWith(
            write: (
              messages: _ctx.mutations.finalizeLoadedMessages(
                channelId,
                page.messages,
                fetchOrdinal,
              ),
              origin: MessagesOrigin.windowSwap,
            ),
            hasMoreMessages:
                aroundTargetMissing || page.messages.length >= kPageSize,
            hasMoreNewerMessages: hasMoreNewer,
            windowEpoch: state.windowEpoch + 1,
            isLoading: false,
          );
          _ctx.contiguity.setVerified(channelId, page.messages);
          _ctx.contiguityTrusted = true;
        },
      );
      if (!applied || !isCurrentJump()) {
        return;
      }
      _ctx.realtime.notifyMessageReferencesLoaded(
        channelId: channelId,
        messages: state.messages,
        embeddedReplyParents: page.embeddedReplyParents,
      );
      if (newerConsult.needsTailProbe) {
        _ctx.pagination.confirmProvisionalTail(channelId);
      }
      scrollToMessage(messageId);
    } on Exception catch (e) {
      debugPrint('[ChatViewModel] Failed to jump to replied message: $e');
    } finally {
      _ctx.mutations.endPageFetch(fetchOrdinal);
      await _ctx.realtime.disarmWindowSwap(swapToken);
      if (isCurrentJump() && (state.isSyncingMessages || state.isLoading)) {
        state = state.copyWith(isSyncingMessages: false, isLoading: false);
      }
    }
  }

  Future<void> jumpToFirstUnread() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    final db.ReadState? readState = await _ctx.sync.effectiveReadState(
      channelId,
    );
    final String? inWindow = _ctx.reads.firstUnreadForCurrentMessages(
      readState: readState,
    );
    if (inWindow != null) {
      _ctx.switcher.highlightJumpMessage(inWindow);
      scrollToMessage(inWindow);
      return;
    }
    final String? ack = readState?.lastMessageId;
    if (ack == null || ack.isEmpty) {
      return;
    }
    await goToRepliedMessage(channelId: channelId, messageId: ack);
    if (state.channelId != channelId ||
        state.messages.any((Message m) => m.id == ack)) {
      return;
    }
    final String? nearestNewer = oldestUnreadMessageId(
      messageIds: _ctx.reads.serverBackedMessageIds(),
      ackLastMessageId: ack,
    );
    if (nearestNewer != null) {
      _ctx.switcher.highlightJumpMessage(nearestNewer);
      scrollToMessage(nearestNewer);
    }
  }

  Future<void> _navigateToChannelMessage({
    required String channelId,
    required String messageId,
  }) async {
    await navigateToChannelMessage(
      ref: ref,
      channelId: channelId,
      messageId: messageId,
    );
  }

  void clearErrorMessage() {
    if (state.errorMessage == null) {
      return;
    }
    state = state.copyWith(errorMessage: null);
  }

  Future<void> retryLoadMessages() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    state = state.copyWith(messageLoadFailed: false);
    await _ctx.sync.refreshMessagesFromNetwork(
      channelId,
      showLoadingSpinner: true,
      isDirectLatestLoad: true,
    );
  }

  Future<void> retryFailedMessages() async {
    if (state.channelId.isEmpty) {
      return;
    }
    if (state.messages.isEmpty) {
      await retryLoadMessages();
      return;
    }
    if (state.hasMoreMessages) {
      await _ctx.pagination.loadMore();
      return;
    }
    if (state.hasMoreNewerMessages) {
      await _ctx.pagination.loadNewer();
      return;
    }
    await retryLoadMessages();
  }

  Future<void> reloadCurrentChannel() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    await _ctx.sync.refreshMessagesFromNetwork(
      channelId,
      showLoadingSpinner: true,
      isDirectLatestLoad: true,
    );
  }
}
