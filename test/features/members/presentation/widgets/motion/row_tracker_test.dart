import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/domain/member_list_viewport_state.dart';
import 'package:fluxer_app/features/members/presentation/widgets/motion/row_layout.dart';
import 'package:fluxer_app/features/members/presentation/widgets/motion/row_tracker.dart';
import 'package:fluxer_dart/gateway.dart';

const MemberListRowExtents _kExtents = (row: 40, header: 30);

void main() {
  test('layout places headers with their own extent', () {
    final MemberListRowLayout layout = MemberListRowLayout.of(
      listOf(online: <String>['a', 'b', 'c'], offline: <String>['d', 'e']),
    );

    expect(layout.isHeader(0), isTrue);
    expect(layout.isHeader(4), isTrue);
    expect(layout.isHeader(5), isFalse);
    expect(layout.topOf(0, _kExtents), 0);
    expect(layout.topOf(1, _kExtents), 30);
    expect(layout.topOf(4, _kExtents), 150);
    expect(layout.topOf(5, _kExtents), 180);
    expect(layout.indexByKey[memberListMemberRowKey('d')], 5);
  });

  test('the first payload never animates', () {
    final MemberListRowTracker tracker = MemberListRowTracker();

    final double shift = tracker.update(
      list: listOf(online: <String>['a'], seq: 1, animate: true),
      extents: _kExtents,
      scrollOffset: 0,
      animates: true,
    );

    expect(shift, 0);
    expect(tracker.slideFor(memberListMemberRowKey('a')), 0);
    expect(tracker.isEntering(memberListMemberRowKey('a')), isFalse);
  });

  test('slides moved rows from their old position and fades new ones', () {
    final MemberListRowTracker tracker = MemberListRowTracker()
      ..update(
        list: listOf(
          online: <String>['a', 'b', 'c'],
          offline: <String>['d'],
          seq: 1,
        ),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      );

    final double shift = tracker.update(
      list: listOf(
        online: <String>['a', 'b', 'x'],
        offline: <String>['c', 'd'],
        seq: 2,
        animate: true,
      ),
      extents: _kExtents,
      scrollOffset: 0,
      animates: true,
    );

    expect(shift, 0);
    expect(tracker.slideFor(memberListMemberRowKey('a')), 0);
    expect(tracker.slideFor(memberListMemberRowKey('c')), -70);
    expect(tracker.slideFor(memberListMemberRowKey('d')), -40);
    expect(tracker.slideFor(memberListGroupRowKey('offline')), 0);
    expect(tracker.isEntering(memberListMemberRowKey('x')), isTrue);
    expect(tracker.isEntering(memberListMemberRowKey('a')), isFalse);
  });

  test('keeps still updates and reduced motion free of row motion', () {
    final MemberListRowTracker tracker = MemberListRowTracker()
      ..update(
        list: listOf(online: <String>['a', 'b'], seq: 1),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      )
      ..update(
        list: listOf(online: <String>['b', 'a'], seq: 2),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      );

    expect(tracker.slideFor(memberListMemberRowKey('a')), 0);

    tracker.update(
      list: listOf(online: <String>['a', 'b'], seq: 3, animate: true),
      extents: _kExtents,
      scrollOffset: 0,
      animates: false,
    );

    expect(tracker.slideFor(memberListMemberRowKey('a')), 0);
  });

  test('anchors the visible rows when rows are inserted above', () {
    final List<String> before = <String>[
      for (int index = 0; index < 20; index += 1) 'u$index',
    ];
    final MemberListRowTracker tracker = MemberListRowTracker()
      ..update(
        list: listOf(online: before, seq: 1),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      );

    final double shift = tracker.update(
      list: listOf(
        online: <String>['new', ...before],
        seq: 2,
        animate: true,
        anchor: true,
      ),
      extents: _kExtents,
      scrollOffset: 400,
      animates: true,
    );

    expect(shift, 40);
    expect(tracker.slideFor(memberListMemberRowKey('u12')), 0);
    expect(tracker.isEntering(memberListMemberRowKey('new')), isTrue);
  });

  test('refreshes the layout when a recreated list reuses the seq', () {
    final MemberListRowTracker tracker = MemberListRowTracker()
      ..update(
        list: listOf(online: <String>['a', 'b'], seq: 1),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      )
      ..update(
        list: listOf(online: <String>['a'], offline: <String>['b'], seq: 1),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      );

    expect(tracker.layout.isHeader(2), isTrue);
    expect(tracker.slideFor(memberListMemberRowKey('b')), 0);
  });

  test('does not anchor at the top of the list', () {
    final MemberListRowTracker tracker = MemberListRowTracker()
      ..update(
        list: listOf(online: <String>['a', 'b'], seq: 1),
        extents: _kExtents,
        scrollOffset: 0,
        animates: true,
      );

    final double shift = tracker.update(
      list: listOf(
        online: <String>['new', 'a', 'b'],
        seq: 2,
        animate: true,
        anchor: true,
      ),
      extents: _kExtents,
      scrollOffset: 0,
      animates: true,
    );

    expect(shift, 0);
    expect(tracker.slideFor(memberListMemberRowKey('a')), -40);
  });
}

MemberListViewportListState listOf({
  List<String> online = const <String>[],
  List<String> offline = const <String>[],
  int seq = 0,
  bool animate = false,
  bool anchor = false,
}) {
  final List<MemberListGroup> groups = <MemberListGroup>[
    if (online.isNotEmpty) MemberListGroup(id: 'online', count: online.length),
    if (offline.isNotEmpty)
      MemberListGroup(id: 'offline', count: offline.length),
  ];
  final Map<int, MemberListViewportRow> rows = <int, MemberListViewportRow>{};
  int index = 0;
  for (final List<String> members in <List<String>>[online, offline]) {
    if (members.isEmpty) {
      continue;
    }
    index += 1;
    for (final String userId in members) {
      rows[index] = MemberListViewportRow.member(
        userId: userId,
        listMember: null,
      );
      index += 1;
    }
  }
  return MemberListViewportListState(
    groups: groups,
    rows: rows,
    totalRows: index,
    hasReceivedInitialPayload: true,
    motion: MemberListMotion(seq: seq, animate: animate, anchor: anchor),
  );
}
