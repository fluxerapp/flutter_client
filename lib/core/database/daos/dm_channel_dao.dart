import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/bulk_upsert.dart';
import 'package:fluxer_app/core/database/drift_stream_utils.dart';

import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/tables/dm_channels.dart';

part 'dm_channel_dao.g.dart';

@DriftAccessor(tables: [DmChannels])
class DmChannelDao extends DatabaseAccessor<FluxerDatabase>
    with _$DmChannelDaoMixin {
  DmChannelDao(super.attachedDatabase);

  Stream<List<DmChannel>> watchDmChannels() =>
      (select(dmChannels)
            ..orderBy([(d) => OrderingTerm.desc(d.lastMessageTime)]))
          .watch()
          .suppressDriftCancellation;

  Stream<String?> watchNicksJson(String channelId) =>
      (select(dmChannels)..where((d) => d.id.equals(channelId)))
          .map((DmChannel row) => row.nicksJson)
          .watchSingleOrNull()
          .suppressDriftCancellation;

  Stream<DmChannel?> watchDmChannel(String channelId) =>
      (select(dmChannels)..where((d) => d.id.equals(channelId)))
          .watchSingleOrNull()
          .suppressDriftCancellation;

  Future<List<DmChannel>> getDmChannels() => (select(
    dmChannels,
  )..orderBy([(d) => OrderingTerm.desc(d.lastMessageTime)])).get();

  Future<void> upsertDmChannels(List<DmChannelsCompanion> channelList) => batch(
    (Batch b) => batchUpsert(b, attachedDatabase, dmChannels, channelList),
  );

  Future<void> updateLastMessage(
    String channelId,
    String messageId,
    String message,
    String authorId,
    DateTime timestamp,
  ) =>
      (update(dmChannels)..where(
            (d) =>
                d.id.equals(channelId) &
                ((d.lastMessageId.isNull() &
                        d.lastMessageTime.isSmallerOrEqualValue(timestamp)) |
                    (d.lastMessageId.isNotNull() &
                        d.lastMessageId.cast<int>().isSmallerOrEqual(
                          Variable<String>(messageId).cast<int>(),
                        ))),
          ))
          .write(
            DmChannelsCompanion(
              lastMessage: Value(message),
              lastMessageId: Value(messageId),
              lastMessageAuthorId: Value(authorId),
              lastMessageTime: Value(timestamp),
            ),
          );

  Future<void> setLastMessage({
    required String channelId,
    required String? messageId,
    required String? message,
    required String? authorId,
    required DateTime? timestamp,
  }) => (update(dmChannels)..where((d) => d.id.equals(channelId))).write(
    DmChannelsCompanion(
      lastMessage: Value(message ?? ''),
      lastMessageId: Value(messageId),
      lastMessageAuthorId: Value(authorId),
      lastMessageTime: timestamp == null
          ? const Value.absent()
          : Value(timestamp),
    ),
  );

  Future<void> markAsRead(String channelId) => updateUnreadCount(channelId, 0);

  Future<void> updateUnreadCount(String channelId, int count) =>
      (update(dmChannels)..where((d) => d.id.equals(channelId))).write(
        DmChannelsCompanion(unreadCount: Value(count)),
      );

  Future<void> incrementUnreadCount(String channelId) =>
      (update(dmChannels)..where((d) => d.id.equals(channelId))).write(
        DmChannelsCompanion.custom(
          unreadCount: dmChannels.unreadCount + const Constant<int>(1),
        ),
      );

  Future<void> deleteDmChannel(String channelId) =>
      (delete(dmChannels)..where((d) => d.id.equals(channelId))).go();

  Future<List<String>> deleteDmChannelsNotIn(Set<String> keepIds) async {
    final List<String> staleIds = <String>[
      for (final DmChannel row in await select(dmChannels).get())
        if (!keepIds.contains(row.id)) row.id,
    ];
    if (staleIds.isNotEmpty) {
      await (delete(dmChannels)..where((d) => d.id.isIn(staleIds))).go();
    }
    return staleIds;
  }

  Future<void> clearAll() => delete(dmChannels).go();

  Future<DmChannel?> getDmChannelById(String id) =>
      (select(dmChannels)..where((d) => d.id.equals(id))).getSingleOrNull();

  Future<List<DmChannel>> getDmChannelsByIds(List<String> ids) =>
      (select(dmChannels)..where((d) => d.id.isIn(ids))).get();

  Future<void> markDmChannelsRead(List<String> ids) {
    if (ids.isEmpty) {
      return Future<void>.value();
    }
    return (update(dmChannels)..where((d) => d.id.isIn(ids))).write(
      const DmChannelsCompanion(unreadCount: Value(0)),
    );
  }

  Future<void> addRecipientId(String channelId, String userId) =>
      transaction(() async {
        final DmChannel? row = await getDmChannelById(channelId);
        if (row == null) {
          return;
        }
        final List<String> recipientIds = _parseRecipientIds(row.recipientIds);
        if (recipientIds.contains(userId)) {
          return;
        }
        final List<String> updated = <String>[...recipientIds, userId];
        await (update(dmChannels)..where((d) => d.id.equals(channelId))).write(
          DmChannelsCompanion(
            recipientIds: Value(jsonEncode(updated)),
            recipientCount: Value(updated.length + 1),
            recipientId: recipientIds.isEmpty
                ? Value(userId)
                : const Value.absent(),
          ),
        );
      });

  Future<void> removeRecipientId(String channelId, String userId) =>
      transaction(() async {
        final DmChannel? row = await getDmChannelById(channelId);
        if (row == null) {
          return;
        }
        final List<String> updated = _parseRecipientIds(
          row.recipientIds,
        ).where((String id) => id != userId).toList();
        await (update(dmChannels)..where((d) => d.id.equals(channelId))).write(
          DmChannelsCompanion(
            recipientIds: Value(jsonEncode(updated)),
            recipientCount: Value(updated.length + 1),
            recipientId: updated.isEmpty
                ? const Value.absent()
                : Value(updated.first),
          ),
        );
      });

  List<String> _parseRecipientIds(String json) {
    try {
      final List<dynamic> raw = jsonDecode(json) as List<dynamic>;
      return raw
          .map((dynamic e) => e.toString())
          .where((String s) => s.isNotEmpty)
          .toList();
    } on Object {
      return <String>[];
    }
  }
}
