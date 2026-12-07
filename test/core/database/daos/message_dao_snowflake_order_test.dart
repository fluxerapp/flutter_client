import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

import '../../../helpers/open_test_database.dart';

MessagesCompanion _row(String id, {String channelId = 'c1'}) =>
    MessagesCompanion.insert(
      id: id,
      channelId: channelId,
      authorId: 'author',
      content: 'body $id',
      timestamp: DateTime.utc(2026, 1, 1, 12),
    );

void main() {
  late FluxerDatabase db;

  setUp(() async {
    db = openTestDatabase();
    await db.messageDao.upsertMessages(<MessagesCompanion>[
      for (final String id in <String>['100', '200', '300', '400', '500'])
        _row(id),
    ]);
  });

  test('rows from the same second come back in snowflake order', () async {
    final List<Message> rows = await db.messageDao.getMessages('c1');
    expect(rows.map((Message m) => m.id), <String>[
      '100',
      '200',
      '300',
      '400',
      '500',
    ]);
    expect((await db.messageDao.getLastMessage('c1'))?.id, '500');
    expect((await db.messageDao.getPreviousMessage('c1', '400'))?.id, '300');
  });

  test('older cursor works when its anchor row is missing', () async {
    final List<Message> rows = await db.messageDao.getMessages(
      'c1',
      beforeId: '350',
    );
    expect(rows.map((Message m) => m.id), <String>['100', '200', '300']);
  });

  test('newer cursor works when its anchor row is missing', () async {
    final List<Message> rows = await db.messageDao.getMessagesAfter(
      'c1',
      '250',
    );
    expect(rows.map((Message m) => m.id), <String>['300', '400', '500']);
  });

  test('snowflake range compares ids numerically', () async {
    await db.messageDao.upsertMessage(_row('99'));
    final List<Message> rows = await db.messageDao.getMessagesInSnowflakeRange(
      'c1',
      '99',
      '200',
    );
    expect(rows.map((Message m) => m.id), <String>['99', '100', '200']);
  });

  test('per-channel trim keeps the newest rows and preserved ids', () async {
    await db.messageDao.upsertMessage(_row('100', channelId: 'c2'));
    final int deleted = await db.messageDao.keepNewestMessagesForChannel(
      'c1',
      2,
      preserveMessageIds: <String>{'100'},
    );
    expect(deleted, 2);
    final List<Message> rows = await db.messageDao.getMessages('c1');
    expect(rows.map((Message m) => m.id), <String>['100', '400', '500']);
    expect(await db.messageDao.getMessage('c2', '100'), isNotNull);
  });

  test('per-channel trim is a no-op under the limit', () async {
    expect(await db.messageDao.keepNewestMessagesForChannel('c1', 10), 0);
  });
}
