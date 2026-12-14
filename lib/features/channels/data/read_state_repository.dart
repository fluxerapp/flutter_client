import 'dart:async';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/tray/registry.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/data/read_state_decisions.dart';
import 'package:fluxer_app/features/channels/data/read_state_persist.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_dart/export.dart';

const int readStateFlagIsThread = 1 << 1;

class ReadStateRepository {
  ReadStateRepository(
    this._client,
    this._db, {
    this._batcher,
    this._trayRegistry,
  });

  final FluxerClient _client;
  final FluxerDatabase _db;
  final AckBatcher? _batcher;
  final PushTrayRegistry? _trayRegistry;

  Future<void> ackLatest(String channelId) async {
    final prior = await _db.readStateDao.getReadState(channelId);
    final hadMentions = (prior?.mentionCount ?? 0) > 0;
    final messageId = await applyLocalAckLatest(channelId);
    if (messageId == null) {
      return;
    }
    final batcher = _batcher;
    if (batcher != null) {
      batcher.queue(
        channelId: channelId,
        messageId: messageId,
        immediate: false,
        hadMentions: hadMentions,
      );
      return;
    }
    await sendAckHttp(channelId, messageId);
  }

  Future<void> clearSticky(String channelId) =>
      _db.readStateDao.clearStickyUnread(channelId);

  Future<void> applyAckResponse(ReadStateAckResponse response) async {
    for (final rs in response.readStates) {
      final String? messageId = rs.lastMessageId;
      if (messageId == null) {
        continue;
      }
      final current = await _db.readStateDao.getReadState(rs.id);
      final ReadStateServerAckDecision decision =
          resolveReadStateServerAckDecision(
            ReadStateServerAckInput(
              messageId: messageId,
              ackMessageId: current?.lastMessageId,
              serverVersion: current?.version,
              version: rs.version,
              manual: false,
              hasMentionCount: true,
            ),
          );
      if (decision.kind == ReadStateServerAckKind.ignoreStaleVersion ||
          decision.kind == ReadStateServerAckKind.ignoreOlderMessage) {
        continue;
      }
      await upsertReadStateIfChanged(
        _db,
        ReadStatesCompanion(
          channelId: Value(rs.id),
          lastMessageId: Value(messageId),
          mentionCount: Value(rs.mentionCount),
          version: Value(rs.version),
          flags: rs.flags == null ? const Value.absent() : Value(rs.flags),
        ),
      );
      final dm = await _db.dmChannelDao.getDmChannelById(rs.id);
      if (dm != null) {
        await _db.dmChannelDao.updateUnreadCount(rs.id, rs.mentionCount);
      }
    }
  }

  Future<String?> applyLocalAckLatest(String channelId) async {
    final messageId = await latestAckableMessageId(channelId);
    if (messageId == null || messageId.isEmpty) {
      return null;
    }

    final current = await _db.readStateDao.getReadState(channelId);
    if (current?.lastMessageId == messageId &&
        current?.mentionCount == 0 &&
        current?.manual != true) {
      _syncPushTray(channelId, messageId, manual: current?.manual);
      return null;
    }

    await applyLocalAck(
      channelId: channelId,
      messageId: messageId,
      mentionCount: 0,
    );
    _syncPushTray(channelId, messageId);
    return messageId;
  }

  Future<String?> applyLocalAckUpTo(String channelId, String messageId) async {
    final current = await _db.readStateDao.getReadState(channelId);
    final String? currentAck = current?.lastMessageId;
    final int? comparison = currentAck == null
        ? null
        : compareSnowflakeIds(currentAck, messageId);
    if (comparison != null &&
        comparison >= 0 &&
        current?.mentionCount == 0 &&
        current?.manual != true) {
      _syncPushTray(channelId, currentAck, manual: current?.manual);
      return null;
    }
    final String ackId = comparison != null && comparison > 0
        ? currentAck!
        : messageId;
    await applyLocalAck(
      channelId: channelId,
      messageId: ackId,
      mentionCount: 0,
    );
    _syncPushTray(channelId, ackId, manual: current?.manual);
    return ackId;
  }

  Future<void> sendAckHttp(String channelId, String messageId) =>
      _client.channels.acknowledgeMessage(
        channelId: channelId,
        messageId: messageId,
        body: const MessageAckRequest(),
      );

