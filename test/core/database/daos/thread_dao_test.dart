import 'dart:async';

import 'package:drift/drift.dart' show TableUpdateQuery, Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

import '../../../helpers/open_test_database.dart';

ChannelsCompanion _thread(
  String id, {
  String guildId = 'g1',
  String parentId = 'p1',
  bool archived = false,
  String archiveTimestamp = '2026-09-27T00:00:00.000Z',
}) => ChannelsCompanion.insert(
  id: id,
  guildId: guildId,
  name: 'thread $id',
  type: const Value(11),
  parentId: Value(parentId),
  threadArchived: Value(archived),
  threadArchiveTimestamp: Value(archiveTimestamp),
  messageCount: const Value(1),
);

ThreadMembersCompanion _member(String threadId, {String guildId = 'g1'}) =>
    ThreadMembersCompanion.insert(threadId: threadId, guildId: guildId);

void main() {
  test('channel lists exclude threads unless asked', () async {
    final FluxerDatabase db = openTestDatabase();
    await db.channelDao.upsertChannels(<ChannelsCompanion>[
      ChannelsCompanion.insert(id: 'p1', guildId: 'g1', name: 'general'),
      ChannelsCompanion.insert(
        id: 'f1',
        guildId: 'g1',
        name: 'forum',
        type: const Value(15),
      ),
      _thread('t1'),
    ]);

    expect(
      (await db.channelDao.getChannels('g1')).map((Channel c) => c.id),
      unorderedEquals(<String>['p1', 'f1']),
    );
    expect(
      (await db.channelDao.getAllChannels()).map((Channel c) => c.id),
      unorderedEquals(<String>['p1', 'f1']),
    );
    expect(
      (await db.channelDao.getChannels(
        'g1',
        includeThreads: true,
      )).map((Channel c) => c.id),
      unorderedEquals(<String>['p1', 'f1', 't1']),
    );
    expect(await db.channelDao.getChannelById('t1'), isNotNull);
  });

  test('reconcileJoined replaces the guild memberships only', () async {
    final FluxerDatabase db = openTestDatabase();
    await db.threadDao.upsertMember(_member('old'));
    await db.threadDao.upsertMember(_member('other', guildId: 'g2'));

    await db.threadDao.reconcileJoined(
      'g1',
      <ThreadMembersCompanion>[_member('t1')],
      listedIds: <String>{'t1'},
    );

    expect(
      await db.threadDao.getJoinedThreadIds(),
      unorderedEquals(<String>['t1', 'other']),
    );
  });

  test(
    'reconcileJoined drops active threads that were joined and are unlisted',
    () async {
      final FluxerDatabase db = openTestDatabase();
      await db.channelDao.upsertChannels(<ChannelsCompanion>[
        _thread('gone'),
        _thread('archived', archived: true),
        _thread('browsed'),
        _thread('kept'),
      ]);
      await db.threadDao.upsertMember(_member('gone'));
      await db.threadDao.upsertMember(_member('archived'));
      await db.threadDao.upsertMember(_member('kept'));

      final List<String> dropped = await db.threadDao.reconcileJoined(
        'g1',
        <ThreadMembersCompanion>[_member('kept')],
        listedIds: <String>{'kept'},
      );

      expect(dropped, <String>['gone']);
      expect(await db.channelDao.getChannelById('gone'), isNull);
      expect(await db.channelDao.getChannelById('archived'), isNotNull);
      expect(await db.channelDao.getChannelById('browsed'), isNotNull);
      expect(await db.threadDao.getJoinedThreadIds(), <String>{'kept'});
    },
  );

  test('message counters never go below zero', () async {
    final FluxerDatabase db = openTestDatabase();
    await db.channelDao.upsertChannels(<ChannelsCompanion>[_thread('t1')]);

    await db.threadDao.bumpMessageCounters('t1', delta: 1);
    Channel? row = await db.channelDao.getChannelById('t1');
    expect(row?.messageCount, 2);
    expect(row?.totalMessageSent, 1);

    await db.threadDao.bumpMessageCounters('t1', delta: -1);
    await db.threadDao.bumpMessageCounters('t1', delta: -1);
    await db.threadDao.bumpMessageCounters('t1', delta: -1);
    row = await db.channelDao.getChannelById('t1');
    expect(row?.messageCount, 0);
    expect(row?.totalMessageSent, 1);
  });

  group('thread counters', () {
    late FluxerDatabase db;

    setUp(() async {
      db = openTestDatabase();
      await db.channelDao.upsertChannels(<ChannelsCompanion>[
        _thread('t1'),
        _thread('t2', parentId: 'other'),
      ]);
    });

    Future<List<T>> record<T>(Stream<T> stream) async {
      final List<T> seen = <T>[];
      final StreamSubscription<T> sub = stream.listen(seen.add);
      addTearDown(sub.cancel);
      await pumpEventQueue();
      return seen;
    }

    test('reach the streams that show them', () async {
      final List<int?> byId = await record(
        db.channelDao
            .watchChannelById('t1')
            .map((Channel? row) => row?.messageCount),
      );
      final List<List<int?>> byParent = await record(
        db.threadDao
            .watchThreadsForParent('p1')
            .map(
              (List<Channel> rows) => <int?>[
                for (final Channel row in rows) row.messageCount,
              ],
            ),
      );

      await db.transaction(
        () => db.threadDao.bumpMessageCounters('t1', delta: 2),
      );
      await pumpEventQueue();

      expect(byId, <int?>[1, 3]);
      expect(byParent, <List<int?>>[
        <int?>[1],
        <int?>[3],
      ]);
    });

    test('do not reload channel lists or other parents', () async {
      final List<Object> all = await record(
        db.channelDao.watchAllChannels(includeThreads: true),
      );
      final List<Object> guild = await record(
        db.threadDao.watchActiveThreadsForGuild('g1'),
      );
      final List<Object> tables = await record(
        db.tableUpdates(TableUpdateQuery.onTable(db.channels)),
      );
      final List<Object> other = await record(
        db.threadDao.watchThreadsForParent('other'),
      );

      await db.threadDao.bumpMessageCounters('t1', delta: 1);
      await db.threadDao.setMemberCount('t1', 9);
      await pumpEventQueue();

      expect(all, hasLength(1));
      expect(guild, hasLength(1));
      expect(tables, isEmpty);
      expect(other, hasLength(1));
      expect((await db.channelDao.getChannelById('t1'))?.memberCount, 9);
    });

    test('never show a count that was rolled back', () async {
      final List<int?> counts = await record(
        db.channelDao
            .watchChannelById('t1')
            .map((Channel? row) => row?.messageCount),
      );

      await expectLater(
        db.transaction(() async {
          await db.threadDao.bumpMessageCounters('t1', delta: 1);
          throw StateError('rolled back');
        }),
        throwsStateError,
      );
      await pumpEventQueue();

      expect(counts, <int?>[1]);
    });
  });

  test('pruneArchived drops old unjoined archived threads', () async {
    final FluxerDatabase db = openTestDatabase();
    await db.channelDao.upsertChannels(<ChannelsCompanion>[
      _thread(
        'old',
        archived: true,
        archiveTimestamp: '2026-09-01T00:00:00.000Z',
      ),
      _thread(
        'joined',
        archived: true,
        archiveTimestamp: '2026-09-01T00:00:00.000Z',
      ),
      _thread('recent', archived: true),
      _thread('active', archiveTimestamp: '2026-09-01T00:00:00.000Z'),
    ]);
    await db.threadDao.upsertMember(_member('joined'));

    final List<String> pruned = await db.threadDao.pruneArchived(
      now: DateTime.utc(2026, 9, 28),
    );

    expect(pruned, <String>['old']);
    expect(await db.channelDao.getChannelById('old'), isNull);
    expect(await db.channelDao.getChannelById('joined'), isNotNull);
    expect(await db.channelDao.getChannelById('recent'), isNotNull);
    expect(await db.channelDao.getChannelById('active'), isNotNull);
  });
}
