import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

import '../../../helpers/open_test_database.dart';

MessagesCompanion _row(
  String id, {
  required String content,
  DateTime? editedAt,
}) => MessagesCompanion.insert(
  id: id,
  channelId: 'c1',
  authorId: 'author',
  content: content,
  timestamp: DateTime.utc(2026),
  editedTimestamp: Value(editedAt),
);

void main() {
  late FluxerDatabase db;

  setUp(() {
    db = openTestDatabase();
  });

  test('an older page snapshot does not revert a newer edit', () async {
    await db.messageDao.upsertMessage(
      _row('100', content: 'edited', editedAt: DateTime.utc(2026, 1, 2)),
    );
    await db.messageDao.upsertMessage(_row('100', content: 'original'));
    expect((await db.messageDao.getMessage('c1', '100'))?.content, 'edited');

    await db.messageDao.upsertMessage(
      _row('100', content: 'edited again', editedAt: DateTime.utc(2026, 1, 3)),
    );
    expect(
      (await db.messageDao.getMessage('c1', '100'))?.content,
      'edited again',
    );
  });

  test('a page fetched before a delete does not resurrect the row', () async {
    await db.messageDao.upsertMessage(_row('100', content: 'gone soon'));
    await db.messageDao.deleteMessages('c1', <String>['100']);
    await db.messageDao.upsertMessages(<MessagesCompanion>[
      _row('100', content: 'gone soon'),
      _row('200', content: 'kept'),
    ]);
    expect(await db.messageDao.getMessage('c1', '100'), isNull);
    expect(await db.messageDao.getMessage('c1', '200'), isNotNull);
  });
}