  Future<void> ackLatestBulk(Iterable<String> channelIds) async {
    final List<String> ids = channelIds.toSet().toList();
    if (ids.isEmpty) {
      return;
    }
    final List<DmChannel> dms = await _db.dmChannelDao.getDmChannelsByIds(ids);
    final Map<String, String?> channelPointers = <String, String?>{
      for (final DmChannel dm in dms) dm.id: dm.lastMessageId,
    };
    for (final Channel channel in await _db.channelDao.getChannelsByIds(ids)) {
      if (channel.lastMessageId != null ||
          !channelPointers.containsKey(channel.id)) {
        channelPointers[channel.id] = channel.lastMessageId;
      }
    }
    final Map<String, String> cachedLastIds = await _db.messageDao
        .getLastMessageIds(ids);
    final Map<String, ReadState> readStates = <String, ReadState>{
      for (final ReadState state in await _db.readStateDao.getReadStatesFor(
        ids,
      ))
        state.channelId: state,
    };
    final Set<String> dmIds = <String>{for (final DmChannel dm in dms) dm.id};

    final entries = <ReadStateAckBulkRequestReadStates>[];
    for (final String channelId in ids) {
      final ReadState? current = readStates[channelId];
      final String? messageId = _pickLatestAckable(
        channelId: channelId,
        channelLastMessageId: channelPointers[channelId],
        cachedLastMessageId: cachedLastIds[channelId],
        readState: current,
      );
      if (messageId == null || messageId.isEmpty) {
        continue;
      }
      if (current?.lastMessageId == messageId &&
          current?.mentionCount == 0 &&
          current?.manual != true) {
        _syncPushTray(channelId, messageId, manual: current?.manual);
        continue;
      }
      entries.add(
        ReadStateAckBulkRequestReadStates(
          channelId: channelId,
          messageId: messageId,
        ),
      );
    }

    if (entries.isEmpty) {
      return;
    }

    await _db.transaction(() async {
      await upsertReadStatesIfChanged(_db, <ReadStatesCompanion>[
        for (final entry in entries)
          ReadStatesCompanion(
            channelId: Value(entry.channelId),
            lastMessageId: Value(entry.messageId),
            mentionCount: const Value(0),
            manual: const Value(false),
            stickyUnreadMessageId: const Value(null),
          ),
      ]);
      await _db.dmChannelDao.markDmChannelsRead(<String>[
        for (final entry in entries)
          if (dmIds.contains(entry.channelId)) entry.channelId,
      ]);
    });
    for (final entry in entries) {
      _syncPushTray(entry.channelId, entry.messageId);
    }

    await _client.readStates.ackBulkMessages(
      body: ReadStateAckBulkRequest(readStates: entries),
    );
  }

