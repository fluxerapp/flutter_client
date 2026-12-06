import 'dart:convert';

import 'package:fluxer_app/features/members/domain/ordered_list.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

const List<List<int>> kOrderedRanges = <List<int>>[
  <int>[0, 99],
];

List<MemberListItem> fullItems() => <MemberListItem>[
  groupItem('online', 3),
  memberItem('a'),
  memberItem('b'),
  memberItem('c'),
  groupItem('offline', 2),
  memberItem('d'),
  memberItem('e'),
];

GuildMemberListUpdateEvent fullFrame({
  List<List<int>> ranges = kOrderedRanges,
  List<MemberListGroup> groups = const <MemberListGroup>[
    MemberListGroup(id: 'online', count: 3),
    MemberListGroup(id: 'offline', count: 2),
  ],
  Object? digest = _kAutoDigest,
}) {
  final List<MemberListItem> items = fullItems();
  return GuildMemberListUpdateEvent(
    guildId: 'g1',
    id: 'everyone',
    channelId: 'c1',
    memberCount: 5,
    onlineCount: 3,
    groups: groups,
    ops: <MemberListOp>[
      MemberListOp(op: 'SYNC', range: ranges.first, items: items),
    ],
    ranges: ranges,
    version: 1,
    digest: identical(digest, _kAutoDigest)
        ? fnv1a(items.map(digestKey).toList())
        : digest as int?,
  );
}

GuildMemberListUpdateEvent goOfflineFrame({
  int base = 1,
  List<int> steps = const <int>[2, 2],
  List<MemberListOp>? ops,
}) {
  return GuildMemberListUpdateEvent(
    guildId: 'g1',
    id: 'everyone',
    channelId: 'c1',
    memberCount: 5,
    onlineCount: 2,
    groups: const <MemberListGroup>[
      MemberListGroup(id: 'online', count: 2),
      MemberListGroup(id: 'offline', count: 3),
    ],
    ops:
        ops ??
        <MemberListOp>[
          const MemberListOp(op: 'DELETE', index: 3),
          MemberListOp(op: 'UPDATE', index: 0, item: groupItem('online', 2)),
          MemberListOp(op: 'UPDATE', index: 3, item: groupItem('offline', 3)),
          MemberListOp(op: 'INSERT', index: 4, item: memberItem('c')),
        ],
    ranges: kOrderedRanges,
    version: 2,
    base: base,
    steps: steps,
  );
}

const Object _kAutoDigest = Object();

MemberListItem groupItem(String id, int count) => MemberListItem(
  group: MemberListGroup(id: id, count: count),
);

MemberListItem memberItem(String userId) => MemberListItem(
  member: MemberListMember(
    member: GuildMemberResponse(
      user: UserPartialResponse(
        id: userId,
        username: 'user-$userId',
        discriminator: '0001',
        globalName: null,
        avatar: null,
        avatarColor: null,
        flags: 0,
      ),
      roles: const <String>[],
      joinedAt: DateTime.utc(2024),
      mute: false,
      deaf: false,
    ),
    status: 'online',
  ),
);

String digestKey(MemberListItem item) {
  final MemberListGroup? group = item.group;
  return group != null
      ? 'g${group.id}:${group.count},'
      : 'm${item.member!.member.user.id},';
}

int fnv1a(List<String> keys) {
  int hash = 0x811c9dc5;
  for (final String key in keys) {
    for (final int byte in utf8.encode(key)) {
      hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
    }
  }
  return hash;
}

List<String?> userIdsOf(List<OrderedEntry> entries) => <String?>[
  for (final OrderedEntry entry in entries)
    if (entry.item?.group case final MemberListGroup group)
      'g:${group.id}'
    else
      entry.item?.member?.member.user.id,
];
