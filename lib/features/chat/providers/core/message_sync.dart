import 'dart:async';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/api/service_unavailable.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/pagination.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MessageSync {
  MessageSync(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? syncRetryTimer;

  int _syncRetryAttempt = 0;

  final Random _syncRetryRandom = Random();

  bool pendingSessionResync = false;

  bool _reconcileInFlight = false;

  int foregroundResyncGeneration = 0;

  int connectivityGapGeneration = 0;

  final Map<String, int> _lastReconciledGatewayGenerationByChannel =
      <String, int>{};

  final Map<String, int> _lastReconciledForegroundGenerationByChannel =
      <String, int>{};

  final Map<String, int> _lastReconciledConnectivityGapGenerationByChannel =
      <String, int>{};

  final Map<String, DateTime> _lastNetworkRefreshByChannel =
      <String, DateTime>{};

  Future<void> refreshAfterSessionRecovery() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    if (state.isLoading || state.isSyncingMessages) {
      pendingSessionResync = true;
      return;
    }
    await reconcileCurrentChannelFromNetwork();
  }

  Future<void> reconcileCurrentChannelFromNetwork() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    if (state.isLoading || state.isSyncingMessages) {
      pendingSessionResync = true;
      return;
    }
    if (_ctx.pagination.userScrollActive) {
      pendingSessionResync = true;
      return;
    }
    final int windowGeneration = _ctx.windowGeneration;
    final int switchGeneration = _ctx.channelSwitchGeneration;
    bool stillOurs() =>
        windowGeneration == _ctx.windowGeneration &&
        switchGeneration == _ctx.channelSwitchGeneration &&
        state.channelId == channelId;
    _lastNetworkRefreshByChannel.remove(channelId);
    _reconcileInFlight = true;
    state = state.copyWith(isSyncingMessages: true);
    final bool loadLatestTail =
        ref.read(chatReadViewportProvider).nearLoadedTail &&
        !state.hasMoreNewerMessages;
    try {
      if (loadLatestTail) {
        await refreshMessagesFromNetwork(
          channelId,
          isDirectLatestLoad: true,
          onApplied: _ctx.navigation.scrollToBottom,
        );
      } else {
        await refreshMessagesFromNetwork(
          channelId,
          isDirectLatestLoad: false,
          preserveLoadedWindow: state.messages.isNotEmpty,
        );
      }
    } finally {
      _reconcileInFlight = false;
      if (stillOurs() && state.isSyncingMessages) {
        state = state.copyWith(isSyncingMessages: false);
      }
      if (pendingSessionResync) {
        pendingSessionResync = false;
        if (messagesNeedResync(channelId)) {
          unawaited(reconcileCurrentChannelFromNetwork());
        }
      }
    }
  }

  void onSessionNeedsMessageResync() {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    _lastNetworkRefreshByChannel.remove(channelId);
    if (state.isLoading || state.isSyncingMessages) {
      pendingSessionResync = true;
      return;
    }
    unawaited(reconcileCurrentChannelFromNetwork());
  }

  void _scheduleSyncRetry(String channelId) {
    syncRetryTimer?.cancel();
    _syncRetryAttempt += 1;
    syncRetryTimer = Timer(
      jitteredBackoff(
        attempt: _syncRetryAttempt,
        base: _kSyncRetryBaseDelay,
        cap: _kSyncRetryMaxDelay,
        random: _syncRetryRandom,
      ),
      () {
        syncRetryTimer = null;
        if (ref.mounted && state.channelId == channelId) {
          onSessionNeedsMessageResync();
        }
      },
    );
  }

  void resumePendingSyncRetry() {
    final Timer? timer = syncRetryTimer;
    if (timer == null) {
      return;
    }
    timer.cancel();
    syncRetryTimer = null;
    onSessionNeedsMessageResync();
  }

  void clearSyncRetry() {
    syncRetryTimer?.cancel();
    syncRetryTimer = null;
    _syncRetryAttempt = 0;
  }

  bool gatewayAwaitsFreshSession() {
    try {
      return ref.read(gatewayConnectionProvider).isReconnectSuspended;
    } on Object {
      return false;
    }
  }

  bool shouldResyncAfterForegroundReturn() {
    try {
      final GatewayConnection connection = ref.read(gatewayConnectionProvider);
      if (connection.isReconnectSuspended) {
        return true;
      }
      if (connection.state == GatewayState.connected &&
          !connection.isLikelyStale) {
        return false;
      }
    } on Object {
      return true;
    }
    return true;
  }

  List<Message> _withMentionHighlightFlags(List<Message> messages) {
    final String? currentUserId = ref.read(currentUserIdProvider);
    List<Message>? out;
    for (int i = 0; i < messages.length; i += 1) {
      final Message merged = mergeMentionHighlightFlag(
        incoming: messages[i],
        currentUserId: currentUserId,
      );
      if (!identical(merged, messages[i])) {
        out ??= List<Message>.from(messages);
        out[i] = merged;
      }
    }
    return out ?? messages;
  }

  Future<void> loadMessages(
    String channelId, {
    String? targetMessageId,
    bool Function()? shouldApplyResult,
  }) async {
    await refreshMessagesFromNetwork(
      channelId,
      targetMessageId: targetMessageId,
      isDirectLatestLoad: false,
      showLoadingSpinner: true,
      shouldApplyResult: shouldApplyResult,
    );
  }

  Future<void> refreshMessagesFromNetwork(
    String channelId, {
    required bool isDirectLatestLoad,
    String? targetMessageId,
    String? aroundMessageId,
    bool showLoadingSpinner = false,
    int limit = kPageSize,
    bool Function()? shouldApplyResult,
    bool preserveLoadedWindow = false,
    VoidCallback? onApplied,
  }) async {
    final int windowGeneration = _ctx.windowGeneration;
    final int switchGeneration = _ctx.channelSwitchGeneration;
    bool shouldApply() =>
        windowGeneration == _ctx.windowGeneration &&
        (shouldApplyResult?.call() ?? true);
    bool stillCurrent() =>
        shouldApply() &&
        switchGeneration == _ctx.channelSwitchGeneration &&
        state.channelId == channelId;
    if (showLoadingSpinner) {
      if (!shouldApply()) {
        return;
      }
      state = state.copyWith(
        isLoading: true,
        isSyncingMessages: false,
        errorMessage: null,
        messageLoadFailed: false,
      );
    }
    final ResyncGenerations fetchGenerations = currentResyncGenerations();
    final bool resyncRequested = messagesNeedResync(channelId);
    final int swapToken = _ctx.realtime.armWindowSwap(channelId);
    bool ownsSwap() {
      final bool owns = _ctx.realtime.armedSwap?.token == swapToken;
      if (!owns && resyncRequested && targetMessageId == null) {
        pendingSessionResync = true;
      }
      return owns;
    }

    final int fetchOrdinal = _ctx.mutations.beginPageFetch();
    try {
      final String? effectiveAroundMessageId =
          targetMessageId ?? aroundMessageId;
      final int effectiveLimit = limit;
      final repo = ref.read(messageRepositoryProvider);
      MessageListLoadResult page;
      List<List<Message>>? reconcilePages;
      bool isLatestPage = false;
      if (preserveLoadedWindow &&
          state.messages.isNotEmpty &&
          effectiveAroundMessageId == null) {
        final List<VisibleWindowReconcileParams> windowParamsList =
            reconcileParamsListForVisibleWindow(window: state.messages);
        if (windowParamsList.isNotEmpty) {
          final _ReconcilePages loaded = await _loadReconcilePages(
            repo: repo,
            channelId: channelId,
            paramsList: windowParamsList,
          );
          page = loaded.merged;
          reconcilePages = loaded.pages;
          if (page.messages.isEmpty) {
            reconcilePages = null;
            page = await repo.loadMessagePage(
              channelId: channelId,
              limit: effectiveLimit,
            );
            isLatestPage = true;
          }
        } else {
          page = await repo.loadMessagePage(
            channelId: channelId,
            limit: effectiveLimit,
          );
          isLatestPage = true;
        }
      } else {
        page = await repo.loadMessagePage(
          channelId: channelId,
          around: effectiveAroundMessageId,
          limit: effectiveLimit,
        );
        isLatestPage = effectiveAroundMessageId == null;
      }
      if (!stillCurrent() || !ownsSwap()) {
        return;
      }
      bool emptyLatestRescued = false;
      int effectiveFetchOrdinal = fetchOrdinal;
      if (isDirectLatestLoad && page.messages.isEmpty) {
        final String? pointer = await _ctx.pagination.channelLastMessagePointer(
          channelId,
        );
        if (pointer != null && pointer.isNotEmpty) {
          final int rescueOrdinal = _ctx.mutations.beginPageFetch();
          try {
            final MessageListLoadResult rescuePage = await repo.loadMessagePage(
              channelId: channelId,
              before: pointer,
              limit: effectiveLimit,
            );
            if (!stillCurrent() || !ownsSwap()) {
              return;
            }
            if (rescuePage.messages.isNotEmpty) {
              page = rescuePage;
              emptyLatestRescued = true;
              effectiveFetchOrdinal = rescueOrdinal;
              isLatestPage = false;
            }
          } finally {
            _ctx.mutations.endPageFetch(rescueOrdinal);
          }
        }
      }
      if (preserveLoadedWindow &&
          !networkPageOverlapsWindow(
            window: state.messages,
            networkPage: page.messages,
          )) {
        state = state.copyWith(
          isLoading: false,
          isSyncingMessages: false,
          hasMoreNewerMessages: true,
          errorMessage: null,
          messageLoadFailed: false,
        );
        return;
      }
      List<Message> reduceAgainst(List<Message> current) {
        final List<Message> reconciled =
            preserveLoadedWindow && current.isNotEmpty
            ? reconcileStaleDeletionsInLoadedWindow(
                current: current,
                networkPages: reconcilePages ?? <List<Message>>[page.messages],
                isLatestPage: isLatestPage,
              )
            : reconcileMessagesWithNetworkPage(
                current: current,
                networkPage: page.messages,
                syncBaselineOldestId: current.isEmpty ? null : current.first.id,
                isLatestPage: isLatestPage,
              );
        return _ctx.mutations.finalizeLoadedMessages(
          channelId,
          reconciled,
          effectiveFetchOrdinal,
        );
      }

      final List<Message> merged = reduceAgainst(state.messages);
      await _ctx.realtime.warmWindowDisplay(
        channelId,
        merged,
        embeddedReplyParents: page.embeddedReplyParents,
      );
      final String? mergedServerTailId = newestServerBackedMessageId(merged);
      final ({bool hasMoreNewer, bool needsTailProbe}) newerConsult =
          (isDirectLatestLoad && !emptyLatestRescued) ||
              mergedServerTailId == null
          ? const (hasMoreNewer: false, needsTailProbe: false)
          : await _ctx.pagination.hasNewerMessagesThanChannel(
              mergedServerTailId,
              channelId: channelId,
              detachedWindow:
                  effectiveAroundMessageId != null &&
                  !aroundPageReachesLiveTail(
                    anchorId: effectiveAroundMessageId,
                    page: page.messages,
                    limit: effectiveLimit,
                  ),
              knownLoadedMessageIds: merged
                  .map((Message message) => message.id)
                  .toSet(),
            );
      final bool hasMoreNewer = newerConsult.hasMoreNewer;
      if (!stillCurrent() || !ownsSwap()) {
        return;
      }

      final bool aroundTargetMissing =
          effectiveAroundMessageId != null &&
          !page.messages.any(
            (Message message) => message.id == effectiveAroundMessageId,
          );
      if (aroundTargetMissing) {
        talker.warning(
          '[ChatViewModel] around target $effectiveAroundMessageId '
          'not found in response channel=$channelId '
          'pageSize=${page.messages.length}',
        );
      }

      final bool hasMoreOlder =
          aroundTargetMissing ||
          (preserveLoadedWindow
              ? state.hasMoreMessages
              : emptyLatestRescued ||
                    page.messages.length >= effectiveLimit ||
                    (effectiveAroundMessageId != null &&
                        page.messages.isNotEmpty));
      final bool applied = await _ctx.realtime.commitWindowSwap(
        swapToken,
        channelId,
        effectiveFetchOrdinal,
        stillCurrent,
        () {
          state = state.copyWith(
            write: (
              messages: _withMentionHighlightFlags(
                reduceAgainst(state.messages),
              ),
              origin: MessagesOrigin.windowSwap,
            ),
            isLoading: false,
            isSyncingMessages: false,
            hasMoreMessages: hasMoreOlder,
            hasMoreNewerMessages: hasMoreNewer,
            errorMessage: null,
            messageLoadFailed: false,
            windowEpoch: state.windowEpoch + 1,
          );
          if (!preserveLoadedWindow) {
            _ctx.contiguity.setVerified(channelId, page.messages);
          }
          _ctx.contiguityTrusted = true;
        },
      );
      if (!applied || !stillCurrent()) {
        return;
      }
      clearSyncRetry();
      onApplied?.call();
      unawaited(
        _ctx.realtime.onMessageBatchLoaded(
          channelId: channelId,
          messages: state.messages,
          embeddedReplyParents: page.embeddedReplyParents,
        ),
      );
      if (newerConsult.needsTailProbe) {
        _ctx.pagination.confirmProvisionalTail(channelId);
      }
      if (targetMessageId != null) {
        await _onMessagesLoaded(channelId);
      } else {
        _markChannelNetworkRefresh(channelId);
        _markMessagesReconciled(channelId, asOf: fetchGenerations);
        await _onMessagesLoaded(channelId);
        if (isDirectLatestLoad &&
            !emptyLatestRescued &&
            page.messages.length < effectiveLimit) {
          await _reconcileReadStateAfterLatestLoad(channelId);
        }
      }
    } on Exception catch (e) {
      final bool retryQuietly =
          targetMessageId == null && _isRetryableSyncError(e);
      if (retryQuietly) {
        talker.warning('[ChatViewModel] Message sync failed, will retry: $e');
      } else {
        debugPrint('[ChatViewModel] Failed to load messages: $e');
      }
      if (!stillCurrent() || !ownsSwap()) {
        return;
      }
      final bool hasCachedMessages = state.messages.isNotEmpty;
      if (retryQuietly) {
        _scheduleSyncRetry(channelId);
      }
      state = state.copyWith(
        isLoading: false,
        isSyncingMessages: false,
        hasMoreNewerMessages:
            state.hasMoreNewerMessages ||
            (resyncRequested && hasCachedMessages),
        messageLoadFailed: !hasCachedMessages,
        errorMessage: hasCachedMessages && !retryQuietly
            ? 'Failed to sync messages'
            : null,
      );
    } finally {
      _ctx.mutations.endPageFetch(fetchOrdinal);
      await _ctx.realtime.disarmWindowSwap(swapToken);
      if (ref.mounted && stillCurrent() && state.isSyncingMessages) {
        state = state.copyWith(isSyncingMessages: false);
      }
      if (pendingSessionResync &&
          !_reconcileInFlight &&
          ref.mounted &&
          state.channelId == channelId) {
        pendingSessionResync = false;
        if (messagesNeedResync(channelId)) {
          unawaited(reconcileCurrentChannelFromNetwork());
        }
      }
    }
  }

  bool _isRetryableSyncError(Exception error) {
    if (isTransientNetworkError(error)) {
      return true;
    }
    final int? status = httpErrorStatusCode(error);
    return status == 502 || status == 503 || status == 504;
  }

  Future<_ReconcilePages> _loadReconcilePages({
    required MessageRepository repo,
    required String channelId,
    required List<VisibleWindowReconcileParams> paramsList,
  }) async {
    List<Message> networkMessages = const <Message>[];
    List<Message> embeddedReplyParents = const <Message>[];
    final List<List<Message>> pages = <List<Message>>[];
    final List<MessageListLoadResult> results = <MessageListLoadResult>[];
    for (int start = 0; start < paramsList.length; start += 2) {
      results.addAll(
        await Future.wait(<Future<MessageListLoadResult>>[
          for (final VisibleWindowReconcileParams params
              in paramsList.skip(start).take(2))
            repo.loadMessagePage(
              channelId: channelId,
              around: params.aroundId,
              limit: params.limit,
            ),
        ]),
      );
    }
    for (final MessageListLoadResult result in results) {
      pages.add(result.messages);
      networkMessages = mergeMessagesSorted(networkMessages, result.messages);
      embeddedReplyParents = mergeMessagesSorted(
        embeddedReplyParents,
        result.embeddedReplyParents,
      );
    }
    return (
      merged: MessageListLoadResult(
        messages: networkMessages,
        embeddedReplyParents: embeddedReplyParents,
      ),
      pages: pages,
    );
  }

  Future<db.ReadState?> effectiveReadState(String channelId) async {
    final ReadStateWriteBatcher batcher = ref.read(
      readStateWriteBatcherProvider,
    );
    final db.ReadState? stored = await ref
        .read(fluxerDatabaseProvider)
        .readStateDao
        .getReadState(channelId);
    return batcher.effectiveReadState(channelId, stored);
  }

  Future<bool> channelHasNewUnreadMessages(String channelId) async {
    final database = ref.read(fluxerDatabaseProvider);
    final (db.Channel? channel, db.ReadState? readState) = await (
      database.channelDao.getChannelById(channelId),
      effectiveReadState(channelId),
    ).wait;
    if (readState?.manual ?? false) {
      return true;
    }
    final stickyUnreadId = readState?.stickyUnreadMessageId;
    if (stickyUnreadId != null && stickyUnreadId.isNotEmpty) {
      return true;
    }
    if ((readState?.mentionCount ?? 0) > 0) {
      return true;
    }
    final latestMessageId = await resolveLatestMessageIdForUnreadDisplay(
      database,
      channelId,
      channelLastMessageId: channel?.lastMessageId,
      ackLastMessageId: readState?.lastMessageId,
    );
    final int fallbackAckMs = channel == null
        ? snowflakeTimestampMs(channelId)
        : 0;
    final hasUnreadMessage = hasUnreadByReadState(
      channelLastMessageId: latestMessageId,
      ackLastMessageId: readState?.lastMessageId,
      fallbackAckMs: fallbackAckMs,
      mentionCount: 0,
      isGuildChannel: channel != null,
    );
    if (!hasUnreadMessage) {
      return false;
    }
    if (channel == null) {
      return true;
    }
    final guildSettings = await database.userGuildSettingsDao.getByGuildId(
      channel.guildId,
    );
    final unreadSettings = resolveUnreadSettings(
      channel: channel,
      guildSettings: guildSettings == null
          ? null
          : decodeUserGuildSettings(guildSettings.data),
      now: DateTime.now(),
    );
    return unreadSettings.allowsMessageUnread;
  }

  Future<void> _onMessagesLoaded(String channelId) async {
    if (state.channelId != channelId || state.stickyUnreadMessageId != null) {
      return;
    }
    final db.ReadState? readState = await effectiveReadState(channelId);
    if (state.channelId != channelId || state.stickyUnreadMessageId != null) {
      return;
    }
    final unreadId = _ctx.reads.stickyUnreadIdForCurrentMessages(
      readState: readState,
    );
    if (unreadId != null) {
      state = state.copyWith(stickyUnreadMessageId: unreadId);
    }
  }

  Future<void> _reconcileReadStateAfterLatestLoad(String channelId) async {
    if (state.channelId != channelId || !ref.mounted) {
      return;
    }
    final repository = ref.read(readStateRepositoryProvider);
    await repository.recomputeMentionsAfterBackfill(
      channelId: channelId,
      currentUserId: ref.read(currentUserIdProvider),
      allowDecrease: true,
    );
  }

  bool get resyncPending =>
      pendingSessionResync ||
      (state.channelId.isNotEmpty && messagesNeedResync(state.channelId));

  ResyncGenerations currentResyncGenerations() => (
    gateway: ref.read(gatewayFullRecoveryProvider),
    foreground: foregroundResyncGeneration,
    connectivity: connectivityGapGeneration,
  );

  bool shouldRefreshChannelFromNetwork(String channelId) {
    if (messagesNeedResync(channelId)) {
      return true;
    }
    final DateTime? lastRefresh = _lastNetworkRefreshByChannel[channelId];
    if (lastRefresh == null) {
      return true;
    }
    return DateTime.now().difference(lastRefresh) > _kChannelNetworkRefreshTtl;
  }

  bool messagesNeedResync(String channelId) {
    final int gatewayGeneration = ref.read(gatewayFullRecoveryProvider);
    if ((_lastReconciledGatewayGenerationByChannel[channelId] ?? -1) <
        gatewayGeneration) {
      return true;
    }
    if ((_lastReconciledForegroundGenerationByChannel[channelId] ?? -1) <
        foregroundResyncGeneration) {
      return true;
    }
    if ((_lastReconciledConnectivityGapGenerationByChannel[channelId] ?? -1) <
        connectivityGapGeneration) {
      return true;
    }
    return false;
  }

  void _markMessagesReconciled(String channelId, {ResyncGenerations? asOf}) {
    final ResyncGenerations generations = asOf ?? currentResyncGenerations();
    _lastReconciledGatewayGenerationByChannel[channelId] = generations.gateway;
    _lastReconciledForegroundGenerationByChannel[channelId] =
        generations.foreground;
    _lastReconciledConnectivityGapGenerationByChannel[channelId] =
        generations.connectivity;
  }

  void invalidateMessageCacheTrust() {
    _ctx.contiguity.invalidate();
    _ctx.contiguityTrusted = false;
  }

  void _markChannelNetworkRefresh(String channelId) {
    _lastNetworkRefreshByChannel[channelId] = DateTime.now();
  }

  void reset() {
    _lastReconciledGatewayGenerationByChannel.clear();
    _lastReconciledForegroundGenerationByChannel.clear();
    _lastReconciledConnectivityGapGenerationByChannel.clear();
    _lastNetworkRefreshByChannel.clear();
    pendingSessionResync = false;
    clearSyncRetry();
  }
}

const Duration _kChannelNetworkRefreshTtl = Duration(seconds: 30);

const Duration _kSyncRetryBaseDelay = Duration(seconds: 1);

const Duration _kSyncRetryMaxDelay = Duration(seconds: 30);

typedef _ReconcilePages = ({
  MessageListLoadResult merged,
  List<List<Message>> pages,
});

typedef ResyncGenerations = ({int gateway, int foreground, int connectivity});
