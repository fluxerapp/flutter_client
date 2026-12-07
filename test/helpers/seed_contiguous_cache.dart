import 'package:fluxer_app/core/database/fluxer_database.dart';

Future<void> seedContiguousCache(
  FluxerDatabase db,
  List<MessagesCompanion> rows,
) async {
  await db.messageDao.upsertMessages(rows);
  final Map<String, ({int oldest, int newest})> ranges =
      <String, ({int oldest, int newest})>{};
  for (final MessagesCompanion row in rows) {
    final int? id = int.tryParse(row.id.value);
    if (id == null) {
      continue;
    }
    final String channelId = row.channelId.value;
    final ({int oldest, int newest})? range = ranges[channelId];
    ranges[channelId] = range == null
        ? (oldest: id, newest: id)
        : (
            oldest: id < range.oldest ? id : range.oldest,
            newest: id > range.newest ? id : range.newest,
          );
  }
  for (final MapEntry<String, ({int oldest, int newest})> entry
      in ranges.entries) {
    await db.messageSegmentDao.addRange(
      entry.key,
      entry.value.oldest,
      entry.value.newest,
    );
  }
}
