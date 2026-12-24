import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/keyed_row_watcher.dart';

import '../../helpers/open_test_database.dart';

void main() {
  late StreamController<void> updates;
  late Map<String, int> rows;
  late List<List<String>> loads;
  late KeyedRowWatcher<String, int> watcher;

  setUp(() {
    updates = StreamController<void>.broadcast();
    addTearDown(updates.close);
    rows = <String, int>{'a': 1, 'b': 2};
    loads = <List<String>>[];
    watcher = KeyedRowWatcher<String, int>(
      updates: () => updates.stream,
      load: (List<String> keys) async {
        loads.add(keys);
        return <String, int>{
          for (final String key in keys)
            if (rows[key] case final int value) key: value,
        };
      },
    );
  });

  (List<int?>, StreamSubscription<int?>) record(String key) {
    final List<int?> seen = <int?>[];
    final StreamSubscription<int?> sub = watcher.watch(key).listen(seen.add);
    addTearDown(sub.cancel);
    return (seen, sub);
  }

  test('loads every watched key in one query', () async {
    final (List<int?> a, _) = record('a');
    final (List<int?> b, _) = record('b');
    final (List<int?> missing, _) = record('missing');
    await pumpEventQueue();

    expect(loads, <List<String>>[
      <String>['a', 'b', 'missing'],
    ]);
    expect(a, <int?>[1]);
    expect(b, <int?>[2]);
    expect(missing, <int?>[null]);
  });

  test('an update emits only the rows that changed', () async {
    final (List<int?> a, _) = record('a');
    final (List<int?> b, _) = record('b');
    await pumpEventQueue();

    rows['b'] = 3;
    updates.add(null);
    await pumpEventQueue();

    expect(loads, hasLength(2));
    expect(a, <int?>[1]);
    expect(b, <int?>[2, 3]);
  });

  test('a removed row emits null', () async {
    final (List<int?> a, _) = record('a');
    await pumpEventQueue();

    rows.remove('a');
    updates.add(null);
    await pumpEventQueue();

    expect(a, <int?>[1, null]);
  });

  test('a paused listener skips updates and catches up on resume', () async {
    final (List<int?> a, StreamSubscription<int?> sub) = record('a');
    await pumpEventQueue();
    sub.pause();

    rows['a'] = 5;
    updates.add(null);
    await pumpEventQueue();
    rows['a'] = 6;
    updates.add(null);
    await pumpEventQueue();
    expect(loads, hasLength(1));

    sub.resume();
    await pumpEventQueue();
    expect(a, <int?>[1, 6]);
  });

  test('an update during a load discards the outdated result', () async {
    final List<Completer<Map<String, int>>> pending =
        <Completer<Map<String, int>>>[];
    watcher = KeyedRowWatcher<String, int>(
      updates: () => updates.stream,
      load: (_) {
        pending.add(Completer<Map<String, int>>());
        return pending.last.future;
      },
    );
    final (List<int?> a, _) = record('a');
    await pumpEventQueue();
    updates.add(null);
    await pumpEventQueue();

    pending[0].complete(<String, int>{'a': 1});
    await pumpEventQueue();
    expect(a, isEmpty);

    pending[1].complete(<String, int>{'a': 2});
    await pumpEventQueue();
    expect(a, <int?>[2]);
  });

  test('a failed load reports the error and recovers', () async {
    bool failing = true;
    watcher = KeyedRowWatcher<String, int>(
      updates: () => updates.stream,
      load: (_) async =>
          failing ? throw StateError('failed') : <String, int>{'a': 1},
    );
    final List<Object?> events = <Object?>[];
    final StreamSubscription<int?> sub = watcher
        .watch('a')
        .listen(events.add, onError: events.add);
    addTearDown(sub.cancel);
    await pumpEventQueue();
    expect(events, <Matcher>[isStateError]);

    failing = false;
    updates.add(null);
    await pumpEventQueue();
    expect(events.last, 1);
  });

  test('stops listening for updates once nothing is watched', () async {
    final (_, StreamSubscription<int?> sub) = record('a');
    await pumpEventQueue();
    expect(updates.hasListener, isTrue);

    await sub.cancel();
    expect(updates.hasListener, isFalse);
  });

  test('closes its streams with the source', () async {
    final Future<List<int?>> all = watcher.watch('a').toList();
    await pumpEventQueue();
    await updates.close();

    expect(await all, <int?>[1]);
  });

  test('a user stream follows writes to that user', () async {
    final FluxerDatabase db = openTestDatabase();
    final List<String?> seen = <String?>[];
    final StreamSubscription<User?> sub = db.userDao
        .watchUserById('1')
        .listen((User? user) => seen.add(user?.username));
    addTearDown(sub.cancel);
    await pumpEventQueue();

    await db.userDao.upsertUser(UsersCompanion.insert(id: '1', username: 'a'));
    await pumpEventQueue();
    await db.userDao.upsertUser(UsersCompanion.insert(id: '2', username: 'x'));
    await pumpEventQueue();
    await db.userDao.upsertUser(UsersCompanion.insert(id: '1', username: 'b'));
    await pumpEventQueue();

    expect(seen, <String?>[null, 'a', 'b']);
  });

  test('a member stream only matches its own user and guild pair', () async {
    final FluxerDatabase db = openTestDatabase();
    for (final (String user, String guild) in <(String, String)>[
      ('u1', 'g1'),
      ('u1', 'g2'),
      ('u2', 'g1'),
    ]) {
      await db.memberDao.upsertMember(
        MembersCompanion.insert(userId: user, guildId: guild),
      );
    }

    final List<Member?> found = await Future.wait(<Future<Member?>>[
      db.memberDao.watchMemberByUserId('u1', 'g2').first,
      db.memberDao.watchMemberByUserId('u2', 'g1').first,
      db.memberDao.watchMemberByUserId('u2', 'g2').first,
    ]);

    expect((found[0]?.userId, found[0]?.guildId), ('u1', 'g2'));
    expect((found[1]?.userId, found[1]?.guildId), ('u2', 'g1'));
    expect(found[2], isNull);
  });
}
