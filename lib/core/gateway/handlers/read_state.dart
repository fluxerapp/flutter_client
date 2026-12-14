import 'dart:async';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_decisions.dart';
import 'package:fluxer_app/features/channels/data/read_state_persist.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isGuildTextBasedChannel, isThreadChannelType;
import 'package:fluxer_app/features/channels/utils/quiet_stage_message.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

class ReadStateHandler {
  ReadStateHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<UserGuildSettingsResponse?> guildSettingsForStorage(
    String guildStorageId,
  ) async {
    final row = await _gateway.database.userGuildSettingsDao.getByGuildId(
      guildStorageId,
    );
    if (row == null) {
      return null;
    }
    return decodeUserGuildSettings(row.data);
  }

  Future<ReadStateIncomingMessageDecision> readStateDecisionForCreatedMessage(
    Message msg, {
    required bool isDm,
    required bool mentionsCurrentUser,
    required String? previousChannelLastMessageId,
    required String? liveTailPredecessorId,
    required MessageMentionContext mentionCtx,
  }) async {
    final bool isOwnMessage = countsAsOwnMessage(
      authorId: msg.authorId,
      type: msg.type,
      currentUserId: _ctx.selfUserId,
    );
    final ReadStateWriteBatcher? batcher = _gateway.readStateWriteBatcher;
    final ReadStateAckCursor? cursor = batcher == null
        ? null
        : (batcher.peekCursor(msg.channelId) ??
              await batcher.ensureCursor(msg.channelId));
    final db.ReadState? readState = cursor == null
        ? await _gateway.database.readStateDao.getReadState(msg.channelId)
        : null;
    final String? ackMessageId =
        cursor?.lastMessageId ?? readState?.lastMessageId;
    final readStateKnown = ackMessageId != null;
    final manual = cursor?.manual ?? readState?.manual ?? false;
    final int mentionCount =
        cursor?.mentionCount ?? readState?.mentionCount ?? 0;
    final authorBlocked =
        !isOwnMessage && mentionCtx.blockedUserIds.contains(msg.authorId);
    final hadUnread =
        readStateKnown &&
        compareSnowflakeIds(ackMessageId, previousChannelLastMessageId) < 0;
    final hadUnreadOrMentions =
        mentionCount > 0 ||
        hadUnread ||
        (_gateway.readStateWriteBatcher?.hasPendingUnread(msg.channelId) ??
            false);
    final bool loadedTailCurrent =
        !(_gateway.loadedTailBehindServer?.call(
              channelId: msg.channelId,
              messageId: msg.id,
              previousChannelLastMessageId: liveTailPredecessorId,
            ) ??
            false);
    final autoAckActive =
        !_ctx.disposed &&
        !manual &&
        loadedTailCurrent &&
        (_gateway.isAutoAckActive?.call(msg.channelId) ?? false);
    final bool liveTail =
        loadedTailCurrent &&
        (_gateway.isAtLiveTail?.call(msg.channelId) ?? true);
    return resolveReadStateIncomingMessageDecision(
      ReadStateIncomingMessageInput(
        isCurrentUserAuthor: isOwnMessage,
        automaticAckEnabled: autoAckActive,
        isAtBottom: liveTail,
        authorBlocked: authorBlocked,
        hadUnreadOrMentions: hadUnreadOrMentions,
        readStateKnown: readStateKnown,
        messageId: msg.id,
        ackMessageId: ackMessageId,
        previousLastMessageId: previousChannelLastMessageId,
        quiet: isQuietStageMessage(
          type: msg.type,
          mentionEveryone: msg.mentionEveryone,
        ),
      ),
    );
  }

