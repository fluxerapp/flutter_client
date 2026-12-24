import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

import '../../../helpers/open_test_database.dart';

void main() {
  late FluxerDatabase db;

  setUp(() async {
    db = openTestDatabase();
    await db.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
      DmChannelsCompanion.insert(
        id: 'dm',
        recipientId: 'a',
        recipientIds: const Value('["a"]'),
      ),
    ]);
  });

  test('concurrent increments all count', () async {
    await Future.wait(<Future<void>>[
      for (int i = 0; i < 5; i++) db.dmChannelDao.incrementUnreadCount('dm'),
    ]);

    expect((await db.dmChannelDao.getDmChannelById('dm'))?.unreadCount, 5);
  });

  test('concurrent recipient changes are all kept', () async {
    await Future.wait(<Future<void>>[
      db.dmChannelDao.addRecipientId('dm', 'b'),
      db.dmChannelDao.addRecipientId('dm', 'c'),
      db.dmChannelDao.removeRecipientId('dm', 'a'),
    ]);

    final DmChannel? row = await db.dmChannelDao.getDmChannelById('dm');
    expect(row?.recipientIds, '["b","c"]');
    expect(row?.recipientCount, 3);
  });
}
