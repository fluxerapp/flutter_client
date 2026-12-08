import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/daos/message_segment_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';

import '../../../helpers/open_test_database.dart';

MessagesCompanion _row(String id) => MessagesCompanion.insert(
  id: id,
  channelId: 'c1',
  authorId: 'author',
  content: 'body $id',
  timestamp: DateTime.utc(2026),
);

void main() {
  late FluxerDatabase db;
  late MessageSegmentDao dao;

  setUp(() {
    db = openTestDatabase();
    dao = db.messageSegmentDao;
  });

  test('overlapping ranges merge and separate ranges stay apart', () async {
    await dao.addRange('c1', 100, 200);
    await dao.addRange('c1', 300, 400);
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 100, newest: 200),
      (oldest: 300, newest: 400),
    ]);
    await dao.addRange('c1', 150, 300);
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 100, newest: 400),
    ]);
    expect(await dao.segmentContaining('c1', 250), (oldest: 100, newest: 400));
    expect(await dao.segmentContaining('c1', 50), isNull);
  });

  test('a live message on a stale pointer still extends the tail', () async {
    await dao.addRange('c1', 100, 200);
    await extendMessageSegmentsWithLiveMessages(
      db,
      channelId: 'c1',
      messages: <({String id, String? previousLastMessageId})>[
        (id: '250', previousLastMessageId: '150'),
      ],
    );
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 100, newest: 250),
    ]);
  });

  test('a batch of live messages on a stale pointer chains forward', () async {
    await dao.addRange('c1', 100, 200);
    await extendMessageSegmentsWithLiveMessages(
      db,
      channelId: 'c1',
      messages: <({String id, String? previousLastMessageId})>[
        (id: '300', previousLastMessageId: '200'),
        (id: '400', previousLastMessageId: '200'),
        (id: '500', previousLastMessageId: '400'),
      ],
    );
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 100, newest: 500),
    ]);
  });

  test('a live message after an unseen gap does not extend', () async {
    await dao.addRange('c1', 100, 200);
    await extendMessageSegmentsWithLiveMessages(
      db,
      channelId: 'c1',
      messages: <({String id, String? previousLastMessageId})>[
        (id: '400', previousLastMessageId: '300'),
      ],
    );
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 100, newest: 200),
    ]);
  });

  test('trimming stored rows clips and drops segments', () async {
    await db.messageDao.upsertMessages(<MessagesCompanion>[
      for (final String id in <String>['100', '150', '200', '300', '400'])
        _row(id),
    ]);
    await dao.addRange('c1', 100, 200);
    await dao.addRange('c1', 300, 400);
    await db.messageDao.keepNewestMessagesForChannel('c1', 2);
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 300, newest: 400),
    ]);
    await db.messageDao.keepNewestMessagesForChannel('c1', 1);
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 400, newest: 400),
    ]);
    await db.messageDao.deleteMessagesForChannel('c1');
    expect(await dao.segmentsFor('c1'), isEmpty);
  });

  test('a trim that preserves an old row still clips the segment', () async {
    await db.messageDao.upsertMessages(<MessagesCompanion>[
      for (final String id in <String>['100', '200', '300', '400']) _row(id),
    ]);
    await dao.addRange('c1', 100, 400);
    await db.messageDao.keepNewestMessagesForChannel(
      'c1',
      2,
      preserveMessageIds: <String>{'100'},
    );
    expect(await db.messageDao.getMessage('c1', '100'), isNotNull);
    expect(await dao.segmentsFor('c1'), <MessageSegmentRange>[
      (oldest: 300, newest: 400),
    ]);
  });
}