  Future<void> applyReadStateDecisionForCreatedMessage(
    Message msg, {
    required bool isDm,
    required bool mentionsCurrentUser,
    required String? previousChannelLastMessageId,
    required ReadStateIncomingMessageDecision decision,
  }) async {
    switch (decision.kind) {
      case ReadStateIncomingMessageKind.ackCurrentUserMessage:
        _gateway.ackBatcher?.cancelIfCovered(msg.channelId, msg.id);
        await _enqueueOrAckReadState(
          channelId: msg.channelId,
          messageId: msg.id,
          clearSticky: true,
          markDmRead: false,
        );
        await _gateway.readStateWriteBatcher?.flushAck(msg.channelId);
        return;
      case ReadStateIncomingMessageKind.ackAutomaticMessage:
      case ReadStateIncomingMessageKind.ackBlockedMessage:
      case ReadStateIncomingMessageKind.ackQuietMessage:
        await _enqueueOrAckReadState(
          channelId: msg.channelId,
          messageId: msg.id,
          clearSticky: false,
          markDmRead: isDm,
        );
        _gateway.ackBatcher?.queue(
          channelId: msg.channelId,
          messageId: msg.id,
          immediate: false,
          hadMentions: false,
        );
        return;
      case ReadStateIncomingMessageKind.ignoreBlockedMessage:
      case ReadStateIncomingMessageKind.ignoreQuietMessage:
      case ReadStateIncomingMessageKind.coveredByAck:
        return;
      case ReadStateIncomingMessageKind.recordUnread:
        if (_gateway.readStateWriteBatcher != null) {
          final shouldMention = isDm
              ? !await _isDmMuted(msg.channelId)
              : mentionsCurrentUser;
          final String? seedAckCandidate =
              (decision.initializeUnknownReadState && !isDm)
              ? (previousChannelLastMessageId ??
                    snowflakeAtPreviousMillisecond(msg.id))
              : null;
          _gateway.readStateWriteBatcher!.enqueueUnread(
            channelId: msg.channelId,
            messageId: msg.id,
            shouldMention: shouldMention,
            isDm: isDm,
            seedAckCandidate: seedAckCandidate,
          );
        } else {
          final readState = await _gateway.database.readStateDao.getReadState(
            msg.channelId,
          );
          await _recordUnreadForCreatedMessage(
            msg,
            isDm: isDm,
            existing: readState,
            mentionsCurrentUser: mentionsCurrentUser,
            seedAck: decision.initializeUnknownReadState,
            previousChannelLastMessageId: previousChannelLastMessageId,
          );
        }
        return;
    }
  }

  Future<void> _enqueueOrAckReadState({
    required String channelId,
    required String messageId,
    required bool clearSticky,
    required bool markDmRead,
  }) async {
    if (_gateway.readStateWriteBatcher != null) {
      _gateway.readStateWriteBatcher!.enqueueAck(
        channelId: channelId,
        messageId: messageId,
        clearSticky: clearSticky,
      );
      return;
    }
    final existing = await _gateway.database.readStateDao.getReadState(
      channelId,
    );
    await _ackReadStateForCreatedMessage(
      channelId: channelId,
      messageId: messageId,
      existing: existing,
      clearSticky: clearSticky,
      markDmRead: markDmRead,
    );
  }

