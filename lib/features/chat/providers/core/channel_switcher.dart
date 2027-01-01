import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/draft_store.dart';
import 'package:fluxer_app/features/chat/providers/core/message_sync.dart';
import 'package:fluxer_app/features/chat/providers/core/pagination.dart';
import 'package:fluxer_app/features/chat/providers/core/parked_windows.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ChannelSwitcher {
  ChannelSwitcher(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? jumpHighlightTimer;

  ({String channelId, String? targetMessageId, bool loadMessages})?
  _switchInFlightRequest;

  Future<void>? _switchInFlightFuture;

  final Set<String> _channelPreloadsInFlight = <String>{};

  final Map<String, ChannelScrollAnchor? Function()> scrollAnchorSources =
      <String, ChannelScrollAnchor? Function()>{};

  ({String channelId, ChannelScrollAnchor anchor})? _restoredScrollAnchor;

  void registerScrollAnchorSource({
    required String channelId,
    required ChannelScrollAnchor? Function() read,
  }) {
    scrollAnchorSources[channelId] = read;
  }

  void unregisterScrollAnchorSource(ChannelScrollAnchor? Function() read) {
    scrollAnchorSources.removeWhere(
      (String _, ChannelScrollAnchor? Function() source) => source == read,
    );
  }

  /// Returns, once, the anchor saved when [channelId]'s window was parked.
  ChannelScrollAnchor? takeRestoredScrollAnchor(String channelId) {
    final ({String channelId, ChannelScrollAnchor anchor})? restored =
        _restoredScrollAnchor;
    if (restored == null || restored.channelId != channelId) {
      return null;
    }
    _restoredScrollAnchor = null;
    return restored.anchor;
  }

  void _offerRestoredScrollAnchor(
    String channelId,
    ParkedChannelWindow parked,
  ) {
    final ChannelScrollAnchor? anchor = parked.scrollAnchor;
    _restoredScrollAnchor = anchor == null
        ? null
        : (channelId: channelId, anchor: anchor);
  }

  void _bindIncomingChannelWindow({
    required String channelId,
    required bool loadMessages,
    required String? targetMessageId,
  }) {
    final ParkedChannelWindow? parked = _ctx.parked.parkedWindows[channelId];
    _restoredScrollAnchor = null;
    final bool restoreParked =
        loadMessages &&
        (targetMessageId == null || targetMessageId.isEmpty) &&
        parked != null &&
        parked.messages.isNotEmpty &&
        _ctx.parked.canRestoreParkedWindow(parked, channelId);
    if (restoreParked) {
      _offerRestoredScrollAnchor(channelId, parked);
      _replaceLiveWindow(
        channelId: channelId,
        messages: _ctx.outbox.mergeInFlightSends(channelId, parked.messages),
        isLoading: false,
        isSyncingMessages: false,
        hasMoreMessages: parked.hasMoreMessages,
        hasMoreNewerMessages: parked.hasMoreNewerMessages,
      );
      _ctx.sync.invalidateMessageCacheTrust();
      _deferMessageReferencesLoaded(
        channelId: channelId,
        messages: parked.messages,
      );
      return;
    }
    _replaceLiveWindow(
      channelId: channelId,
      messages: const <Message>[],
      isLoading: loadMessages,
      isSyncingMessages: false,
      hasMoreMessages: true,
      hasMoreNewerMessages: false,
    );
  }

  void _replaceLiveWindow({
    required String channelId,
    required List<Message> messages,
    required bool isLoading,
    required bool isSyncingMessages,
    required bool hasMoreMessages,
    required bool hasMoreNewerMessages,
  }) {
    final bool keepLiveDraft =
        state.channelId == channelId && state.editingMessage == null;
    final ComposerDraftMemo draft = keepLiveDraft
        ? (
            text: state.messageText,
            reply: state.replyingTo,
            replyMentioning: state.replyMentioning,
          )
        : _ctx.drafts.draftMemo[channelId] ?? kEmptyComposerDraft;
    if (!keepLiveDraft) {
      _ctx.drafts.boundDraft = (channelId: channelId, draft: draft);
    }
    state = _switchedChannelState(
      channelId: channelId,
      messages: messages,
      draft: (text: draft.text, reply: draft.reply),
      replyMentioning: draft.replyMentioning,
      scrollToBottomSignal: state.scrollToBottomSignal,
      isLoading: isLoading,
      isSyncingMessages: isSyncingMessages,
      isLoadingMore: false,
      isLoadingNewer: false,
      hasMoreMessages: hasMoreMessages,
      hasMoreNewerMessages: hasMoreNewerMessages,
      replaceWindow: true,
    );
  }

  bool _isBlankLoadingFor(String channelId) {
    return state.channelId == channelId &&
        state.messages.isEmpty &&
        state.isLoading;
  }

  ChatViewState _switchedChannelState({
    required String channelId,
    required List<Message> messages,
    required ({String text, Message? reply}) draft,
    required bool replyMentioning,
    required int scrollToBottomSignal,
    required bool isLoading,
    required bool isSyncingMessages,
    required bool isLoadingMore,
    required bool isLoadingNewer,
    required bool hasMoreMessages,
    required bool hasMoreNewerMessages,
    required bool replaceWindow,
    String? errorMessage,
  }) {
    jumpHighlightTimer?.cancel();
    jumpHighlightTimer = null;
    return ChatViewState(
      channelId: channelId,
      messages: messages,
      replyingTo: draft.reply,
      replyMentioning: replyMentioning,
      editingMessage: null,
      messageText: draft.text,
      scrollToBottomSignal: scrollToBottomSignal,
      isLoading: isLoading,
      isSyncingMessages: isSyncingMessages,
      isLoadingMore: isLoadingMore,
      isLoadingNewer: isLoadingNewer,
      hasMoreMessages: hasMoreMessages,
      hasMoreNewerMessages: hasMoreNewerMessages,
      windowEpoch: replaceWindow ? state.windowEpoch + 1 : state.windowEpoch,
      errorMessage: errorMessage,
      jumpHighlightSequence: state.jumpHighlightSequence,
    );
  }

  void setCollapsedGroupRevealed(String? groupKey) {
    final String? current = state.revealedCollapsedGroupKey;
    if (groupKey != null && groupKey == current) {
      state = state.copyWith(revealedCollapsedGroupKey: null);
      return;
    }
    state = state.copyWith(revealedCollapsedGroupKey: groupKey);
  }

  void revealCollapsedGroupForMessageIfNeeded(String messageId) {
    final String? groupKey = getCollapsedMessageGroupKey(
      messages: state.messages,
      messageId: messageId,
      context: ref.read(channelCollapseContextProvider),
    );
    if (groupKey == null) {
      return;
    }
    state = state.copyWith(revealedCollapsedGroupKey: groupKey);
  }

  void highlightJumpMessage(String messageId) {
    talker.debug('[ChatViewModel] highlightJumpMessage $messageId');
    jumpHighlightTimer?.cancel();
    jumpHighlightTimer = null;
    final int sequence = state.jumpHighlightSequence + 1;
    state = state.copyWith(
      highlightedMessageId: messageId,
      jumpHighlightSequence: sequence,
    );
  }

  void extendJumpHighlight(String messageId) {
    if (state.highlightedMessageId != messageId) {
      return;
    }
    _scheduleJumpHighlightClear(
      messageId: messageId,
      sequence: state.jumpHighlightSequence,
    );
  }

  void _scheduleJumpHighlightClear({
    required String messageId,
    required int sequence,
  }) {
    jumpHighlightTimer?.cancel();
    jumpHighlightTimer = Timer(_kJumpHighlightDuration, () {
      if (state.highlightedMessageId == messageId &&
          state.jumpHighlightSequence == sequence) {
        state = state.copyWith(highlightedMessageId: null);
      }
      jumpHighlightTimer = null;
    });
  }

  Future<void> preloadChannel(String channelId) async {
    if (channelId.isEmpty ||
        state.channelId == channelId ||
        _ctx.parked.parkedWindows.containsKey(channelId) ||
        !_channelPreloadsInFlight.add(channelId)) {
      return;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    final ResyncGenerations verifiedAt = _ctx.sync.currentResyncGenerations();
    bool parked = false;
    try {
      final (List<Message> cachedRows, bool hasUnread) = await (
        ref
            .read(messageRepositoryProvider)
            .getCachedMessages(channelId, limit: _kInitialPageSize)
            .then(
              (List<Message> rows) =>
                  _ctx.pagination.contiguousCachedTail(channelId, rows),
            ),
        _ctx.sync.channelHasNewUnreadMessages(channelId),
      ).wait;
      if (!ref.mounted || hasUnread || cachedRows.isEmpty) {
        return;
      }
      final List<Message> cached = mergeMentionHighlightFlags(
        cachedRows,
        currentUserId: currentUserId,
      );
      final (String? lastMessageId, _) = await (
        _ctx.pagination.channelLastMessagePointer(channelId),
        _ctx.realtime.warmWindowDisplay(channelId, cached),
      ).wait;
      final bool present =
          lastMessageId != null &&
          lastMessageId.isNotEmpty &&
          compareSnowflakeIds(lastMessageId, cached.last.id) == 0;
      if (!ref.mounted ||
          !present ||
          state.channelId == channelId ||
          _ctx.parked.parkedWindows.containsKey(channelId) ||
          ref.read(currentUserIdProvider) != currentUserId ||
          _ctx.sync.currentResyncGenerations() != verifiedAt) {
        return;
      }
      parked = true;
      _ctx.parked.parkedWindows[channelId] = ParkedChannelWindow(
        messages: List<Message>.unmodifiable(cached),
        hasMoreMessages: cached.first.type != messageTypeThreadStarterMessage,
        hasMoreNewerMessages: false,
        verifiedAt: verifiedAt,
        fromCache: true,
      );
      while (_ctx.parked.parkedWindows.length > _ctx.parked.limit) {
        _ctx.parked.dropParkedWindow(_ctx.parked.parkedWindows.keys.first);
      }
    } on Exception catch (e) {
      talker.debug('[ChatViewModel] preloadChannel failed: $e');
    } finally {
      _channelPreloadsInFlight.remove(channelId);
      if (!parked &&
          ref.mounted &&
          state.channelId != channelId &&
          !_ctx.parked.parkedWindows.containsKey(channelId)) {
        _ctx.displayWarmer.release(channelId);
      }
    }
  }

  void _putAway(String channelId) {
    _ctx.parked.parkLoadedWindow(channelId);
    _ctx.contiguity.invalidate();
    final String text = state.messageText;
    final Message? reply = state.replyingTo;
    final bool? replyMentioning = reply == null ? null : state.replyMentioning;
    _ctx.drafts.draftSaveTimer?.cancel();
    _ctx.drafts.draftSaveTimer = null;
    _ctx.reads.readAckRetryTimer?.cancel();
    _ctx.sync.clearSyncRetry();
    _ctx.reads.clearManualUnread(channelId);
    _ctx.reads.clearLoadedUnreadBoundaryKeys(channelId);
    if (state.editingMessage == null) {
      _ctx.drafts.draftMemo[channelId] = (
        text: text,
        reply: reply,
        replyMentioning: replyMentioning ?? false,
      );
      unawaited(
        _ctx.drafts.persistComposerDraftForChannel(
          channelId: channelId,
          content: text,
          reply: reply,
          replyMentioning: replyMentioning,
        ),
      );
    }
  }

  Future<void> leave() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    _ctx.channelSwitchGeneration++;
    _ctx.windowGeneration++;
    _switchInFlightRequest = null;
    _switchInFlightFuture = null;
    _ctx.pagination.userScrollActive = false;
    _ctx.sync.pendingSessionResync = false;
    _putAway(channelId);
    if (_ctx.realtime.armedSwap != null) {
      _ctx.realtime.armedSwap = null;
      _ctx.realtime.pumpRealtimeQueue();
    }
    ref.read(chatReadViewportProvider.notifier).setActiveChannel('');
    state = _switchedChannelState(
      channelId: '',
      messages: const <Message>[],
      draft: (text: '', reply: null),
      replyMentioning: false,
      scrollToBottomSignal: state.scrollToBottomSignal,
      isLoading: false,
      isSyncingMessages: false,
      isLoadingMore: false,
      isLoadingNewer: false,
      hasMoreMessages: true,
      hasMoreNewerMessages: false,
      replaceWindow: true,
    );
    await _ctx.drafts.flushPendingWrite(channelId);
  }

  Future<void> switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) {
    final request = (
      channelId: channelId,
      targetMessageId: targetMessageId,
      loadMessages: loadMessages,
    );
    final Future<void>? inFlight = _switchInFlightRequest == request
        ? _switchInFlightFuture
        : null;
    if (inFlight != null) {
      talker.debug(
        '[ChatViewModel] switchChannel joins in-flight channel=$channelId '
        'target=$targetMessageId',
      );
      return inFlight;
    }
    final Future<void> pending = _switchChannel(
      channelId,
      targetMessageId: targetMessageId,
      loadMessages: loadMessages,
    );
    _switchInFlightRequest = request;
    _switchInFlightFuture = pending;
    return pending.whenComplete(() {
      if (_switchInFlightFuture == pending) {
        _switchInFlightRequest = null;
        _switchInFlightFuture = null;
      }
    });
  }

  Future<void> _switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) async {
    talker.debug(
      '[ChatViewModel] switchChannel channel=$channelId '
      'target=$targetMessageId load=$loadMessages',
    );
    final Stopwatch switchStopwatch = Stopwatch()..start();
    final List<String> phaseMarks = <String>[];
    void mark(String name) {
      phaseMarks.add('$name@${switchStopwatch.elapsedMilliseconds}');
    }

    if (state.channelId == channelId &&
        targetMessageId != null &&
        state.isLoading &&
        state.highlightedMessageId == targetMessageId) {
      return;
    }
    if (state.channelId == channelId &&
        targetMessageId == null &&
        loadMessages &&
        (state.isLoading || state.isSyncingMessages) &&
        (state.messages.isNotEmpty || state.highlightedMessageId != null)) {
      return;
    }
    _ctx.pagination.userScrollActive = false;
    _ctx.sync.pendingSessionResync = false;
    final int switchGeneration = ++_ctx.channelSwitchGeneration;
    bool isCurrentSwitch() => switchGeneration == _ctx.channelSwitchGeneration;
    int? cacheFetchOrdinal;
    int? cacheSwapToken;
    try {
      final String? currentUserId = ref.read(currentUserIdProvider);
      if (isPersonalNotesChannelRoute(
        channelId: channelId,
        currentUserId: currentUserId,
      )) {
        await ref
            .read(dmRepositoryProvider)
            .ensurePersonalNotesChannel(channelId);
        if (!isCurrentSwitch()) {
          return;
        }
      }
      ref.read(chatReadViewportProvider.notifier).setActiveChannel(channelId);
      if (loadMessages) {
        _ctx.reads.stickySnapshotArmed = true;
      }
      final String previousChannelId = state.channelId;
      final bool isChannelChange = previousChannelId != channelId;
      if (isChannelChange) {
        if (previousChannelId.isNotEmpty) {
          _putAway(previousChannelId);
        } else if (state.messages.isNotEmpty) {
          _ctx.contiguity.invalidate();
        }
        _ctx.windowGeneration++;
        if (_ctx.realtime.armedSwap != null) {
          _ctx.realtime.armedSwap = null;
          _ctx.realtime.pumpRealtimeQueue();
        }
        _bindIncomingChannelWindow(
          channelId: channelId,
          loadMessages: loadMessages,
          targetMessageId: targetMessageId,
        );
      }
      final Future<ComposerDraftMemo> draftFuture = _ctx.drafts
          .readComposerDraft(channelId);
      if (!loadMessages) {
        final loadedDraft = await draftFuture;
        if (!isCurrentSwitch()) {
          return;
        }
        mark('draft');
        if (isChannelChange) {
          _ctx.drafts.applyComposerDraftIfCurrent(
            channelId: channelId,
            draft: (text: loadedDraft.text, reply: loadedDraft.reply),
            replyMentioning: loadedDraft.replyMentioning,
          );
          return;
        }
        state = _switchedChannelState(
          channelId: channelId,
          messages: state.messages,
          draft: (text: loadedDraft.text, reply: loadedDraft.reply),
          replyMentioning: loadedDraft.replyMentioning,
          scrollToBottomSignal: state.scrollToBottomSignal,
          isLoading: false,
          isSyncingMessages: false,
          isLoadingMore: false,
          isLoadingNewer: false,
          hasMoreMessages: state.hasMoreMessages,
          hasMoreNewerMessages: state.hasMoreNewerMessages,
          replaceWindow: false,
        );
        return;
      }
      final Future<void> draftApplied = _ctx.drafts.applyReadComposerDraft(
        channelId: channelId,
        draftFuture: draftFuture,
        isCurrentSwitch: isCurrentSwitch,
        mark: mark,
      );
      if (targetMessageId != null) {
        if (state.channelId == channelId &&
            state.isLoading &&
            !isChannelChange &&
            state.highlightedMessageId == targetMessageId) {
          talker.debug(
            '[ChatViewModel] target load already in progress channel=$channelId',
          );
          return;
        }
        if (state.channelId == channelId &&
            !isChannelChange &&
            !state.isLoading &&
            !state.isSyncingMessages &&
            state.messages.any((Message m) => m.id == targetMessageId)) {
          talker.debug(
            '[ChatViewModel] target already in memory channel=$channelId '
            'target=$targetMessageId',
          );
          highlightJumpMessage(targetMessageId);
          _ctx.navigation.scrollToMessage(targetMessageId);
          return;
        }
        if (!_isBlankLoadingFor(channelId)) {
          _replaceLiveWindow(
            channelId: channelId,
            messages: const <Message>[],
            isLoading: true,
            isSyncingMessages: false,
            hasMoreMessages: true,
            hasMoreNewerMessages: false,
          );
        }
        highlightJumpMessage(targetMessageId);
        await _ctx.sync.loadMessages(
          channelId,
          targetMessageId: targetMessageId,
          shouldApplyResult: isCurrentSwitch,
        );
        await draftApplied;
        if (isCurrentSwitch() && state.channelId == channelId) {
          talker.debug(
            '[ChatViewModel] target loaded; _ctx.navigation.scrollToMessage '
            'channel=$channelId target=$targetMessageId',
          );
          _ctx.navigation.scrollToMessage(targetMessageId);
        } else {
          talker.debug(
            '[ChatViewModel] target load superseded; skip scroll '
            'channel=$channelId target=$targetMessageId',
          );
        }
        return;
      }
      if (state.channelId == channelId &&
          (state.isLoading || state.isSyncingMessages) &&
          !isChannelChange &&
          state.messages.isNotEmpty) {
        return;
      }
      if (!isChannelChange &&
          state.messages.isNotEmpty &&
          !state.messageLoadFailed) {
        if (!_ctx.sync.messagesNeedResync(channelId)) {
          return;
        }
        state = state.copyWith(isSyncingMessages: true);
        unawaited(
          _ctx.sync.refreshMessagesFromNetwork(
            channelId,
            shouldApplyResult: isCurrentSwitch,
            isDirectLatestLoad: false,
            preserveLoadedWindow: true,
          ),
        );
        return;
      }
      final repo = ref.read(messageRepositoryProvider);
      final int cacheOrdinal = _ctx.mutations.beginPageFetch();
      cacheFetchOrdinal = cacheOrdinal;
      cacheSwapToken = _ctx.realtime.armWindowSwap(channelId);
      final Future<bool> unreadFuture = _ctx.sync.channelHasNewUnreadMessages(
        channelId,
      );
      final Future<List<Message>> cacheFuture = repo
          .getCachedMessages(channelId, limit: _kInitialPageSize)
          .then(
            (List<Message> rows) =>
                _ctx.pagination.contiguousCachedTail(channelId, rows),
          );
      final Future<db.Channel?> channelRowFuture = ref
          .read(fluxerDatabaseProvider)
          .channelDao
          .getChannelById(channelId);
      final ParkedChannelWindow? parked = _ctx.parked.parkedWindows[channelId];
      if (parked != null && parked.messages.isNotEmpty) {
        final Future<void> parkedWarm = _ctx.realtime.warmWindowDisplay(
          channelId,
          parked.messages,
        );
        final bool hasUnread = await unreadFuture;
        if (!isCurrentSwitch()) {
          return;
        }
        if (!hasUnread) {
          mark('reads');
          final bool restoreParked =
              _ctx.parked.canRestoreParkedWindow(parked, channelId) ||
              await _ctx.pagination.loadedWindowIsPresent(parked.messages);
          if (!isCurrentSwitch()) {
            return;
          }
          if (restoreParked) {
            await parkedWarm;
            if (!isCurrentSwitch()) {
              return;
            }
            final bool proveTailFromLatestPage =
                parked.fromCache &&
                !parked.hasMoreNewerMessages &&
                _ctx.sync.messagesNeedResync(channelId);
            final bool willRefresh =
                proveTailFromLatestPage ||
                _ctx.sync.shouldRefreshChannelFromNetwork(channelId);
            if (state.messages.isEmpty ||
                chatWindowMismatchesChannel(
                  expectedChannelId: channelId,
                  channelId: state.channelId,
                  messages: state.messages,
                )) {
              _offerRestoredScrollAnchor(channelId, parked);
              _replaceLiveWindow(
                channelId: channelId,
                messages: _ctx.mutations.finalizeLoadedMessages(
                  channelId,
                  parked.messages,
                  cacheOrdinal,
                ),
                isLoading: false,
                isSyncingMessages: willRefresh,
                hasMoreMessages: parked.hasMoreMessages,
                hasMoreNewerMessages: parked.hasMoreNewerMessages,
              );
              _ctx.sync.invalidateMessageCacheTrust();
              _deferMessageReferencesLoaded(
                channelId: channelId,
                messages: parked.messages,
              );
            } else if (willRefresh && !state.isSyncingMessages) {
              state = state.copyWith(isSyncingMessages: true);
            }
            if (willRefresh) {
              unawaited(
                _ctx.sync.refreshMessagesFromNetwork(
                  channelId,
                  isDirectLatestLoad: proveTailFromLatestPage,
                  preserveLoadedWindow: !proveTailFromLatestPage,
                  shouldApplyResult: isCurrentSwitch,
                ),
              );
            }
            await draftApplied;
            return;
          }
        }
      }
      final (List<Message> cachedRows, bool hasUnread) = await (
        cacheFuture,
        unreadFuture,
      ).wait;
      if (!isCurrentSwitch()) {
        return;
      }
      mark('reads');
      final cached = mergeMentionHighlightFlags(
        cachedRows,
        currentUserId: currentUserId,
      );
      if (cached.isNotEmpty && !hasUnread) {
        final Future<void> cachedWarm = _ctx.realtime.warmWindowDisplay(
          channelId,
          cached,
        );
        final bool cachePresent = await _ctx.pagination.loadedWindowIsPresent(
          cached,
        );
        if (!isCurrentSwitch() || state.channelId != channelId) {
          return;
        }
        if (cachePresent) {
          await cachedWarm;
          if (!isCurrentSwitch() || state.channelId != channelId) {
            return;
          }
          final bool incompleteCache = cached.length < kPageSize;
          // Only a latest page can refute a tail deleted while offline: https://feedback.fluxer.com/p/1863
          final bool proveTailFromLatestPage = _ctx.sync.messagesNeedResync(
            channelId,
          );
          final bool willRefresh =
              incompleteCache ||
              proveTailFromLatestPage ||
              _ctx.sync.shouldRefreshChannelFromNetwork(channelId);
          _replaceLiveWindow(
            channelId: channelId,
            messages: _ctx.mutations.finalizeLoadedMessages(
              channelId,
              cached,
              cacheOrdinal,
            ),
            isLoading: false,
            isSyncingMessages: willRefresh,
            hasMoreMessages:
                cached.first.type != messageTypeThreadStarterMessage,
            hasMoreNewerMessages: false,
          );
          _ctx.sync.invalidateMessageCacheTrust();
          _deferMessageReferencesLoaded(channelId: channelId, messages: cached);
          if (willRefresh) {
            unawaited(
              _ctx.sync.refreshMessagesFromNetwork(
                channelId,
                isDirectLatestLoad: incompleteCache || proveTailFromLatestPage,
                preserveLoadedWindow:
                    !incompleteCache && !proveTailFromLatestPage,
                shouldApplyResult: isCurrentSwitch,
              ),
            );
          }
          await draftApplied;
          return;
        }
      }
      if (state.channelId != channelId) {
        return;
      }
      final db.Channel? channelRow = await channelRowFuture;
      if (!isCurrentSwitch() || state.channelId != channelId) {
        return;
      }
      if (cached.isEmpty &&
          !hasUnread &&
          channelRow != null &&
          channelRow.lastMessageId == null) {
        _replaceLiveWindow(
          channelId: channelId,
          messages: _ctx.mutations.finalizeLoadedMessages(
            channelId,
            const <Message>[],
            cacheOrdinal,
          ),
          isLoading: false,
          isSyncingMessages: false,
          hasMoreMessages: false,
          hasMoreNewerMessages: false,
        );
        unawaited(
          _ctx.sync.refreshMessagesFromNetwork(
            channelId,
            isDirectLatestLoad: true,
            shouldApplyResult: isCurrentSwitch,
          ),
        );
        await draftApplied;
        return;
      }
      Future<bool> showStoredHistory({required bool isSyncing}) =>
          _showStoredHistory(
            channelId,
            fetchOrdinal: cacheOrdinal,
            currentUserId: currentUserId,
            isSyncing: isSyncing,
            stillCurrent: () =>
                isCurrentSwitch() && state.channelId == channelId,
          );
      if (isLinkDown(ref) && await showStoredHistory(isSyncing: true)) {
        unawaited(
          _ctx.sync.refreshMessagesFromNetwork(
            channelId,
            isDirectLatestLoad: true,
            shouldApplyResult: isCurrentSwitch,
          ),
        );
        await draftApplied;
        return;
      }
      if (!isCurrentSwitch() || state.channelId != channelId) {
        return;
      }
      if (!_isBlankLoadingFor(channelId)) {
        _replaceLiveWindow(
          channelId: channelId,
          messages: const <Message>[],
          isLoading: true,
          isSyncingMessages: false,
          hasMoreMessages: true,
          hasMoreNewerMessages: false,
        );
      }
      String? aroundUnreadId;
      if (hasUnread) {
        final db.ReadState? unreadReadState = await _ctx.sync
            .effectiveReadState(channelId);
        if (!isCurrentSwitch()) {
          return;
        }
        final String? ack = unreadReadState?.lastMessageId;
        if (ack != null && ack.isNotEmpty) {
          aroundUnreadId = ack;
        }
      }
      mark('ack');
      await _ctx.sync.refreshMessagesFromNetwork(
        channelId,
        showLoadingSpinner: true,
        aroundMessageId: aroundUnreadId,
        isDirectLatestLoad: aroundUnreadId == null,
        shouldApplyResult: isCurrentSwitch,
      );
      mark('net');
      if (isCurrentSwitch() &&
          state.channelId == channelId &&
          state.messages.isEmpty &&
          state.messageLoadFailed &&
          _ctx.sync.syncRetryTimer != null) {
        await showStoredHistory(isSyncing: false);
      }
      await draftApplied;
    } finally {
      if (cacheFetchOrdinal != null) {
        _ctx.mutations.endPageFetch(cacheFetchOrdinal);
      }
      if (cacheSwapToken != null) {
        await _ctx.realtime.disarmWindowSwap(cacheSwapToken);
      }
      if (isCurrentSwitch()) {
        _ctx.outbox.flushQueuedSends();
      }
      debugPrint(
        '[ChatViewModel] switchChannel($channelId) completed in '
        '${switchStopwatch.elapsedMilliseconds}ms'
        '${phaseMarks.isEmpty ? '' : ' [${phaseMarks.join(' ')}]'}',
      );
    }
  }

  Future<bool> _showStoredHistory(
    String channelId, {
    required int fetchOrdinal,
    required String? currentUserId,
    required bool isSyncing,
    required bool Function() stillCurrent,
  }) async {
    final List<Message> stored = mergeMentionHighlightFlags(
      await _ctx.pagination.newestStoredRun(
        channelId,
        limit: _kInitialPageSize,
      ),
      currentUserId: currentUserId,
    );
    if (stored.isEmpty || !stillCurrent()) {
      return false;
    }
    final bool reachesTail = await _ctx.pagination.loadedWindowIsPresent(
      stored,
    );
    await _ctx.realtime.warmWindowDisplay(channelId, stored);
    if (!stillCurrent()) {
      return false;
    }
    _replaceLiveWindow(
      channelId: channelId,
      messages: _ctx.mutations.finalizeLoadedMessages(
        channelId,
        stored,
        fetchOrdinal,
      ),
      isLoading: false,
      isSyncingMessages: isSyncing,
      hasMoreMessages: stored.first.type != messageTypeThreadStarterMessage,
      hasMoreNewerMessages: !reachesTail,
    );
    _ctx.sync.invalidateMessageCacheTrust();
    _deferMessageReferencesLoaded(channelId: channelId, messages: stored);
    return true;
  }

  void _deferMessageReferencesLoaded({
    required String channelId,
    required List<Message> messages,
    List<Message>? embeddedReplyParents,
  }) {
    scheduleMicrotask(() async {
      if (!ref.mounted || state.channelId != channelId) {
        return;
      }
      await _ctx.realtime.onMessageBatchLoaded(
        channelId: channelId,
        messages: messages,
        embeddedReplyParents: embeddedReplyParents ?? const <Message>[],
      );
    });
  }

  void reset() {
    _restoredScrollAnchor = null;
    _switchInFlightRequest = null;
    _switchInFlightFuture = null;
  }
}

const _kInitialPageSize = 50;

const _kJumpHighlightDuration = Duration(milliseconds: 2000);
