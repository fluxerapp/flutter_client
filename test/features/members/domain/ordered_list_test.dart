import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/domain/ordered_list.dart';
import 'package:fluxer_dart/gateway.dart';

import '../ordered_frames.dart';

void main() {
  test('fnv helper matches the reference vector', () {
    expect(fnv1a(<String>['a']), 0xe40c292c);
  });

  test('accepts a full frame and keeps entries inside the ranges', () {
    final OrderedFrameResult result = applyOrderedFrame(null, fullFrame());

    expect(result, isA<OrderedFrameApplied>());
    final OrderedFrameApplied applied = result as OrderedFrameApplied;
    expect(applied.diff, isFalse);
    expect(applied.window.version, 1);
    expect(userIdsOf(applied.window.entries), <String?>[
      'g:online',
      'a',
      'b',
      'c',
      'g:offline',
      'd',
      'e',
    ]);
  });

  test('plays a diff on top of the base window step by step', () {
    final OrderedWindow base =
        (applyOrderedFrame(null, fullFrame()) as OrderedFrameApplied).window;

    final OrderedFrameResult result = applyOrderedFrame(
      base,
      goOfflineFrame(),
      userId: 'c',
    );

    expect(result, isA<OrderedFrameApplied>());
    final OrderedFrameApplied applied = result as OrderedFrameApplied;
    expect(applied.diff, isTrue);
    expect(applied.steps, hasLength(2));
    expect(applied.lastStepForUser, 1);
    expect(userIdsOf(applied.window.entries), <String?>[
      'g:online',
      'a',
      'b',
      'g:offline',
      'c',
      'd',
      'e',
    ]);

    final List<OrderedEntry> entries = List<OrderedEntry>.of(base.entries);
    applyOrderedStep(entries, applied.steps.first, applied.window.ranges);
    expect(userIdsOf(entries), <String?>[
      'g:online',
      'a',
      'b',
      'g:offline',
      'd',
      'e',
    ]);
    final List<MemberListGroup>? groups = deriveStepGroups(
      base.groups,
      applied.window.groups,
      entries,
      applied.window.ranges,
    );
    expect(groups?.map((MemberListGroup g) => '${g.id}:${g.count}'), <String>[
      'online:2',
      'offline:2',
    ]);
  });

  test('rejects a diff whose base does not match', () {
    final OrderedWindow base =
        (applyOrderedFrame(null, fullFrame()) as OrderedFrameApplied).window;

    expect(
      applyOrderedFrame(base, goOfflineFrame(base: 9)),
      isA<OrderedFrameRejected>().having(
        (OrderedFrameRejected r) => r.reason,
        'reason',
        OrderedFrameFailure.base,
      ),
    );
    expect(
      applyOrderedFrame(null, goOfflineFrame()),
      isA<OrderedFrameRejected>().having(
        (OrderedFrameRejected r) => r.reason,
        'reason',
        OrderedFrameFailure.base,
      ),
    );
  });

  test('rejects a frame whose digest disagrees', () {
    expect(
      applyOrderedFrame(null, fullFrame(digest: 1)),
      isA<OrderedFrameRejected>().having(
        (OrderedFrameRejected r) => r.reason,
        'reason',
        OrderedFrameFailure.digest,
      ),
    );
  });

  test('rejects rows that do not line up with the groups', () {
    expect(
      applyOrderedFrame(
        null,
        fullFrame(
          groups: const <MemberListGroup>[
            MemberListGroup(id: 'online', count: 2),
            MemberListGroup(id: 'offline', count: 2),
          ],
          digest: null,
        ),
      ),
      isA<OrderedFrameRejected>().having(
        (OrderedFrameRejected r) => r.reason,
        'reason',
        OrderedFrameFailure.rows,
      ),
    );
  });

  test('rejects malformed frames', () {
    final OrderedWindow base =
        (applyOrderedFrame(null, fullFrame()) as OrderedFrameApplied).window;

    for (final GuildMemberListUpdateEvent frame in <GuildMemberListUpdateEvent>[
      fullFrame(
        ranges: const <List<int>>[
          <int>[100, 199],
          <int>[0, 99],
        ],
      ),
      fullFrame(
        ranges: const <List<int>>[
          <int>[0, 150],
        ],
      ),
      goOfflineFrame(steps: const <int>[2, 1]),
      goOfflineFrame(
        ops: const <MemberListOp>[MemberListOp(op: 'MOVE', index: 1)],
        steps: const <int>[1],
      ),
      goOfflineFrame(
        ops: const <MemberListOp>[MemberListOp(op: 'INSERT', index: 1)],
        steps: const <int>[1],
      ),
    ]) {
      expect(
        applyOrderedFrame(base, frame),
        isA<OrderedFrameRejected>().having(
          (OrderedFrameRejected r) => r.reason,
          'reason',
          OrderedFrameFailure.malformed,
        ),
      );
    }
  });

  test('builds sync ops that fill unknown rows with placeholders', () {
    final List<MemberListOp> ops = buildOrderedSyncOps(
      const <List<int>>[
        <int>[0, 99],
      ],
      <OrderedEntry>[
        OrderedEntry(0, groupItem('online', 2)),
        OrderedEntry(2, memberItem('b')),
      ],
      const <MemberListGroup>[MemberListGroup(id: 'online', count: 2)],
    );

    expect(ops, hasLength(1));
    expect(ops.single.op, 'SYNC');
    expect(ops.single.range, <int>[0, 99]);
    expect(ops.single.items, hasLength(3));
    expect(ops.single.items![1].member, isNull);
    expect(ops.single.items![1].group, isNull);
    expect(ops.single.items![2].member?.member.user.id, 'b');
  });
}
