import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/tables/message_segments.dart';

part 'message_segment_dao.g.dart';

typedef MessageSegmentRange = ({int oldest, int newest});

@DriftAccessor(tables: [MessageSegments])
class MessageSegmentDao extends DatabaseAccessor<FluxerDatabase>
    with _$MessageSegmentDaoMixin {
  MessageSegmentDao(super.attachedDatabase);

  Future<MessageSegmentRange?> segmentContaining(
    String channelId,
    int id,
  ) async {
    final MessageSegment? row =
        await (select(messageSegments)
              ..where(
                (s) =>
                    s.channelId.equals(channelId) &
                    s.oldest.isSmallerOrEqualValue(id) &
                    s.newest.isBiggerOrEqualValue(id),
              )
              ..limit(1))
            .getSingleOrNull();
    return row == null ? null : (oldest: row.oldest, newest: row.newest);
  }

  Future<MessageSegmentRange?> newestSegment(String channelId) async {
    final MessageSegment? row =
        await (select(messageSegments)
              ..where((s) => s.channelId.equals(channelId))
              ..orderBy([(s) => OrderingTerm.desc(s.newest)])
              ..limit(1))
            .getSingleOrNull();
    return row == null ? null : (oldest: row.oldest, newest: row.newest);
  }

  Future<List<MessageSegmentRange>> segmentsFor(String channelId) async {
    final List<MessageSegment> rows =
        await (select(messageSegments)
              ..where((s) => s.channelId.equals(channelId))
              ..orderBy([(s) => OrderingTerm.asc(s.oldest)]))
            .get();
    return <MessageSegmentRange>[
      for (final MessageSegment row in rows)
        (oldest: row.oldest, newest: row.newest),
    ];
  }

  Future<void> addRange(String channelId, int oldest, int newest) {
    if (newest < oldest) {
      return Future<void>.value();
    }
    return transaction(() async {
      final List<MessageSegment> overlapping =
          await (select(messageSegments)..where(
                (s) =>
                    s.channelId.equals(channelId) &
                    s.oldest.isSmallerOrEqualValue(newest) &
                    s.newest.isBiggerOrEqualValue(oldest),
              ))
              .get();
      int mergedOldest = oldest;
      int mergedNewest = newest;
      for (final MessageSegment row in overlapping) {
        if (row.oldest < mergedOldest) {
          mergedOldest = row.oldest;
        }
        if (row.newest > mergedNewest) {
          mergedNewest = row.newest;
        }
      }
      if (overlapping.isNotEmpty) {
        await (delete(messageSegments)..where(
              (s) =>
                  s.channelId.equals(channelId) &
                  s.oldest.isIn(
                    overlapping.map((MessageSegment row) => row.oldest),
                  ),
            ))
            .go();
      }
      await into(messageSegments).insert(
        MessageSegmentsCompanion.insert(
          channelId: channelId,
          oldest: mergedOldest,
          newest: mergedNewest,
        ),
      );
    });
  }

  Future<void> clipBelow(String channelId, int cutoff) async {
    await (delete(messageSegments)..where(
          (s) =>
              s.channelId.equals(channelId) &
              s.newest.isSmallerThanValue(cutoff),
        ))
        .go();
    await (update(messageSegments)..where(
          (s) =>
              s.channelId.equals(channelId) &
              s.oldest.isSmallerThanValue(cutoff),
        ))
        .write(MessageSegmentsCompanion(oldest: Value<int>(cutoff)));
  }

  Future<void> clipToStoredRows({String? channelId}) async {
    final String scope = channelId == null ? '' : 'AND channel_id = ?1';
    final List<Variable<Object>> variables = <Variable<Object>>[
      if (channelId != null) Variable<String>(channelId),
    ];
    const String minStored =
        '(SELECT MIN(CAST(m.id AS INTEGER)) FROM messages m '
        'WHERE m.channel_id = message_segments.channel_id)';
    await customUpdate(
      'DELETE FROM message_segments '
      'WHERE ($minStored IS NULL OR newest < $minStored) $scope',
      variables: variables,
      updates: <TableInfo<Table, dynamic>>{messageSegments},
      updateKind: UpdateKind.delete,
    );
    await customUpdate(
      'UPDATE message_segments SET oldest = $minStored '
      'WHERE oldest < $minStored $scope',
      variables: variables,
      updates: <TableInfo<Table, dynamic>>{messageSegments},
      updateKind: UpdateKind.update,
    );
  }

  Future<void> deleteForChannels(Iterable<String> channelIds) {
    final List<String> ids = channelIds.toList();
    if (ids.isEmpty) {
      return Future<void>.value();
    }
    return (delete(messageSegments)..where((s) => s.channelId.isIn(ids))).go();
  }

  Future<void> clearAll() => delete(messageSegments).go();
}
