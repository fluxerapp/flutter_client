import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/bulk_upsert.dart';
import 'package:fluxer_app/core/database/drift_stream_utils.dart';

import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/keyed_row_watcher.dart';
import 'package:fluxer_app/core/database/tables/read_states.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';

part 'read_state_dao.g.dart';

@DriftAccessor(tables: [ReadStates])
class ReadStateDao extends DatabaseAccessor<FluxerDatabase>
    with _$ReadStateDaoMixin {
  ReadStateDao(super.attachedDatabase);

  Future<ReadState?> getReadState(String channelId) => (select(
    readStates,
  )..where((r) => r.channelId.equals(channelId))).getSingleOrNull();

  Future<List<ReadState>> getReadStates() => select(readStates).get();

  Future<List<ReadState>> getReadStatesFor(List<String> channelIds) =>
      (select(readStates)..where((r) => r.channelId.isIn(channelIds))).get();

  Stream<List<ReadState>> watchReadStates() =>
      select(readStates).watch().suppressDriftCancellation;

  late final KeyedRowWatcher<String, ReadState> _rowWatcher =
      KeyedRowWatcher<String, ReadState>(
        updates: () => tableUpdates(TableUpdateQuery.onTable(readStates)),
        load: (List<String> channelIds) async => <String, ReadState>{
          for (final ReadState row in await getReadStatesFor(channelIds))
            row.channelId: row,
        },
      );

  Stream<ReadState?> watchReadState(String channelId) =>
      _rowWatcher.watch(channelId);

  Future<void> upsertReadState(ReadStatesCompanion state) =>
      into(readStates).insertOnConflictUpdate(state);

  Future<void> upsertReadStates(List<ReadStatesCompanion> states) async {
    if (states.isEmpty) {
      return;
    }
    await batch(
      (Batch b) => batchUpsert(b, attachedDatabase, readStates, states),
    );
  }

  Future<void> updatePinTimestamp(String channelId, String? timestamp) =>
      upsertReadState(
        ReadStatesCompanion(
          channelId: Value(channelId),
          lastPinTimestamp: Value(timestamp),
        ),
      );

  Future<void> setManual(String channelId, {required bool manual}) =>
      setManualUnread(
        channelId: channelId,
        stickyMessageId: null,
        manual: manual,
      );

  Future<void> setManualUnread({
    required String channelId,
    required String? stickyMessageId,
    required bool manual,
  }) => (update(readStates)..where((r) => r.channelId.equals(channelId))).write(
    ReadStatesCompanion(
      manual: Value(manual),
      stickyUnreadMessageId: Value(stickyMessageId),
    ),
  );

  Future<void> clearStickyUnread(String channelId) =>
      (update(readStates)..where((r) => r.channelId.equals(channelId))).write(
        const ReadStatesCompanion(
          manual: Value(false),
          stickyUnreadMessageId: Value(null),
        ),
      );

  Future<void> deleteReadState(String channelId) =>
      (delete(readStates)..where((r) => r.channelId.equals(channelId))).go();

  Future<void> deleteReadStatesForChannels(List<String> channelIds) {
    if (channelIds.isEmpty) {
      return Future.value();
    }
    return (delete(
      readStates,
    )..where((r) => r.channelId.isIn(channelIds))).go();
  }

  Future<void> markThreadReadStates(List<String> channelIds) {
    if (channelIds.isEmpty) {
      return Future.value();
    }
    return customUpdate(
      'UPDATE read_states SET flags = COALESCE(flags, 0) | ? '
      'WHERE channel_id IN (${List<String>.filled(channelIds.length, '?').join(', ')})',
      variables: <Variable<Object>>[
        const Variable<int>(readStateFlagIsThread),
        for (final String channelId in channelIds) Variable<String>(channelId),
      ],
      updates: <TableInfo<Table, dynamic>>{readStates},
    );
  }

  Stream<List<ReadState>> watchReadStatesForChannels(List<String> channelIds) =>
      (select(readStates)..where((r) => r.channelId.isIn(channelIds)))
          .watch()
          .suppressDriftCancellation;

  Future<void> clearAll() => delete(readStates).go();
}