  Future<void> _ackReadStateForCreatedMessage({
    required String channelId,
    required String messageId,
    required db.ReadState? existing,
    required bool clearSticky,
    required bool markDmRead,
  }) async {
    await upsertReadStateIfChanged(
      _gateway.database,
      db.ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(messageId),
        mentionCount: const Value(0),
        lastPinTimestamp: Value(existing?.lastPinTimestamp),
        manual: const Value(false),
        stickyUnreadMessageId: clearSticky
            ? const Value(null)
            : Value(existing?.stickyUnreadMessageId),
        version: Value(existing?.version),
      ),
    );
    if (markDmRead) {
      await _gateway.database.dmChannelDao.markAsRead(channelId);
    }
  }

  Future<void> _recordUnreadForCreatedMessage(
    Message msg, {
    required bool isDm,
    required db.ReadState? existing,
    required bool mentionsCurrentUser,
    required bool seedAck,
    required String? previousChannelLastMessageId,
  }) async {
    final shouldMention = isDm
        ? !await _isDmMuted(msg.channelId)
        : mentionsCurrentUser;
    final String? ackMessageId = (seedAck && !isDm)
        ? (previousChannelLastMessageId ??
              snowflakeAtPreviousMillisecond(msg.id))
        : existing?.lastMessageId;
    final mentionCount =
        (existing?.mentionCount ?? 0) + (shouldMention ? 1 : 0);
    final bool readStateChanged =
        existing == null ||
        existing.lastMessageId != ackMessageId ||
        shouldMention;
    if (readStateChanged) {
      await upsertReadStateIfChanged(
        _gateway.database,
        db.ReadStatesCompanion(
          channelId: Value(msg.channelId),
          lastMessageId: Value(ackMessageId),
          mentionCount: Value(mentionCount),
          lastPinTimestamp: Value(existing?.lastPinTimestamp),
          manual: Value(existing?.manual ?? false),
          stickyUnreadMessageId: Value(existing?.stickyUnreadMessageId),
          version: Value(existing?.version),
        ),
      );
    }
    if (isDm) {
      await _gateway.database.dmChannelDao.incrementUnreadCount(msg.channelId);
    }
  }

  Future<String?> currentLastMessageId(
    String channelId, {
    required bool isDm,
    required String? fallback,
  }) async {
    final String? stored = isDm
        ? (await _gateway.database.dmChannelDao.getDmChannelById(
            channelId,
          ))?.lastMessageId
        : (await _gateway.database.channelDao.getChannelById(
            channelId,
          ))?.lastMessageId;
    String? newest = fallback;
    for (final String? candidate in <String?>[
      stored,
      _gateway.channelLastMessageIndex?.lastMessageIdFor(channelId),
    ]) {
      if (candidate != null &&
          candidate.isNotEmpty &&
          compareSnowflakeIds(candidate, newest) > 0) {
        newest = candidate;
      }
    }
    return newest;
  }

  Future<bool> _isDmMuted(String channelId) async {
    final settingsRow = await _gateway.database.userGuildSettingsDao
        .getByGuildId('@me');
    final settings = settingsRow == null
        ? null
        : decodeUserGuildSettings(settingsRow.data);
    return isChannelOverrideMuted(
      settings?.channelOverrides?[channelId],
      now: DateTime.now(),
    );
  }

  Future<void> handleMessageAck(MessageAckEvent event) async {
    final mentionCount = event.mentionCount ?? 0;
    final manual = event.manual ?? false;
    final ReadStateAckCursor? cursor = _gateway.readStateWriteBatcher == null
        ? null
        : await _gateway.readStateWriteBatcher!.ensureCursor(event.channelId);
    final current = cursor == null
        ? await _gateway.database.readStateDao.getReadState(event.channelId)
        : null;

    final decision = resolveReadStateServerAckDecision(
      ReadStateServerAckInput(
        messageId: event.messageId,
        ackMessageId: cursor?.lastMessageId ?? current?.lastMessageId,
        serverVersion: cursor?.version ?? current?.version,
        version: event.version,
        manual: manual,
        hasMentionCount: event.mentionCount != null,
      ),
    );

    final shouldWrite = switch (decision.kind) {
      ReadStateServerAckKind.ignoreStaleVersion => false,
      ReadStateServerAckKind.ignoreOlderMessage => false,
      ReadStateServerAckKind.refreshCurrentAck =>
        decision.shouldUpdateMentionCount,
      ReadStateServerAckKind.applyManualAck => true,
      ReadStateServerAckKind.advanceAck => true,
    };
    if (decision.kind != ReadStateServerAckKind.ignoreStaleVersion) {
      unawaited(
        PushNotificationClear.cancelForChannel(
          event.channelId,
          upToMessageId: event.messageId,
        ),
      );
    }
    if (decision.kind != ReadStateServerAckKind.ignoreStaleVersion &&
        decision.kind != ReadStateServerAckKind.ignoreOlderMessage) {
      _gateway.ackBatcher?.cancelIfCovered(event.channelId, event.messageId);
    }
    if (!shouldWrite) {
      return;
    }

    await _gateway.readStateWriteBatcher?.flush(event.channelId);
    final String? sticky = await _writeServerAck(
      channelId: event.channelId,
      messageId: event.messageId,
      mentionCount: mentionCount,
      manual: manual,
      current: current,
      stickyUnreadMessageId: cursor?.stickyUnreadMessageId,
      lastPinTimestamp: cursor?.lastPinTimestamp,
      version: event.version ?? cursor?.version,
      flags: event.flags,
    );
    _gateway.readStateWriteBatcher?.adoptPersisted(
      channelId: event.channelId,
      lastMessageId: event.messageId,
      mentionCount: mentionCount,
      manual: manual,
      stickyUnreadMessageId: sticky,
      lastPinTimestamp: cursor?.lastPinTimestamp ?? current?.lastPinTimestamp,
      version: event.version ?? cursor?.version ?? current?.version,
      flags: event.flags,
    );
    _ctx.emit(
      () => _gateway.onMessageAcked?.call(event.channelId, manual: manual),
    );
  }

  Future<String?> _writeServerAck({
    required String channelId,
    required String messageId,
    required int mentionCount,
    required bool manual,
    required db.ReadState? current,
    required String? stickyUnreadMessageId,
    required String? lastPinTimestamp,
    required String? version,
    int? flags,
  }) async {
    final existingSticky =
        current?.stickyUnreadMessageId ?? stickyUnreadMessageId;
    final String? newSticky;
    if (manual) {
      newSticky = existingSticky ?? messageId;
    } else if (existingSticky != null &&
        compareSnowflakeIds(messageId, existingSticky) < 0) {
      newSticky = existingSticky;
    } else {
      newSticky = null;
    }
    await upsertReadStateIfChanged(
      _gateway.database,
      db.ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(messageId),
        mentionCount: Value(mentionCount),
        lastPinTimestamp: Value(current?.lastPinTimestamp ?? lastPinTimestamp),
        manual: Value(manual),
        stickyUnreadMessageId: Value(newSticky),
        version: Value(version ?? current?.version),
        flags: flags == null ? const Value.absent() : Value(flags),
      ),
    );
    final dm = await _gateway.database.dmChannelDao.getDmChannelById(channelId);
    if (dm != null) {
      await _gateway.database.dmChannelDao.updateUnreadCount(
        channelId,
        mentionCount,
      );
    }
    return newSticky;
  }

  Future<void> handlePassiveUpdates(PassiveUpdatesEvent event) async {
    final List<VoiceState> voiceStates =
        event.voiceStates ?? const <VoiceState>[];
    logGatewayDebug(
      () => talker.debug(
        '[Gateway] PASSIVE_UPDATES: '
        'channels=${event.channels.length}, '
        'voiceStates=${voiceStates.length}',
      ),
    );

    if (event.channels.isNotEmpty) {
      await _applyPassiveLastMessageUpdates(
        guildId: event.guildId,
        channels: event.channels,
      );
    }

    if (voiceStates.isNotEmpty) {
      for (final VoiceState voiceState in voiceStates) {
        _ctx.members.hydrateEmbeddedMember(
          voiceState.guildId ?? event.guildId,
          voiceState.member,
        );
      }
      final List<VoiceState> storedVoiceStates = <VoiceState>[
        for (final VoiceState voiceState in voiceStates)
          _ctx.stage.storedStageVoiceState(
            voiceState.guildId == null
                ? voiceState.withGuildId(event.guildId)
                : voiceState,
          ),
      ];
      _ctx.emit(() => _gateway.onPassiveVoiceStates?.call(storedVoiceStates));
    }
    final List<GatewayStageCounts>? stageCounts = event.stageCounts;
    if (stageCounts != null && stageCounts.isNotEmpty) {
      _ctx.emit(() => _gateway.onStageCounts?.call(event.guildId, stageCounts));
    }
  }

  Future<void> _applyPassiveLastMessageUpdates({
    required String guildId,
    required Map<String, String> channels,
  }) async {
    final updates = <String, String>{};
    final Map<String, db.Channel> known = <String, db.Channel>{
      for (final db.Channel channel
          in await _gateway.database.channelDao.getChannelsByIds(
            channels.keys.toList(),
          ))
        channel.id: channel,
    };
    for (final entry in channels.entries) {
      final db.Channel? channel = known[entry.key];
      if (channel == null ||
          channel.guildId != guildId ||
          !(isGuildTextBasedChannel(channel.type) ||
              isThreadChannelType(channel.type))) {
        continue;
      }
      final existing = channel.lastMessageId;
      if (existing != null && compareSnowflakeIds(entry.value, existing) <= 0) {
        continue;
      }
      updates[entry.key] = entry.value;
    }
    if (updates.isEmpty) {
      return;
    }
    await _gateway.database.transaction(() async {
      for (final entry in updates.entries) {
        await _gateway.database.channelDao.advanceLastMessageIdSilently(
          entry.key,
          entry.value,
        );
      }
    });
    _gateway.channelLastMessageIndex?.applyBatch(updates);
  }
}
