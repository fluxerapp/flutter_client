import 'dart:async';
import 'dart:collection';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_window.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/references_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_screen_reader_announce.dart';
import 'package:fluxer_app/shared/utils/guild_member_prefetch.dart';
import 'package:fluxer_app/shared/utils/message_member_load_utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RealtimeSync {
  RealtimeSync(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  bool _tailBehindScheduled = false;

  final LinkedHashSet<String> _recentlyDeletedIds = LinkedHashSet<String>();

  int _ingressOrdinal = 0;

  final List<_RealtimeWrite> _realtimeQueue = <_RealtimeWrite>[];

  final List<WindowSwapCommit> swapCommits = <WindowSwapCommit>[];

  ArmedWindowSwap? armedSwap;

  int _windowSwapToken = 0;

  bool _realtimeWorkerActive = false;

  Future<void> _realtimeWorkerIdle = Future<void>.value();

  void onRealtimeEventsBatch(List<MessageRealtimeEvent> events) {
    if (events.isEmpty) {
      return;
    }
    final bool ownsReferences =
        ref.read(chatPaneRoleProvider) == ChatPaneRole.main;
    if (!ownsReferences &&
        state.channelId.isEmpty &&
        _ctx.parked.parkedWindows.isEmpty) {
      return;
    }
    for (final MessageRealtimeEvent event in events) {
      if (ownsReferences) {
        _forwardRealtimeToMessageReferences(event);
      }
      _rememberDeletedIds(event);
    }
    _realtimeQueue.add(_RealtimeWrite(++_ingressOrdinal, events));
    pumpRealtimeQueue();
  }

  bool get _swapOwnsChannel {
    final ArmedWindowSwap? swap = armedSwap;
    return swap != null && swap.channelId == state.channelId;
  }

  bool get _realtimeQueueEligible =>
      ref.mounted &&
      (swapCommits.isNotEmpty ||
          (!_swapOwnsChannel && _realtimeQueue.isNotEmpty));

  void pumpRealtimeQueue() {
    if (_realtimeWorkerActive) {
      return;
    }
    _realtimeWorkerActive = true;
    _realtimeWorkerIdle = _runRealtimeQueue().whenComplete(() {
      _realtimeWorkerActive = false;
      if (_realtimeQueueEligible) {
        pumpRealtimeQueue();
      }
    });
  }

  Future<void> _runRealtimeQueue() async {
    while (true) {
      if (swapCommits.isNotEmpty) {
        await _runSwapCommit(swapCommits.removeAt(0));
        continue;
      }
      if (!ref.mounted || _swapOwnsChannel || _realtimeQueue.isEmpty) {
        return;
      }
      await _applyRealtimeWriteSafely(_realtimeQueue.removeAt(0));
    }
  }

  Future<void> _applyRealtimeWriteSafely(_RealtimeWrite write) async {
    try {
      if (write.events.length == 1) {
        await _applyRealtimeEvent(write, write.events.first);
      } else {
        _commitRealtimeCreateBatch(write);
      }
    } on Object catch (error, stack) {
      talker.warning('[ChatViewModel] realtime apply failed', error, stack);
    }
  }

  int armWindowSwap(String channelId) {
    final int token = ++_windowSwapToken;
    armedSwap = ArmedWindowSwap(token: token, channelId: channelId);
    return token;
  }

  Future<bool> commitWindowSwap(
    int token,
    String channelId,
    int fetchOrdinal,
    bool Function() stillValid,
    void Function() write,
  ) {
    final WindowSwapCommit commit = WindowSwapCommit(
      token: token,
      channelId: channelId,
      fetchOrdinal: fetchOrdinal,
      stillValid: stillValid,
      write: write,
    );
    swapCommits.add(commit);
    pumpRealtimeQueue();
    return commit.done.future;
  }

  Future<void> _runSwapCommit(WindowSwapCommit commit) async {
    final bool applied =
        armedSwap?.token == commit.token &&
        commit.channelId == state.channelId &&
        commit.stillValid();
    Object? failure;
    StackTrace? failureStack;
    try {
      if (applied) {
        commit.write();
        _ctx.windowWrites++;
        armedSwap = null;
      }
      _ctx.mutations.retireLocalMutations();
      while (ref.mounted &&
          swapCommits.isEmpty &&
          !_swapOwnsChannel &&
          _realtimeQueue.isNotEmpty) {
        await _applyRealtimeWriteSafely(_realtimeQueue.removeAt(0));
      }
    } on Object catch (error, stack) {
      failure = error;
      failureStack = stack;
    }
    if (failure != null) {
      commit.done.completeError(failure, failureStack);
    } else {
      commit.done.complete(applied);
    }
  }

  Future<void> disarmWindowSwap(int token) async {
    if (armedSwap?.token != token) {
      return;
    }
    armedSwap = null;
    while (_realtimeQueueEligible || _realtimeWorkerActive) {
      pumpRealtimeQueue();
      await _realtimeWorkerIdle;
    }
  }

  bool _deferForArmedSwap(_RealtimeWrite write) {
    if (!_swapOwnsChannel) {
      return false;
    }
    int index = 0;
    while (index < _realtimeQueue.length &&
        _realtimeQueue[index].ordinal < write.ordinal) {
      index++;
    }
    _realtimeQueue.insert(index, write);
    return true;
  }

  void _commitRealtimeCreateBatch(_RealtimeWrite write) {
    List<Message>? workingMessages = state.messages;
    var droppedOlder = false;
    var shouldAck = false;
    var clearSticky = false;
    String? ackWatermark;
    for (final MessageRealtimeEvent event in write.events) {
      if (event is! MessageCreated) {
        continue;
      }
      _ctx.parked.appendCreatedToParkedWindow(event);
      _ctx.sender.settleDeliveredLocalSend(event);
      final List<Message>? next = _nextMessagesForSync(
        event,
        messages: workingMessages!,
      );
      if (next == null) {
        continue;
      }
      workingMessages = next;
      if (!state.hasMoreNewerMessages &&
          ref.read(chatReadViewportProvider).nearLoadedTail) {
        final MessageWindowTrim trim = trimMessageWindow(
          next,
          keepNewest: true,
        );
        workingMessages = trim.messages;
        droppedOlder = droppedOlder || trim.droppedOlder;
      }
      if (event.snapshot.acknowledgedByGateway) {
        final String messageId = event.event.message.id;
        if (compareSnowflakeIds(messageId, ackWatermark) > 0) {
          ackWatermark = messageId;
        }
      } else {
        shouldAck = true;
      }
      if (_isOwnCreate(event)) {
        clearSticky = true;
      }
    }
    if (workingMessages == null || identical(workingMessages, state.messages)) {
      if (clearSticky) {
        _ctx.reads.clearStickyUnread();
      }
      if (shouldAck) {
        unawaited(_ctx.reads.ackCurrentChannel());
      }
      return;
    }
    var pendingAutoAckMessageId = state.pendingAutoAckMessageId;
    if (compareSnowflakeIds(ackWatermark, pendingAutoAckMessageId) > 0) {
      pendingAutoAckMessageId = ackWatermark;
    }
    _ctx.reads.followLiveTailAppend(workingMessages);
    state = state.copyWith(
      write: (messages: workingMessages, origin: MessagesOrigin.liveCreate),
      hasMoreMessages: droppedOlder || state.hasMoreMessages,
      pendingAutoAckMessageId: pendingAutoAckMessageId,
    );
    if (clearSticky) {
      _ctx.reads.clearStickyUnread();
    }
    if (shouldAck) {
      unawaited(_ctx.reads.ackCurrentChannel());
    }
  }

  Future<void> _applyRealtimeEvent(
    _RealtimeWrite write,
    MessageRealtimeEvent ev,
  ) async {
    final db.Message? prefetchedRow = await _prefetchRowFor(ev);
    if (_deferForArmedSwap(write)) {
      return;
    }
    _commitRealtimeEvent(ev, prefetchedRow);
  }

  void _commitRealtimeEvent(
    MessageRealtimeEvent ev,
    db.Message? prefetchedRow,
  ) {
    _ctx.parked.dropDeletedFromParkedWindow(ev);
    _ctx.parked.appendCreatedToParkedWindow(ev);
    _ctx.parked.applyChangeToParkedWindow(ev);
    _ctx.sender.settleDeliveredLocalSend(ev);
    final List<Message>? next = _nextMessagesForSync(
      ev,
      messages: state.messages,
      prefetchedRow: prefetchedRow,
    );
    final Set<String> deletedIds = deletedMessageIdsFor(ev);
    final bool clearComposerForDelete =
        deletedIds.isNotEmpty &&
        ((state.replyingTo != null &&
                deletedIds.contains(state.replyingTo!.id)) ||
            (state.editingMessage != null &&
                deletedIds.contains(state.editingMessage!.id)));
    if (next != null) {
      var nextMessages = next;
      var droppedOlder = false;
      if (ev is MessageCreated &&
          !state.hasMoreNewerMessages &&
          ref.read(chatReadViewportProvider).nearLoadedTail) {
        final trim = trimMessageWindow(next, keepNewest: true);
        nextMessages = trim.messages;
        droppedOlder = trim.droppedOlder;
      }
      var pendingAutoAckMessageId = state.pendingAutoAckMessageId;
      if (ev is MessageCreated &&
          ev.snapshot.acknowledgedByGateway &&
          compareSnowflakeIds(ev.event.message.id, pendingAutoAckMessageId) >
              0) {
        pendingAutoAckMessageId = ev.event.message.id;
      }
      if (ev is MessageCreated) {
        _ctx.reads.followLiveTailAppend(nextMessages);
      }
      state = state.copyWith(
        write: (
          messages: nextMessages,
          origin: ev is MessageCreated
              ? MessagesOrigin.liveCreate
              : MessagesOrigin.realtimeEvent,
        ),
        editingMessage: clearComposerForDelete ? null : state.editingMessage,
        messageText: clearComposerForDelete ? '' : state.messageText,
        replyingTo: clearComposerForDelete ? null : state.replyingTo,
        replyMentioning: !clearComposerForDelete && state.replyMentioning,
        hasMoreMessages: droppedOlder || state.hasMoreMessages,
        pendingAutoAckMessageId: pendingAutoAckMessageId,
      );
      if (clearComposerForDelete) {
        unawaited(_ctx.drafts.flushComposerDraftSave());
      }
      if (ev is MessageCreated) {
        if (_isOwnCreate(ev)) {
          _ctx.reads.clearStickyUnread();
        } else {
          announceIncomingMessageIfEnabled(
            ref,
            () => Message.fromSdk(
              ev.event.message,
              currentUserId: ref.read(currentUserIdProvider),
            ),
          );
        }
        if (!ev.snapshot.acknowledgedByGateway) {
          unawaited(_ctx.reads.ackCurrentChannel());
        }
      }
    } else if (clearComposerForDelete) {
      state = state.copyWith(
        editingMessage: null,
        messageText: '',
        replyingTo: null,
        replyMentioning: false,
      );
      unawaited(_ctx.drafts.flushComposerDraftSave());
    }
  }

  void _forwardRealtimeToMessageReferences(MessageRealtimeEvent ev) {
    final notifier = ref.read(messageReferencesProvider.notifier);
    switch (ev) {
      case MessageCreated(:final event):
        notifier.onMessageCreated(event.message);
      case MessageUpdated(:final event):
        notifier.onMessageUpdated(event.message);
      case MessageDeleted(:final event):
        notifier.onMessageDeleted(
          channelId: event.channelId,
          messageId: event.messageId,
        );
      case MessagesDeletedBulk(:final event):
        notifier.onMessagesDeletedBulk(
          channelId: event.channelId,
          messageIds: event.ids,
        );
      case MessagePollChanged(:final channelId, :final messageId, :final poll):
        notifier.onPollChanged(
          channelId: channelId,
          messageId: messageId,
          poll: poll,
        );
      case MessageReactionsChanged():
        break;
    }
  }

  void notifyMessageReferencesLoaded({
    required String channelId,
    required List<Message> messages,
    List<Message> embeddedReplyParents = const [],
  }) {
    ref
        .read(messageReferencesProvider.notifier)
        .onMessagesLoaded(
          channelId: channelId,
          messages: messages,
          embeddedReplyParents: embeddedReplyParents,
        );
  }

  Future<void> hydrateMembersForLoadedMessages(
    String channelId,
    List<Message> messages, {
    List<Message> embeddedReplyParents = const <Message>[],
  }) async {
    if (messages.isEmpty) {
      return;
    }
    final db.Channel? channel = await ref
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(channelId);
    final String? guildId = channel?.guildId;
    if (guildId == null || guildId.isEmpty) {
      return;
    }
    await hydrateGuildMembersForMessages(
      ref: ref,
      guildId: guildId,
      messages: messages,
      embeddedReplyParents: embeddedReplyParents,
    );
  }

  Future<void> warmWindowDisplay(
    String channelId,
    List<Message> messages, {
    List<Message> embeddedReplyParents = const <Message>[],
  }) async {
    if (messages.isEmpty) {
      return;
    }
    try {
      final (db.Channel? channel, _) = await (
        ref.read(fluxerDatabaseProvider).channelDao.getChannelById(channelId),
        ref
            .read(messageReferencesProvider.notifier)
            .preload(
              channelId: channelId,
              messages: messages,
              embeddedReplyParents: embeddedReplyParents,
            ),
      ).wait;
      if (!ref.mounted) {
        return;
      }
      final Map<String, Message> cachedReferences = ref
          .read(messageReferencesProvider)
          .cachedMessages;
      final List<Message> replyParents = <Message>[
        for (final Message message in messages)
          if (message.replyParentMessageId case final String parentId)
            if (cachedReferences[MessageReferencesState.key(
                  message.replyParentChannelId,
                  parentId,
                )]
                case final Message parent)
              parent,
      ];
      await _ctx.displayWarmer.warm(
        ref,
        channelId: channelId,
        guildId: channel?.guildId,
        userIds: collectMessageMemberUserIds(
          messages,
          embeddedReplyParents: replyParents,
        ),
      );
    } on Exception catch (e) {
      debugPrint('[ChatViewModel] Failed to warm message display: $e');
    }
  }

  Future<void> onMessageBatchLoaded({
    required String channelId,
    required List<Message> messages,
    List<Message> embeddedReplyParents = const <Message>[],
  }) async {
    await hydrateMembersForLoadedMessages(
      channelId,
      messages,
      embeddedReplyParents: embeddedReplyParents,
    );
    notifyMessageReferencesLoaded(
      channelId: channelId,
      messages: messages,
      embeddedReplyParents: embeddedReplyParents,
    );
  }

  bool _isOwnCreate(MessageCreated event) => countsAsOwnMessage(
    authorId: event.event.message.author.id,
    type: event.event.message.type.json,
    currentUserId: ref.read(currentUserIdProvider),
  );

  Set<String> deletedMessageIdsFor(MessageRealtimeEvent ev) {
    return switch (ev) {
      MessageDeleted(:final event) => {event.messageId},
      MessagesDeletedBulk(:final event) => event.ids.toSet(),
      _ => const {},
    };
  }

  Future<db.Message?> _prefetchRowFor(MessageRealtimeEvent ev) async {
    final dao = ref.read(fluxerDatabaseProvider).messageDao;
    switch (ev) {
      case MessageUpdated(:final event):
        final String messageId = event.message.id;
        if (event.message.channelId != state.channelId ||
            state.messages.any((Message m) => m.id == messageId) ||
            !_ctx.isMessageInLoadedWindow(messageId)) {
          return null;
        }
        return await dao.getMessage(event.message.channelId, messageId);
      case MessageReactionsChanged(
        :final channelId,
        :final messageId,
        :final reactionsJson,
      ):
        if (channelId != state.channelId) {
          return null;
        }
        if (reactionsJson != null) {
          return null;
        }
        return await dao.getMessage(channelId, messageId);
      case MessagePollChanged():
      case MessageCreated():
      case MessageDeleted():
      case MessagesDeletedBulk():
        return null;
    }
  }

  List<Message>? _nextMessagesForSync(
    MessageRealtimeEvent ev, {
    required List<Message> messages,
    db.Message? prefetchedRow,
  }) {
    switch (ev) {
      case MessageCreated(:final event, :final snapshot):
        if (event.message.channelId != state.channelId) {
          return null;
        }
        final Message msg = _ctx
            .toDomain(event.message)
            .copyWith(isMentioned: snapshot.mentionsCurrentUser);
        final int matchedIndex = indexOfLocalSendForDelivered(messages, msg);
        if (matchedIndex != -1) {
          final Message existing = messages[matchedIndex];
          if (existing.id == msg.id &&
              existing.deliveryState == MessageDeliveryState.sent) {
            if (!existing.isMentioned && msg.isMentioned) {
              final List<Message> updated = List<Message>.from(messages);
              updated[matchedIndex] = existing.copyWith(isMentioned: true);
              return updated;
            }
            return null;
          }
          return _ctx.sender.replaceOptimisticWithDelivered(
            messages: messages,
            optimisticId: existing.id,
            delivered: msg.copyWith(
              deliveryState: MessageDeliveryState.sent,
              sendError: null,
            ),
          );
        }
        final int existingIndex = messages.indexWhere((m) => m.id == msg.id);
        if (existingIndex != -1) {
          final Message existing = messages[existingIndex];
          if (!existing.isMentioned && msg.isMentioned) {
            return _ctx.replaceById(
              messages,
              existing.copyWith(isMentioned: true),
            );
          }
          return null;
        }
        if (state.hasMoreNewerMessages) {
          return null;
        }
        if (_liveCreateSkipsMessages(
          channelId: state.channelId,
          messageId: msg.id,
          previousChannelLastMessageId: snapshot.previousChannelLastMessageId,
          messages: messages,
        )) {
          markLoadedTailBehind();
          return null;
        }
        _ctx.contiguity.extendNewer(state.channelId, msg.id);
        return <Message>[...messages, msg];
      case MessageUpdated(:final event, :final mentionsCurrentUser):
        if (event.message.channelId != state.channelId) {
          return null;
        }
        final String messageId = event.message.id;
        final int idx = messages.indexWhere((m) => m.id == messageId);
        if (idx != -1) {
          final Message merged = messages[idx].applyGatewayUpdate(
            event.message,
            isMentioned: mentionsCurrentUser,
          );
          return _ctx.replaceById(messages, merged);
        }
        if (prefetchedRow == null) {
          return null;
        }
        return _ctx.replaceById(messages, Message.fromRow(prefetchedRow));
      case MessageDeleted(:final event):
        if (event.channelId != state.channelId) {
          return null;
        }
        return _ctx.removeIds(messages, {event.messageId});
      case MessagesDeletedBulk(:final event):
        if (event.channelId != state.channelId) {
          return null;
        }
        return _ctx.removeIds(messages, event.ids.toSet());
      case MessageReactionsChanged(
        :final channelId,
        :final messageId,
        :final reactionsJson,
      ):
        if (channelId != state.channelId) {
          return null;
        }
        final int idx = messages.indexWhere((Message m) => m.id == messageId);
        if (idx == -1) {
          return null;
        }
        if (reactionsJson != null) {
          return _ctx.replaceById(
            messages,
            messages[idx].copyWith(
              reactions: Message.reactionsFromStorageJson(reactionsJson),
            ),
          );
        }
        if (prefetchedRow == null) {
          return null;
        }
        return _ctx.replaceById(messages, Message.fromRow(prefetchedRow));
      case MessagePollChanged(:final channelId, :final messageId, :final poll):
        if (channelId != state.channelId) {
          return null;
        }
        final int idx = messages.indexWhere((Message m) => m.id == messageId);
        return idx == -1 || messages[idx].poll == poll
            ? null
            : _ctx.replaceById(messages, messages[idx].copyWith(poll: poll));
    }
  }

  void _rememberDeletedIds(MessageRealtimeEvent event) {
    final (String channelId, Iterable<String> ids) = switch (event) {
      MessageDeleted(:final event) => (
        event.channelId,
        <String>[event.messageId],
      ),
      MessagesDeletedBulk(:final event) => (event.channelId, event.ids),
      _ => ('', const <String>[]),
    };
    for (final String id in ids) {
      _recentlyDeletedIds
        ..remove('$channelId:$id')
        ..add('$channelId:$id');
    }
    while (_recentlyDeletedIds.length > _kRecentlyDeletedIdLimit) {
      _recentlyDeletedIds.remove(_recentlyDeletedIds.first);
    }
  }

  bool _liveCreateSkipsMessages({
    required String channelId,
    required String messageId,
    required String? previousChannelLastMessageId,
    required List<Message> messages,
  }) =>
      !_recentlyDeletedIds.contains(
        '$channelId:$previousChannelLastMessageId',
      ) &&
      liveCreateSkipsMessages(
        messageId: messageId,
        previousChannelLastMessageId: previousChannelLastMessageId,
        loadedTailId: newestServerBackedMessageId(messages),
      );

  bool loadedTailBehindServer({
    required String channelId,
    required String messageId,
    required String? previousChannelLastMessageId,
  }) =>
      state.channelId == channelId &&
      _liveCreateSkipsMessages(
        channelId: channelId,
        messageId: messageId,
        previousChannelLastMessageId: previousChannelLastMessageId,
        messages: state.messages,
      );

  void markLoadedTailBehind() {
    if (_tailBehindScheduled) {
      return;
    }
    _tailBehindScheduled = true;
    final String channelId = state.channelId;
    scheduleMicrotask(() {
      _tailBehindScheduled = false;
      if (!ref.mounted ||
          state.channelId != channelId ||
          state.hasMoreNewerMessages) {
        return;
      }
      talker.debug(
        '[ChatPagination] loaded tail behind server channel=$channelId',
      );
      state = state.copyWith(hasMoreNewerMessages: true);
      unawaited(_ctx.pagination.loadNewer());
    });
  }

  void reset() {
    _realtimeQueue.clear();
    swapCommits.clear();
    armedSwap = null;
  }
}

const int _kRecentlyDeletedIdLimit = 512;

class _RealtimeWrite {
  _RealtimeWrite(this.ordinal, this.events);

  final int ordinal;
  final List<MessageRealtimeEvent> events;
}

class ArmedWindowSwap {
  ArmedWindowSwap({required this.token, required this.channelId});

  final int token;
  final String channelId;
}

class WindowSwapCommit {
  WindowSwapCommit({
    required this.token,
    required this.channelId,
    required this.fetchOrdinal,
    required this.stillValid,
    required this.write,
  });

  final int token;
  final String channelId;

  final int fetchOrdinal;

  final bool Function() stillValid;

  final void Function() write;

  final Completer<bool> done = Completer<bool>();
}
