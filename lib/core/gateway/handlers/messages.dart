import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/message_mention_context_cache.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_decisions.dart';
import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isThreadChannelType;
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/guilds/utils/notification_resolution.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

const int _messageTypeThreadStarter = 21;

class MessageHandler {
  MessageHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleMessageCreate(MessageCreateEvent event) async {
    _ctx.members.hydrateEmbeddedMember(event.guildId, event.member);
    _ctx.members.hydrateMentionMembers(event.guildId, event.mentionMembers);
    await _ingestMessageThread(event.message, event.guildId);
    final String channelId = event.message.channelId;
    final int? channelType = event.channelType;
    final String? threadGuildId =
        event.guildId != null &&
            (channelType == null || isThreadChannelType(channelType))
        ? event.guildId
        : null;
    final MessageMentionContextCache? mentionCache =
        _gateway.messageMentionContextCache;
    late final MessageMentionContext resolvedMentionCtx;
    late final ChannelResolution channelResolution;
    if (mentionCache != null) {
      resolvedMentionCtx = await mentionCache.contextFor(
        currentUserId: _ctx.selfUserId,
        channelId: channelId,
      );
      channelResolution = await mentionCache.resolveChannel(
        channelId,
        unknownGuildId: threadGuildId,
      );
    } else {
      final db.Channel? priorChannel = await _gateway.database.channelDao
          .getChannelById(channelId);
      final db.DmChannel? priorDm = priorChannel == null
          ? await _gateway.database.dmChannelDao.getDmChannelById(channelId)
          : null;
      channelResolution = priorChannel != null
          ? ChannelResolution.guild(
              guildStorageId: priorChannel.guildId,
              guildChannel: priorChannel,
            )
          : (priorDm == null && threadGuildId != null)
          ? ChannelResolution.unknownGuildChannel(guildStorageId: threadGuildId)
          : ChannelResolution.private(
              guildStorageId: '@me',
              dmChannel: priorDm,
            );
      resolvedMentionCtx = await buildMessageMentionContext(
        _gateway.database,
        currentUserId: _ctx.selfUserId,
        channelId: channelId,
      );
    }
    final bool unknownThread =
        channelResolution.isGuild && channelResolution.guildChannel == null;
    final MessageMentionContext mentionCtx = unknownThread
        ? unknownThreadMentionContext(resolvedMentionCtx)
        : resolvedMentionCtx;
    final bool mentionsCurrentUser = messageMentionsUser(
      mentionCtx,
      authorId: event.message.author.id,
      mentionedUserIds: event.message.mentions.map((u) => u.id).toList(),
      mentionEveryone: event.message.mentionEveryone,
      mentionRoleIds: event.message.mentionRoles,
    );
    final bool isDm = !channelResolution.isGuild;
    final String? previousChannelLastMessageId = channelResolution.isGuild
        ? channelResolution.guildChannel?.lastMessageId
        : channelResolution.dmChannel?.lastMessageId;
    final String? liveTailPredecessorId = await _ctx.readState
        .currentLastMessageId(
          channelId,
          isDm: isDm,
          fallback: previousChannelLastMessageId,
        );
    final msg = Message.fromSdk(
      event.message,
      currentUserId: _ctx.selfUserId,
    ).copyWith(isMentioned: mentionsCurrentUser);

    _ctx.emit(() => _gateway.onTypingClear?.call(msg.channelId, msg.authorId));
    _notifyOwnMessageCreated(event);

    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(_gateway.database, event.message));
    }

    final ReadStateIncomingMessageDecision decision = await _ctx.readState
        .readStateDecisionForCreatedMessage(
          msg,
          isDm: isDm,
          mentionsCurrentUser: mentionsCurrentUser,
          previousChannelLastMessageId: previousChannelLastMessageId,
          liveTailPredecessorId: liveTailPredecessorId,
          mentionCtx: mentionCtx,
        );
    final bool acknowledgedByGateway =
        decision.kind == ReadStateIncomingMessageKind.ackCurrentUserMessage ||
        decision.kind == ReadStateIncomingMessageKind.ackAutomaticMessage ||
        decision.kind == ReadStateIncomingMessageKind.ackBlockedMessage;

    if (!unknownThread) {
      await _ctx.readState.applyReadStateDecisionForCreatedMessage(
        msg,
        isDm: isDm,
        mentionsCurrentUser: mentionsCurrentUser,
        previousChannelLastMessageId: previousChannelLastMessageId,
        decision: decision,
      );
    }

    if (mentionsCurrentUser &&
        !isDm &&
        !acknowledgedByGateway &&
        !mentionCtx.blockedUserIds.contains(msg.authorId) &&
        (_gateway.resolveMentionFilters?.call() ?? const MentionFilters())
            .includes(
              inGuild: channelResolution.isGuild,
              mentionsEveryone: event.message.mentionEveryone,
              mentionsRoles: event.message.mentionRoles.isNotEmpty,
            )) {
      if (_gateway.mentionFeedWriteBatcher != null) {
        _gateway.mentionFeedWriteBatcher!.enqueue(
          messageId: msg.id,
          channelId: msg.channelId,
        );
      } else {
        await _gateway.database.notificationDao.prependMentionRow(
          messageId: msg.id,
          channelId: msg.channelId,
        );
      }
    }

    final UserGuildSettingsResponse? guildSettings = await _ctx.readState
        .guildSettingsForStorage(channelResolution.guildStorageId);
    final DateTime now = DateTime.now();
    final GuildNotificationContext? guildContext = channelResolution.isGuild
        ? GuildNotificationContext.fromServer(
            await _gateway.database.guildDao.getServerById(
              channelResolution.guildChannel?.guildId ??
                  channelResolution.guildStorageId,
            ),
          )
        : null;
    final db.Channel? resolvedGuildChannel = channelResolution.guildChannel;
    final bool isThreadMessage =
        unknownThread ||
        (resolvedGuildChannel != null &&
            isThreadChannelType(resolvedGuildChannel.type));
    final db.Channel? threadParent =
        isThreadMessage && resolvedGuildChannel?.parentId != null
        ? await _gateway.database.channelDao.getChannelById(
            resolvedGuildChannel!.parentId!,
          )
        : null;
    final db.ThreadMember? threadMember = isThreadMessage && !unknownThread
        ? await _gateway.database.threadDao.getMember(channelId)
        : null;
    final UserNotificationSettings notificationLevel = isThreadMessage
        ? resolveThreadMessageNotifications(
            threadId: channelId,
            parent: threadParent,
            member: threadMember,
            guildSettings: guildSettings,
            guildContext: guildContext,
          )
        : channelResolution.isGuild && resolvedGuildChannel != null
        ? resolveMessageNotifications(
            channel: resolvedGuildChannel,
            guildSettings: guildSettings,
            guildContext: guildContext,
          )
        : resolvePrivateMessageNotifications(
            guildSettings: guildSettings,
            channelId: channelId,
          );
    final bool isChannelMuted = isThreadMessage
        ? isThreadMuted(
            threadId: channelId,
            parent: threadParent,
            member: threadMember,
            guildSettings: guildSettings,
            now: now,
          )
        : channelResolution.isGuild && resolvedGuildChannel != null
        ? isGuildOrCategoryOrChannelMuted(
            channel: resolvedGuildChannel,
            guildSettings: guildSettings,
            now: now,
          )
        : isChannelOverrideMuted(
            guildSettings?.channelOverrides?[channelId],
            now: now,
          );

    _ctx.emit(
      () => _gateway.onMessageCreate?.call(
        MessageCreateDispatch(
          event: event,
          snapshot: MessagePersistSnapshot(
            mentionsCurrentUser: mentionsCurrentUser,
            isDm: isDm,
            acknowledgedByGateway: acknowledgedByGateway,
            notificationLevel: notificationLevel,
            isChannelMuted: isChannelMuted,
            previousChannelLastMessageId: liveTailPredecessorId,
          ),
        ),
      ),
    );

    final db.Channel? threadChannel = channelResolution.guildChannel;
    final bool countsTowardThread =
        threadChannel != null &&
        isThreadChannelType(threadChannel.type) &&
        msg.id != channelId &&
        msg.type != _messageTypeThreadStarter;

    if (_gateway.messageWriteBatcher != null) {
      _gateway.messageWriteBatcher!.enqueueMessage(
        companion: msg.toCompanion(),
        channelId: msg.channelId,
        messageId: msg.id,
        countsTowardThread: countsTowardThread,
        previousLastMessageId: liveTailPredecessorId,
        dmUpdate: isDm
            ? DmLastMessageUpdate(
                messageId: msg.id,
                content: msg.content,
                authorId: msg.authorId,
                timestamp: msg.timestamp,
              )
            : null,
      );
    } else {
      if (countsTowardThread) {
        await _gateway.database.threadDao.bumpMessageCounters(
          channelId,
          delta: 1,
        );
      }
      await _gateway.database.messageDao.upsertMessage(msg.toCompanion());
      await extendMessageSegmentsWithLiveMessages(
        _gateway.database,
        channelId: msg.channelId,
        messages: <({String id, String? previousLastMessageId})>[
          (id: msg.id, previousLastMessageId: liveTailPredecessorId),
        ],
      );
      await _gateway.database.channelDao.updateLastMessageId(
        msg.channelId,
        msg.id,
      );
      if (isDm) {
        await _gateway.database.dmChannelDao.updateLastMessage(
          msg.channelId,
          msg.id,
          msg.content,
          msg.authorId,
          msg.timestamp,
        );
      }
    }
  }

  void _notifyOwnMessageCreated(MessageCreateEvent event) {
    if (event.message.webhookId != null ||
        !countsAsOwnMessage(
          authorId: event.message.author.id,
          type: event.message.type.json,
          currentUserId: _ctx.selfUserId,
        )) {
      return;
    }
    _ctx.emit(
      () => _gateway.onOwnMessageCreated?.call(
        event.message.channelId,
        event.message.timestamp,
      ),
    );
  }

  Future<void> handleSavedMessageCreate(SavedMessageCreateEvent event) async {
    final Message msg = Message.fromSdk(
      event.message,
      currentUserId: _ctx.selfUserId,
    );
    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(_gateway.database, event.message));
    }
    await _gateway.database.transaction(() async {
      await _gateway.database.messageDao.upsertMessage(msg.toCompanion());
      await _gateway.database.savedMessageDao.addSavedMessage(event.message.id);
    });
    _ctx.emit(() => _gateway.onSavedMessageCreate?.call(msg));
  }

  Future<void> handleMessageUpdate(MessageUpdateEvent event) async {
    _ctx.members.hydrateEmbeddedMember(event.guildId, event.member);
    _ctx.members.hydrateMentionMembers(event.guildId, event.mentionMembers);
    await _ingestMessageThread(event.message, event.guildId);
    final msg = Message.fromSdk(event.message, currentUserId: _ctx.selfUserId);
    final MessageMentionContextCache? mentionCache =
        _gateway.messageMentionContextCache;
    final MessageMentionContext mentionCtx = mentionCache != null
        ? await mentionCache.contextFor(
            currentUserId: _ctx.selfUserId,
            channelId: event.message.channelId,
          )
        : await buildMessageMentionContext(
            _gateway.database,
            currentUserId: _ctx.selfUserId,
            channelId: event.message.channelId,
          );
    final bool mentionsCurrentUser = messageMentionsUser(
      mentionCtx,
      authorId: event.message.author.id,
      mentionedUserIds: event.message.mentions.map((u) => u.id).toList(),
      mentionEveryone: event.message.mentionEveryone,
      mentionRoleIds: event.message.mentionRoles,
    );
    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(_gateway.database, event.message));
    }
    db.MessagesCompanion companion = msg
        .copyWith(isMentioned: mentionsCurrentUser)
        .toCompanion()
        .copyWith(reactionsJson: const Value.absent());
    if (msg.replyToId == null) {
      companion = companion.copyWith(replyToId: const Value.absent());
    }
    if (msg.messageReference == null) {
      companion = companion.copyWith(
        messageReferenceJson: const Value.absent(),
      );
    }
    if (msg.call == null) {
      companion = companion.copyWith(callJson: const Value.absent());
    }
    if (msg.editedTimestamp == null) {
      companion = companion.copyWith(editedTimestamp: const Value.absent());
    }
    final MessagePoll? incomingPoll = msg.poll;
    final MessagePoll? mergedPoll = incomingPoll == null
        ? null
        : await _ctx.reactions.writePoll(
            msg.channelId,
            msg.id,
            (MessagePoll current) => current.mergeUpdate(incomingPoll),
          );
    if (incomingPoll == null || mergedPoll != null) {
      companion = companion.copyWith(pollJson: const Value.absent());
    }
    final db.MessagesCompanion stored = msg.threadJson == null
        ? companion.copyWith(threadJson: const Value.absent())
        : companion;
    if (!(_gateway.messageWriteBatcher?.mergePendingUpdate(stored) ?? false)) {
      await _gateway.database.messageDao.upsertMessage(stored);
    }
    final db.DmChannel? dm = event.guildId == null
        ? await _gateway.database.dmChannelDao.getDmChannelById(msg.channelId)
        : null;
    if (dm != null && dm.lastMessageId == msg.id) {
      await _gateway.database.dmChannelDao.updateLastMessage(
        msg.channelId,
        msg.id,
        msg.content,
        msg.authorId,
        msg.timestamp,
      );
    }
    _ctx.emit(
      () => _gateway.onMessageUpdate?.call(
        event,
        mentionsCurrentUser: mentionsCurrentUser,
      ),
    );
    final MessagePoll? poll = mergedPoll ?? incomingPoll;
    if (poll != null) {
      _ctx.emit(
        () => _gateway.onMessagePollChange?.call(msg.channelId, msg.id, poll),
      );
    }
  }

  List<String> _idsNotDroppedFromBatcher(
    String channelId,
    List<String> messageIds,
  ) {
    final Set<String> dropped =
        _gateway.messageWriteBatcher?.dropPending(channelId, messageIds) ??
        const <String>{};
    if (dropped.isEmpty) {
      return messageIds;
    }
    return <String>[
      for (final String id in messageIds)
        if (!dropped.contains(id)) id,
    ];
  }

  Future<void> _lowerThreadMessageCount({
    required String? guildId,
    required String channelId,
    required List<String> messageIds,
  }) async {
    if (guildId == null) {
      return;
    }
    final int counted = messageIds.where((String id) => id != channelId).length;
    if (counted == 0) {
      return;
    }
    final db.Channel? thread = await _gateway.database.channelDao
        .getChannelById(channelId);
    if (thread != null && isThreadChannelType(thread.type)) {
      await _gateway.database.threadDao.bumpMessageCounters(
        channelId,
        delta: -counted,
      );
    }
  }

  Future<void> handleMessageDelete(MessageDeleteEvent event) async {
    await _lowerThreadMessageCount(
      guildId: event.guildId,
      channelId: event.channelId,
      messageIds: _idsNotDroppedFromBatcher(event.channelId, <String>[
        event.messageId,
      ]),
    );
    await _deleteMessages(
      channelId: event.channelId,
      messageIds: [event.messageId],
    );
    _ctx.emit(() => _gateway.onMessageDelete?.call(event));
  }

  Future<void> _deleteMessages({
    required String channelId,
    required List<String> messageIds,
  }) async {
    if (messageIds.isEmpty) {
      return;
    }
    _gateway.messageWriteBatcher?.dropPending(channelId, messageIds);
    await _gateway.messageWriteBatcher?.settle(channelId, messageIds);

    unawaited(
      PushNotificationClear.removeMessages(channelId, messageIds).catchError(
        (Object error, StackTrace stackTrace) => talker.warning(
          '[Gateway] Could not clear notifications for deleted messages',
          error,
          stackTrace,
        ),
      ),
    );
    await _gateway.database.transaction(() async {
      await _gateway.database.notificationDao.deleteMentionRows(messageIds);
      await _gateway.database.savedMessageDao.removeSavedMessages(messageIds);
      await _gateway.database.messageDao.deleteMessages(channelId, messageIds);
    });

    final repository = _gateway.readStateRepository;
    if (repository != null) {
      await repository.reconcileAfterMessageDelete(
        channelId: channelId,
        deletedMessageIds: messageIds,
      );
      final ChannelLastMessageIndex? index = _gateway.channelLastMessageIndex;
      if (index != null &&
          messageIds.contains(index.lastMessageIdFor(channelId))) {
        final db.Channel? row = await _gateway.database.channelDao
            .getChannelById(channelId);
        if (row != null) {
          index.setLastMessageId(channelId, row.lastMessageId);
        }
      }
    }
  }

  Future<void> handleMessageDeleteBulk(MessageDeleteBulkEvent event) async {
    await _lowerThreadMessageCount(
      guildId: event.guildId,
      channelId: event.channelId,
      messageIds: _idsNotDroppedFromBatcher(event.channelId, event.ids),
    );
    await _deleteMessages(channelId: event.channelId, messageIds: event.ids);
    _ctx.emit(() => _gateway.onMessageDeleteBulk?.call(event));
  }

  Future<void> _ingestMessageThread(
    MessageResponseSchema message,
    String? guildId,
  ) async {
    final ThreadChannelResponse? thread = message.thread;
    final String? threadGuildId = thread?.guildId ?? guildId;
    if (thread == null || threadGuildId == null) {
      return;
    }
    final ChannelResponse channel;
    try {
      channel = ChannelResponse.fromJson(<String, Object?>{
        ...jsonDecode(jsonEncode(thread.toJson())) as Map<String, Object?>,
        'guild_id': threadGuildId,
      });
    } on Object catch (error) {
      talker.warning(
        '[Gateway] Unreadable message thread ${thread.id}: $error',
      );
      return;
    }
    await _ctx.channels.handleThreadUpsert(channel, newlyCreated: false);
  }

  void invalidateMentionCacheForChannel(String channelId, {String? guildId}) {
    _gateway.messageMentionContextCache?.invalidateChannel(channelId);
    if (guildId != null) {
      _gateway.messageMentionContextCache?.invalidateGuild(guildId);
    }
  }
}
