import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/read_ack_gate.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ReadTracker {
  ReadTracker(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  final ChatReadAckGate _readAckGate = ChatReadAckGate(
    minInterval: _kReadAckMinInterval,
  );

  Timer? readAckRetryTimer;

  bool stickySnapshotArmed = false;

  String? _ackRerunChannelId;

  bool _viewportWasAtTail = false;

  final Set<String> _loadedUnreadBoundaryKeys = <String>{};

  bool _autoAckEligible = false;

  bool _followingLiveTail = false;

  void syncReadAckEligibility(ChatReadViewportState viewport) {
    if (_followingLiveTail) {
      return;
    }
    final bool viewportAtTail =
        viewport.channelId == state.channelId &&
        viewport.nearLoadedTail &&
        !state.hasMoreNewerMessages;
    if (_viewportWasAtTail && !viewportAtTail) {
      stickySnapshotArmed = true;
    }
    _viewportWasAtTail = viewportAtTail;
    final bool nextEligible =
        !state.isLoading &&
        !state.isSyncingMessages &&
        isAutoAckEligible(
          viewport: viewport,
          channelId: state.channelId,
          hasMoreNewerMessages: state.hasMoreNewerMessages,
          currentTailId: newestServerBackedMessageId(state.messages),
        );
    final bool becameEligible = nextEligible && !_autoAckEligible;
    _autoAckEligible = nextEligible;
    if (becameEligible) {
      unawaited(ackCurrentChannel());
    } else if (!nextEligible) {
      readAckRetryTimer?.cancel();
    }
  }

  void followLiveTailAppend(List<Message> nextMessages) {
    if (state.hasMoreNewerMessages) {
      return;
    }
    final String? previousTailId = newestServerBackedMessageId(state.messages);
    final String? nextTailId = newestServerBackedMessageId(nextMessages);
    if (nextTailId == null ||
        compareSnowflakeIds(nextTailId, previousTailId) <= 0) {
      return;
    }
    _followingLiveTail = true;
    try {
      ref
          .read(chatReadViewportProvider.notifier)
          .followLiveTail(
            channelId: state.channelId,
            previousTailId: previousTailId,
            nextTailId: nextTailId,
          );
    } finally {
      _followingLiveTail = false;
    }
  }

  int get loadedUnreadBoundaryKeyCount => _loadedUnreadBoundaryKeys.length;

  Future<void> ackCurrentChannel({bool force = false}) async {
    final channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    if (!force && (state.isLoading || state.isSyncingMessages)) {
      return;
    }
    if (!force && state.hasMoreNewerMessages) {
      return;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    final String? visibleTailId = newestServerBackedMessageId(state.messages);
    final ChatReadViewportState viewport = ref.read(chatReadViewportProvider);
    final bool viewportCanAck = viewport.canAutoAck;
    final bool liveTail = isAtLiveTail(
      viewport: viewport,
      channelId: channelId,
      hasMoreNewerMessages: state.hasMoreNewerMessages,
      currentTailId: visibleTailId,
    );
    final bool autoAck = liveTail && viewportCanAck;
    if (force) {
      _readAckGate.clearManualUnread(channelId);
    }
    final String? loadedTarget = force
        ? visibleTailId
        : ackTargetForLiveTail(eligible: autoAck, loadedTailId: visibleTailId);
    final bool emptyLiveTail = !force && autoAck && visibleTailId == null;
    if (!force && loadedTarget == null && !emptyLiveTail) {
      return;
    }
    String? deletedPointer;
    if (!force) {
      final peeked = ref
          .read(readStateWriteBatcherProvider)
          .peekCursor(channelId);
      if (peeked != null &&
          !peeked.manual &&
          peeked.mentionCount == 0 &&
          (loadedTarget == null ||
              compareSnowflakeIds(peeked.lastMessageId, loadedTarget) >= 0)) {
        deletedPointer = await _ctx.pagination.deletedPointerPastTail(
          channelId,
          loadedTarget,
        );
        if (deletedPointer == null ||
            !ref.mounted ||
            ref.read(currentUserIdProvider) != currentUserId ||
            compareSnowflakeIds(peeked.lastMessageId, deletedPointer) >= 0 ||
            _markedUnreadSince(channelId, peeked.lastMessageId)) {
          return;
        }
      }
    }
    final now = DateTime.now();
    if (!_readAckGate.canAttemptAck(
      channelId: channelId,
      isActive: force || viewportCanAck,
      isNearBottom: force || autoAck,
      now: now,
      force: force,
    )) {
      final retryDelay = _readAckGate.retryDelay(
        channelId: channelId,
        isActive: force || viewportCanAck,
        isNearBottom: force || autoAck,
        now: now,
      );
      if (retryDelay != null && retryDelay > Duration.zero) {
        _scheduleReadAckRetry(retryDelay);
      } else if (!force && _readAckGate.isAttemptInFlight(channelId)) {
        _ackRerunChannelId = channelId;
      }
      return;
    }

    readAckRetryTimer?.cancel();
    _readAckGate.markAttemptStarted(channelId, now: now);
    try {
      final batcher = ref.read(readStateWriteBatcherProvider);
      final cursor = await batcher.ensureCursor(channelId);
      if (!ref.mounted || ref.read(currentUserIdProvider) != currentUserId) {
        return;
      }
      if (!force &&
          state.channelId == channelId &&
          (state.hasMoreNewerMessages ||
              newestServerBackedMessageId(state.messages) != visibleTailId)) {
        return;
      }
      if (!force && cursor.manual) {
        _readAckGate.markManualUnread(channelId);
        return;
      }
      final db.ReadState readState = db.ReadState(
        channelId: channelId,
        lastMessageId: cursor.lastMessageId,
        mentionCount: cursor.mentionCount,
        manual: cursor.manual,
        stickyUnreadMessageId: cursor.stickyUnreadMessageId,
      );
      if (stickySnapshotArmed &&
          _viewportWasAtTail &&
          state.channelId == channelId) {
        stickySnapshotArmed = false;
        if (!force && state.stickyUnreadMessageId == null) {
          final String? unreadId = stickyUnreadIdForCurrentMessages(
            readState: readState,
          );
          if (unreadId != null) {
            state = state.copyWith(stickyUnreadMessageId: unreadId);
          }
        }
      }
      if (loadedTarget != null) {
        _recordAck(channelId, loadedTarget, cursor: cursor, force: force);
      }
      if (force) {
        if (loadedTarget == null) {
          final String? latestId = await ref
              .read(readStateRepositoryProvider)
              .latestAckableMessageId(channelId);
          if (latestId == null || latestId.isEmpty) {
            return;
          }
          _recordAck(channelId, latestId, cursor: cursor, force: true);
        }
      } else {
        final ReadStateAckCursor recorded =
            batcher.peekCursor(channelId) ?? cursor;
        deletedPointer ??= await _ctx.pagination.deletedPointerPastTail(
          channelId,
          loadedTarget,
        );
        if (!ref.mounted ||
            ref.read(currentUserIdProvider) != currentUserId ||
            _markedUnreadSince(channelId, recorded.lastMessageId)) {
          return;
        }
        if (deletedPointer != null) {
          _recordAck(channelId, deletedPointer, cursor: recorded, force: false);
        } else if (loadedTarget == null) {
          return;
        }
      }
      _readAckGate.clearManualUnread(channelId);
      if (!force) {
        unawaited(_ensureUnreadBoundaryLoaded(channelId, readState: readState));
      }
    } on Object catch (e) {
      debugPrint('[ChatViewModel] Failed to ack channel: $e');
    } finally {
      _readAckGate.markAttemptFinished(channelId);
      final bool rerunRequested = _ackRerunChannelId == channelId;
      if (rerunRequested) {
        _ackRerunChannelId = null;
      }
      if (!force &&
          ref.mounted &&
          state.channelId == channelId &&
          _autoAckEligible &&
          (rerunRequested ||
              newestServerBackedMessageId(state.messages) != visibleTailId)) {
        unawaited(ackCurrentChannel());
      }
    }
  }

  void _recordAck(
    String channelId,
    String messageId, {
    required ReadStateAckCursor cursor,
    required bool force,
  }) {
    final bool alreadyCovered =
        !cursor.manual &&
        cursor.mentionCount == 0 &&
        compareSnowflakeIds(cursor.lastMessageId, messageId) >= 0;
    if (alreadyCovered && !force) {
      return;
    }
    ref
        .read(readStateWriteBatcherProvider)
        .enqueueAck(
          channelId: channelId,
          messageId: messageId,
          clearSticky: force,
        );
    ref
        .read(ackBatcherProvider)
        .queue(
          channelId: channelId,
          messageId: messageId,
          immediate: force,
          hadMentions: cursor.mentionCount > 0,
        );
  }

  bool _markedUnreadSince(String channelId, String? ackedMessageId) {
    final ReadStateAckCursor? cursor = ref
        .read(readStateWriteBatcherProvider)
        .peekCursor(channelId);
    return cursor != null &&
        (cursor.manual ||
            compareSnowflakeIds(cursor.lastMessageId, ackedMessageId) < 0);
  }

  void _scheduleReadAckRetry(Duration delay) {
    readAckRetryTimer?.cancel();
    readAckRetryTimer = Timer(delay, () {
      readAckRetryTimer = null;
      unawaited(ackCurrentChannel());
    });
  }

  Future<void> flushScheduledReadAckRetryForTest() async {
    readAckRetryTimer?.cancel();
    readAckRetryTimer = null;
    _readAckGate.advanceThrottleClockForTest(_kReadAckMinInterval);
    await ackCurrentChannel();
  }

  Future<void> _ensureUnreadBoundaryLoaded(
    String channelId, {
    required db.ReadState? readState,
  }) async {
    if (state.channelId != channelId || state.messages.isEmpty) {
      return;
    }

    final ackMessageId = readState?.lastMessageId;
    if (ackMessageId == null || ackMessageId.isEmpty) {
      return;
    }

    final oldestLoadedId = state.messages.first.id;
    if (compareSnowflakeIds(ackMessageId, oldestLoadedId) <= 0) {
      return;
    }

    final latestLoadedId = state.messages.last.id;
    if (compareSnowflakeIds(ackMessageId, latestLoadedId) >= 0) {
      return;
    }

    final key = _unreadBoundaryKey(channelId, ackMessageId);
    if (_loadedUnreadBoundaryKeys.contains(key)) {
      return;
    }

    final int switchGeneration = _ctx.channelSwitchGeneration;
    final int windowGeneration = _ctx.windowGeneration;
    final int windowWrites = _ctx.windowWrites;
    final int fetchOrdinal = _ctx.mutations.beginPageFetch();
    try {
      final messages = await ref
          .read(messageRepositoryProvider)
          .getMessages(channelId: channelId, after: ackMessageId);
      if (messages.isEmpty ||
          state.channelId != channelId ||
          switchGeneration != _ctx.channelSwitchGeneration ||
          windowGeneration != _ctx.windowGeneration ||
          windowWrites != _ctx.windowWrites) {
        return;
      }
      state = state.copyWith(
        write: (
          messages: mergeMessagesSorted(
            state.messages,
            _ctx.mutations.finalizeLoadedMessages(
              channelId,
              messages,
              fetchOrdinal,
            ),
          ),
          origin: MessagesOrigin.boundaryFill,
        ),
      );
      _ctx.contiguity.extendNewer(channelId, messages.last.id);
      _loadedUnreadBoundaryKeys.add(key);
    } on Exception catch (e) {
      debugPrint('[ChatViewModel] Failed to load unread boundary: $e');
    } finally {
      _ctx.mutations.endPageFetch(fetchOrdinal);
    }
  }

  String? firstUnreadForCurrentMessages({required db.ReadState? readState}) {
    if (state.messages.isEmpty) {
      return null;
    }
    final String? ack = readState?.lastMessageId;
    if (ack == null || ack.isEmpty) {
      return null;
    }
    final bool boundaryLoaded =
        !state.hasMoreMessages ||
        state.messages.any((Message m) => compareSnowflakeIds(m.id, ack) <= 0);
    if (!boundaryLoaded) {
      return null;
    }
    return oldestUnreadMessageId(
      messageIds: serverBackedMessageIds(),
      ackLastMessageId: ack,
    );
  }

  Iterable<String> serverBackedMessageIds() => state.messages
      .where((Message message) => !isLocalOnlyMessage(message))
      .map((Message message) => message.id);

  String? stickyUnreadIdForCurrentMessages({required db.ReadState? readState}) {
    final String? ack = readState?.lastMessageId;
    if (ack == null ||
        firstUnreadForCurrentMessages(readState: readState) == null) {
      return null;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    for (final Message message in state.messages) {
      if (isLocalOnlyMessage(message) ||
          compareSnowflakeIds(message.id, ack) <= 0 ||
          countsAsOwnMessage(
            authorId: message.authorId,
            type: message.type,
            currentUserId: currentUserId,
          )) {
        continue;
      }
      return message.id;
    }
    return null;
  }

  String _unreadBoundaryKey(String channelId, String ackMessageId) =>
      '$channelId:$ackMessageId';

  void clearLoadedUnreadBoundaryKeys(String channelId) {
    _loadedUnreadBoundaryKeys.removeWhere(
      (key) => key.startsWith('$channelId:'),
    );
  }

  void clearManualUnread(String channelId) =>
      _setChannelManual(channelId, manual: false);

  void _setChannelManual(String channelId, {required bool manual}) {
    if (channelId.isEmpty) {
      return;
    }
    if (manual) {
      _readAckGate.markManualUnread(channelId);
    } else {
      _readAckGate.clearManualUnread(channelId);
    }
    ref
        .read(readStateWriteBatcherProvider)
        .setCursorManual(channelId, manual: manual, clearSticky: !manual);
    unawaited(
      ref
          .read(fluxerDatabaseProvider)
          .readStateDao
          .setManual(channelId, manual: manual),
    );
  }

  void clearStickyUnread() {
    if (state.stickyUnreadMessageId != null) {
      state = state.copyWith(stickyUnreadMessageId: null);
    }
  }

  String? pendingAutoAckCovering(String messageId) {
    return compareSnowflakeIds(messageId, state.pendingAutoAckMessageId) > 0
        ? messageId
        : state.pendingAutoAckMessageId;
  }

  void clearStickyUnreadFor(String channelId) {
    if (state.channelId != channelId) {
      return;
    }
    clearStickyUnread();
  }

  void applyExternalAck(String channelId, {required bool manual}) {
    if (channelId.isEmpty) {
      return;
    }
    if (manual) {
      ref.read(ackBatcherProvider).cancel(channelId);
      _readAckGate.markManualUnread(channelId);
    } else {
      _readAckGate.clearManualUnread(channelId);
    }
    if (manual && state.channelId == channelId) {
      clearStickyUnread();
    }
  }

  Future<void> recomputeMentionsAfterRelationshipChange() async {
    final String channelId = state.channelId;
    if (channelId.isEmpty || !_isLoadedWindowContiguousToTail(channelId)) {
      return;
    }
    final String? windowOldestId = _ctx.contiguity.oldestId;
    final bool reachesChannelStart = !state.hasMoreMessages;
    final readState = await ref
        .read(fluxerDatabaseProvider)
        .readStateDao
        .getReadState(channelId);
    final String? ackMessageId = readState?.lastMessageId;
    if (ackMessageId == null || ackMessageId.isEmpty) {
      return;
    }
    final bool windowCoversAck =
        reachesChannelStart ||
        (windowOldestId != null &&
            compareSnowflakeIds(ackMessageId, windowOldestId) >= 0);
    if (!windowCoversAck ||
        !ref.mounted ||
        !_isLoadedWindowContiguousToTail(channelId)) {
      return;
    }
    await ref
        .read(readStateRepositoryProvider)
        .recomputeMentionsAfterBackfill(
          channelId: channelId,
          currentUserId: ref.read(currentUserIdProvider),
          allowDecrease: true,
        );
  }

  bool _isLoadedWindowContiguousToTail(String channelId) =>
      state.channelId == channelId &&
      !state.isLoading &&
      !state.hasMoreNewerMessages &&
      _ctx.contiguityTrusted &&
      _ctx.contiguity.verified &&
      _ctx.contiguity.channelId == channelId &&
      !_ctx.sync.messagesNeedResync(channelId);

  void clearStickyUnreadAfterBuildForCurrentChannel() {
    final channelId = state.channelId;
    unawaited(
      Future<void>(() {
        if (state.channelId != channelId) {
          return;
        }
        clearStickyUnread();
      }),
    );
  }

  void clearCurrentManualUnread() => clearManualUnread(state.channelId);

  Future<void> markCurrentChannelRead() async {
    final channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    readAckRetryTimer?.cancel();
    ref.read(ackBatcherProvider).cancel(channelId);
    _readAckGate.clearManualUnread(channelId);
    clearStickyUnread();
    stickySnapshotArmed = false;
    final batcher = ref.read(readStateWriteBatcherProvider)
      ..setCursorManual(channelId, manual: false, clearSticky: true);
    try {
      final String? messageId = await ref
          .read(readStateRepositoryProvider)
          .latestAckableMessageId(channelId);
      if (!ref.mounted ||
          state.channelId != channelId ||
          messageId == null ||
          messageId.isEmpty) {
        return;
      }
      batcher.enqueueAck(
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
    } on Exception catch (e) {
      debugPrint('[ChatViewModel] Failed to mark channel read: $e');
    }
  }

  Future<void> markMessageUnread(String messageId) async {
    final channelId = state.channelId;
    if (channelId.isEmpty || messageId.isEmpty) {
      return;
    }
    try {
      final ReadStateWriteBatcher batcher = ref.read(
        readStateWriteBatcherProvider,
      );
      ref.read(ackBatcherProvider).cancel(channelId);
      await batcher.flushAck(channelId);
      await batcher.ensureCursor(channelId);
      if (!ref.mounted) {
        return;
      }
      batcher.setCursorManual(channelId, manual: true);
      readAckRetryTimer?.cancel();
      _readAckGate.markManualUnread(channelId);
      final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
      try {
        await ReadStateRepository(
          ref.read(fluxerClientProvider),
          database,
        ).markMessageUnread(
          channelId: channelId,
          messageId: messageId,
          currentUserId: ref.read(currentUserIdProvider),
        );
      } finally {
        final db.ReadState? marked = await database.readStateDao.getReadState(
          channelId,
        );
        final bool stillManual = marked?.manual ?? false;
        if (marked == null) {
          batcher.setCursorManual(channelId, manual: false);
        } else {
          batcher.adoptPersisted(
            channelId: channelId,
            lastMessageId: marked.lastMessageId,
            mentionCount: marked.mentionCount,
            manual: stillManual,
            stickyUnreadMessageId: marked.stickyUnreadMessageId,
          );
        }
        if (!stillManual) {
          _readAckGate.clearManualUnread(channelId);
        }
      }
      clearStickyUnreadFor(channelId);
    } on Exception catch (e) {
      debugPrint('[ChatViewModel] Failed to mark unread: $e');
    }
  }

  void reset() {
    _loadedUnreadBoundaryKeys.clear();
  }
}

const Duration _kReadAckMinInterval = Duration.zero;
