import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';

import '../../../helpers/open_test_database.dart';

void main() {
  late FluxerDatabase db;
  late ChannelLastMessageIndex index;
  late MessageWriteBatcher batcher;
  final List<Map<String, String>> flushBatches = <Map<String, String>>[];

  setUp(() {
    flushBatches.clear();
    db = openTestDatabase();
    index = ChannelLastMessageIndex();
    batcher = MessageWriteBatcher(
      database: db,
      channelLastMessageIndex: index,
      window: const Duration(hours: 1),
      onFlush: flushBatches.add,
    );
  });

  tearDown(() async {
    await batcher.dispose();
    await index.dispose();
  });

  test('batch flush updates channel last message index', () async {
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
      ),
    );
    batcher
      ..enqueueMessage(
        companion: MessagesCompanion.insert(
          id: 'msg-1',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'hello',
          timestamp: DateTime.utc(2020),
        ),
        channelId: 'channel-1',
        messageId: 'msg-1',
      )
      ..enqueueMessage(
        companion: MessagesCompanion.insert(
          id: 'msg-2',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'world',
          timestamp: DateTime.utc(2020, 1, 1, 0, 1),
        ),
        channelId: 'channel-1',
        messageId: 'msg-2',
      );
    await batcher.flush();
    expect(index.lastMessageIdFor('channel-1'), 'msg-2');
    expect(flushBatches.length, 1);
    expect(flushBatches.first['channel-1'], 'msg-2');
  });

  test('scheduled flushes respect minimum interval between bursts', () {
    fakeAsync((FakeAsync async) {
      final List<int> flushCounts = <int>[];
      final MessageWriteBatcher fastBatcher = MessageWriteBatcher(
        database: db,
        window: const Duration(milliseconds: 10),
        minIntervalBetweenFlushes: const Duration(milliseconds: 50),
        onFlush: (Map<String, String> _) => flushCounts.add(1),
      );
      addTearDown(fastBatcher.dispose);

      fastBatcher.enqueueMessage(
        companion: MessagesCompanion.insert(
          id: 'msg-1',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'a',
          timestamp: DateTime.utc(2020),
        ),
        channelId: 'channel-1',
        messageId: 'msg-1',
      );
      async.elapse(const Duration(milliseconds: 10));
      expect(flushCounts, <int>[1]);

      fastBatcher.enqueueMessage(
        companion: MessagesCompanion.insert(
          id: 'msg-2',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'b',
          timestamp: DateTime.utc(2020, 1, 1, 0, 1),
        ),
        channelId: 'channel-1',
        messageId: 'msg-2',
      );
      async.elapse(const Duration(milliseconds: 10));
      expect(flushCounts, <int>[1]);

      async.elapse(const Duration(milliseconds: 40));
      expect(flushCounts, <int>[1, 1]);

      fastBatcher.enqueueMessage(
        companion: MessagesCompanion.insert(
          id: 'msg-3',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'c',
          timestamp: DateTime.utc(2020, 1, 1, 0, 2),
        ),
        channelId: 'channel-1',
        messageId: 'msg-3',
      );
      async.elapse(const Duration(milliseconds: 10));
      expect(flushCounts, <int>[1, 1]);

      async.elapse(const Duration(milliseconds: 40));
      expect(flushCounts, <int>[1, 1, 1]);
    });
  });

  test(
    'flush advances the channel row without re-emitting channel watchers (#713)',
    () async {
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
          lastMessageId: const Value('100'),
        ),
      );
      final List<List<Channel>> emissions = <List<Channel>>[];
      final sub = db.channelDao.watchAllChannels().listen(emissions.add);
      addTearDown(sub.cancel);
      await pumpEventQueue();
      expect(emissions, hasLength(1));

      batcher.enqueueMessage(
        companion: MessagesCompanion.insert(
          id: '200',
          channelId: 'channel-1',
          authorId: 'user-1',
          content: 'hello',
          timestamp: DateTime.utc(2020),
        ),
        channelId: 'channel-1',
        messageId: '200',
      );
      await batcher.flush();
      await pumpEventQueue();

      expect(emissions, hasLength(1));
      expect(
        (await db.channelDao.getChannelById('channel-1'))?.lastMessageId,
        '200',
      );
      expect(index.lastMessageIdFor('channel-1'), '200');
    },
  );

  MessagesCompanion companionFor(String id) => MessagesCompanion.insert(
    id: id,
    channelId: 'channel-1',
    authorId: 'user-1',
    content: 'body $id',
    timestamp: DateTime.utc(2020),
  );

  test('a timer firing during a flush still writes later messages', () async {
    final MessageWriteBatcher fastBatcher = MessageWriteBatcher(
      database: db,
      window: const Duration(milliseconds: 5),
      minIntervalBetweenFlushes: const Duration(milliseconds: 5),
    );
    addTearDown(fastBatcher.dispose);
    final Completer<void> gate = Completer<void>();
    final Future<void> hold = db.transaction(() => gate.future);
    fastBatcher.enqueueMessage(
      companion: companionFor('100'),
      channelId: 'channel-1',
      messageId: '100',
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    fastBatcher.enqueueMessage(
      companion: companionFor('200'),
      channelId: 'channel-1',
      messageId: '200',
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    gate.complete();
    await hold;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(await db.messageDao.getMessage('channel-1', '100'), isNotNull);
    expect(await db.messageDao.getMessage('channel-1', '200'), isNotNull);
  });

  test('dropPending removes a queued create and its pointer', () async {
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastMessageId: const Value('100'),
      ),
    );
    batcher
      ..enqueueMessage(
        companion: companionFor('200'),
        channelId: 'channel-1',
        messageId: '200',
      )
      ..enqueueMessage(
        companion: companionFor('300'),
        channelId: 'channel-1',
        messageId: '300',
      )
      ..dropPending('channel-1', <String>['300']);
    await batcher.flush();
    expect(await db.messageDao.getMessage('channel-1', '300'), isNull);
    expect(await db.messageDao.getMessage('channel-1', '200'), isNotNull);
    expect(
      (await db.channelDao.getChannelById('channel-1'))?.lastMessageId,
      '200',
    );
  });

  test('a failed flush keeps the batch for the next flush', () async {
    await db.customStatement(
      'CREATE TRIGGER block_messages BEFORE INSERT ON messages '
      "BEGIN SELECT RAISE(ABORT, 'blocked'); END",
    );
    batcher.enqueueMessage(
      companion: companionFor('100'),
      channelId: 'channel-1',
      messageId: '100',
    );
    await batcher.flush();
    expect(batcher.hasPending, isTrue);
    await db.customStatement('DROP TRIGGER block_messages');
    await batcher.flush();
    expect(batcher.hasPending, isFalse);
    expect(await db.messageDao.getMessage('channel-1', '100'), isNotNull);
  });

  test('one bad row does not take the rest of the batch down', () async {
    await db.customStatement(
      'CREATE TRIGGER block_poison BEFORE INSERT ON messages '
      "WHEN NEW.id = '666' BEGIN SELECT RAISE(ABORT, 'poison'); END",
    );
    batcher
      ..enqueueMessage(
        companion: companionFor('100'),
        channelId: 'channel-1',
        messageId: '100',
      )
      ..enqueueMessage(
        companion: companionFor('666'),
        channelId: 'channel-1',
        messageId: '666',
      )
      ..enqueueMessage(
        companion: companionFor('200'),
        channelId: 'channel-1',
        messageId: '200',
      );
    await batcher.flush();
    expect(await db.messageDao.getMessage('channel-1', '100'), isNotNull);
    expect(await db.messageDao.getMessage('channel-1', '200'), isNotNull);
    expect(await db.messageDao.getMessage('channel-1', '666'), isNull);
  });

  test('an update to a queued message is folded into it', () async {
    batcher.enqueueMessage(
      companion: companionFor('100'),
      channelId: 'channel-1',
      messageId: '100',
    );
    final bool merged = batcher.mergePendingUpdate(
      companionFor('100').copyWith(content: const Value('edited')),
    );
    expect(merged, isTrue);
    expect(await db.messageDao.getMessage('channel-1', '100'), isNull);
    await batcher.flush();
    expect(
      (await db.messageDao.getMessage('channel-1', '100'))?.content,
      'edited',
    );
    expect(
      batcher.mergePendingUpdate(
        companionFor('100').copyWith(content: const Value('late')),
      ),
      isFalse,
    );
  });
}