  Future<void> applyLocalAck({
    required String channelId,
    required String messageId,
    required int mentionCount,
    bool manual = false,
    String? stickyUnreadMessageId,
  }) async {
    await upsertReadStateIfChanged(
      _db,
      ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(messageId),
        mentionCount: Value(mentionCount),
        manual: Value(manual),
        stickyUnreadMessageId: Value(stickyUnreadMessageId),
      ),
    );
    final dm = await _db.dmChannelDao.getDmChannelById(channelId);
    if (dm != null) {
      await _db.dmChannelDao.updateUnreadCount(channelId, mentionCount);
    }
  }

  Future<void> markMessageUnread({
    required String channelId,
    required String messageId,
    required String? currentUserId,
  }) async {
    final ackMessageId = await _previousMessageId(channelId, messageId);
    if (ackMessageId == null || ackMessageId.isEmpty) {
      return;
    }

    final mentionCount = await _computeMentionCountAfterAck(
      channelId: channelId,
      ackMessageId: ackMessageId,
      currentUserId: currentUserId,
    );

    await applyLocalAck(
      channelId: channelId,
      messageId: ackMessageId,
      mentionCount: mentionCount,
      manual: true,
      stickyUnreadMessageId: messageId,
    );
    await _client.channels.acknowledgeMessage(
      channelId: channelId,
      messageId: ackMessageId,
      body: MessageAckRequest(mentionCount: mentionCount, manual: true),
    );
  }

  Future<void> ackPins(String channelId) async {
    final channel = await _db.channelDao.getChannelById(channelId);
    final latestPinTimestamp = channel?.lastPinTimestamp;
    if (latestPinTimestamp == null || latestPinTimestamp.isEmpty) {
      return;
    }

    final current = await _db.readStateDao.getReadState(channelId);
    if (current?.lastPinTimestamp == latestPinTimestamp) {
      return;
    }

    await _client.channels.acknowledgePins(channelId: channelId);
    await _db.readStateDao.updatePinTimestamp(channelId, latestPinTimestamp);
  }

  Future<String?> latestAckableMessageId(String channelId) async {
    final channel = await _db.channelDao.getChannelById(channelId);
    final String? channelLastMessageId =
        channel?.lastMessageId ??
        (await _db.dmChannelDao.getDmChannelById(channelId))?.lastMessageId;
    final String? cachedLastMessageId = (await _db.messageDao.getLastMessage(
      channelId,
    ))?.id;
    final readState = await _db.readStateDao.getReadState(channelId);
    return _pickLatestAckable(
      channelId: channelId,
      channelLastMessageId: channelLastMessageId,
      cachedLastMessageId: cachedLastMessageId,
      readState: readState,
    );
  }

  String? _pickLatestAckable({
    required String channelId,
    required String? channelLastMessageId,
    required String? cachedLastMessageId,
    required ReadState? readState,
  }) {
    String? latest;
    for (final String? candidate in <String?>[
      channelLastMessageId,
      cachedLastMessageId,
      readState?.lastMessageId,
    ]) {
      if (candidate == null || candidate.isEmpty) {
        continue;
      }
      if (latest == null || compareSnowflakeIds(candidate, latest) > 0) {
        latest = candidate;
      }
    }
    if (latest == null && (readState?.mentionCount ?? 0) > 0) {
      return channelId;
    }
    return latest;
  }

  Future<String?> _previousMessageId(String channelId, String messageId) async {
    final previous = await _db.messageDao.getPreviousMessage(
      channelId,
      messageId,
    );
    if (previous != null) {
      return previous.id;
    }
    final reference = await _db.messageDao.getMessage(channelId, messageId);
    if (reference != null) {
      return snowflakeAtPreviousMillisecond(messageId);
    }
    return null;
  }

  Future<void> recomputeMentionsAfterBackfill({
    required String channelId,
    required String? currentUserId,
    bool allowDecrease = false,
  }) async {
    final current = await _db.readStateDao.getReadState(channelId);
    if (current == null) {
      return;
    }
    final ackMessageId = current.lastMessageId;
    if (ackMessageId == null || ackMessageId.isEmpty) {
      return;
    }
    final recomputed = await _computeMentionCountAfterAck(
      channelId: channelId,
      ackMessageId: ackMessageId,
      currentUserId: currentUserId,
    );
    final next = allowDecrease
        ? recomputed
        : (recomputed > current.mentionCount
              ? recomputed
              : current.mentionCount);
    if (next == current.mentionCount) {
      return;
    }
    await upsertReadStateIfChanged(
      _db,
      ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(current.lastMessageId),
        mentionCount: Value(next),
        lastPinTimestamp: Value(current.lastPinTimestamp),
        manual: Value(current.manual),
        stickyUnreadMessageId: Value(current.stickyUnreadMessageId),
      ),
    );
  }

  Future<void> reconcileAfterMessageDelete({
    required String channelId,
    required List<String> deletedMessageIds,
  }) async {
    final channel = await _db.channelDao.getChannelById(channelId);
    final dm = channel == null
        ? await _db.dmChannelDao.getDmChannelById(channelId)
        : null;
    final deletedSet = deletedMessageIds.toSet();

    final bool wasChannelTail =
        channel?.lastMessageId != null &&
        deletedSet.contains(channel!.lastMessageId);
    final bool wasDmTail =
        dm?.lastMessageId != null && deletedSet.contains(dm!.lastMessageId);

    final readState = await _db.readStateDao.getReadState(channelId);
    final int mentionCount = readState?.mentionCount ?? 0;

    if (wasChannelTail || wasDmTail) {
      final String? ackMessageId = readState?.lastMessageId;
      final bool hasRemainingUnreadAfterAck = await _hasRemainingUnreadAfterAck(
        channelId: channelId,
        ackMessageId: ackMessageId,
        deletedSet: deletedSet,
      );
      if (wasDmTail || hasRemainingUnreadAfterAck || mentionCount == 0) {
        final Message? lastCachedAfterTailWalk = await _db.messageDao
            .getLastMessage(channelId);
        if (wasChannelTail) {
          await _db.channelDao.setLastMessageId(
            channelId,
            lastCachedAfterTailWalk?.id,
          );
        }
        if (wasDmTail) {
          await _db.dmChannelDao.setLastMessage(
            channelId: channelId,
            messageId: lastCachedAfterTailWalk?.id,
            message: lastCachedAfterTailWalk?.content,
            authorId: lastCachedAfterTailWalk?.authorId,
            timestamp: lastCachedAfterTailWalk?.timestamp,
          );
        }
        if (readState != null &&
            !readState.manual &&
            mentionCount == 0 &&
            !hasRemainingUnreadAfterAck) {
          final String? effectiveTail = lastCachedAfterTailWalk?.id;
          String? ackTarget;
          if (effectiveTail != null && effectiveTail.isNotEmpty) {
            if (ackMessageId == null ||
                ackMessageId.isEmpty ||
                compareSnowflakeIds(ackMessageId, effectiveTail) < 0) {
              ackTarget = effectiveTail;
            }
          } else {
            for (final deletedId in deletedMessageIds) {
              if (ackMessageId == null ||
                  ackMessageId.isEmpty ||
                  compareSnowflakeIds(ackMessageId, deletedId) < 0) {
                if (ackTarget == null ||
                    compareSnowflakeIds(deletedId, ackTarget) > 0) {
                  ackTarget = deletedId;
                }
              }
            }
          }
          if (ackTarget != null) {
            await applyLocalAck(
              channelId: channelId,
              messageId: ackTarget,
              mentionCount: 0,
            );
          }
        }
      }
    }

    if (dm != null) {
      final ackedReadState = await _db.readStateDao.getReadState(channelId);
      final updatedDm = await _db.dmChannelDao.getDmChannelById(channelId);
      final unreadCount = dmUnreadCountFromReadState(
        latestMessageId: updatedDm?.lastMessageId,
        ackLastMessageId: ackedReadState?.lastMessageId,
        fallbackAckMs: snowflakeTimestampMs(channelId),
        mentionCount: mentionCount,
        cachedUnreadCount: updatedDm?.unreadCount ?? 0,
      );
      await _db.dmChannelDao.updateUnreadCount(channelId, unreadCount);
    }
  }

  Future<bool> cacheCoversAckToTail(String channelId) async {
    final String? ackMessageId = (await _db.readStateDao.getReadState(
      channelId,
    ))?.lastMessageId;
    final int? ack = int.tryParse(ackMessageId ?? '');
    if (ack == null) {
      return false;
    }
    final String? tailId =
        (await _db.channelDao.getChannelById(channelId))?.lastMessageId ??
        (await _db.dmChannelDao.getDmChannelById(channelId))?.lastMessageId;
    final int? tail = int.tryParse(tailId ?? '');
    if (tail == null) {
      return false;
    }
    if (tail <= ack) {
      return true;
    }
    final segment = await _db.messageSegmentDao.segmentContaining(
      channelId,
      ack,
    );
    return segment != null && segment.newest >= tail;
  }

  Future<bool> _hasRemainingUnreadAfterAck({
    required String channelId,
    required String? ackMessageId,
    required Set<String> deletedSet,
  }) async {
    final List<Message> candidates;
    if (ackMessageId == null || ackMessageId.isEmpty) {
      candidates = await _db.messageDao.getMessages(channelId, limit: 1);
    } else {
      candidates = await _db.messageDao.getMessagesAfter(
        channelId,
        ackMessageId,
        limit: 1,
      );
    }
    return candidates.any(
      (Message message) => !deletedSet.contains(message.id),
    );
  }

  Future<int> _computeMentionCountAfterAck({
    required String channelId,
    required String ackMessageId,
    required String? currentUserId,
  }) async {
    final isDm = await _db.dmChannelDao.getDmChannelById(channelId) != null;
    if (isDm && await _isDmMuted(channelId)) {
      return 0;
    }
    final blockedUserIds = await _db.relationshipDao.getBlockedUserIds();
    return await _db.messageDao.countRecentMessagesAfter(
      channelId,
      afterId: ackMessageId,
      mentionedOnly: !isDm,
      excludeAuthorId: isDm ? currentUserId : null,
      excludedAuthorIds: blockedUserIds,
    );
  }

  void _syncPushTray(String channelId, String? upToMessageId, {bool? manual}) {
    if (upToMessageId == null || upToMessageId.isEmpty) {
      return;
    }
    if (manual ?? false) {
      return;
    }
    unawaited(
      PushNotificationClear.cancelForChannel(
        channelId,
        upToMessageId: upToMessageId,
      ),
    );
    _trayRegistry?.markChannelRead(channelId, upToMessageId);
  }

  Future<bool> _isDmMuted(String channelId) async {
    final settingsRow = await _db.userGuildSettingsDao.getByGuildId('@me');
    final settings = settingsRow == null
        ? null
        : decodeUserGuildSettings(settingsRow.data);
    return isChannelOverrideMuted(
      settings?.channelOverrides?[channelId],
      now: DateTime.now(),
    );
  }
}
