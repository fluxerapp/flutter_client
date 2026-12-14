import 'package:flutter/foundation.dart' show mergeSort;
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/quick_switcher/data/default_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/utils/channel_order.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';

const int _kHistoryLimit = 8;
const int _kPreviousChannelsWithSections = 3;
const int _kPreviousChannelsAlone = 7;
const int _kHistoryHiddenFromSections = 3;

List<QuickSwitcherResult> generateQuickSwitcherDefaultResults(
  QuickSwitcherDefaultInput input,
) {
  final String? currentChannelId = input.currentChannelId;
  final Set<String> visited = <String>{};
  final List<RecentChannelVisit> history = <RecentChannelVisit>[
    for (final RecentChannelVisit visit in input.recentVisits)
      if (visit.channelId != currentChannelId && visited.add(visit.channelId))
        visit,
  ].take(_kHistoryLimit - 1).toList();
  final List<QuickSwitcherResult> previous = _collectChannelResults(
    input,
    <(String, String?)>[
      for (final RecentChannelVisit visit in history)
        (visit.channelId, visit.guildId),
    ],
    <String>{},
  );
  final Set<String> seen = <String>{
    for (final QuickSwitcherResult result in previous.take(
      _kHistoryHiddenFromSections,
    ))
      ?_resultChannelId(result),
    ?currentChannelId,
  };
  final List<QuickSwitcherResult> sections = <QuickSwitcherResult>[
    ..._section(
      input.resolver.l10n.quickSwitcherMentionsLabel,
      _mentionResults(input, seen),
    ),
    ..._section(
      input.resolver.l10n.quickSwitcherSectionUnreadChannels,
      _unreadResults(input, seen),
    ),
  ];
  final List<QuickSwitcherResult> shownPrevious = previous
      .take(
        sections.isNotEmpty
            ? _kPreviousChannelsWithSections
            : _kPreviousChannelsAlone,
      )
      .toList();
  return <QuickSwitcherResult>[
    ..._section(
      input.resolver.l10n.quickSwitcherSectionPreviousChannels,
      shownPrevious,
    ),
    ...sections,
  ];
}

List<QuickSwitcherResult> _section(
  String title,
  List<QuickSwitcherResult> rows,
) => rows.isEmpty
    ? const <QuickSwitcherResult>[]
    : <QuickSwitcherResult>[QuickSwitcherHeaderResult(title: title), ...rows];

List<QuickSwitcherResult> _mentionResults(
  QuickSwitcherDefaultInput input,
  Set<String> seen,
) {
  final List<QuickSwitcherUnreadChannel> mentioned =
      input.unreadChannels
          .where((QuickSwitcherUnreadChannel unread) => unread.mentionCount > 0)
          .toList()
        ..sort(
          (QuickSwitcherUnreadChannel a, QuickSwitcherUnreadChannel b) =>
              _unreadRecency(b).compareTo(_unreadRecency(a)),
        );
  return _collectChannelResults(input, <(String, String?)>[
    for (final QuickSwitcherUnreadChannel unread in mentioned)
      (unread.channelId, unread.guildId),
  ], seen);
}

List<QuickSwitcherResult> _unreadResults(
  QuickSwitcherDefaultInput input,
  Set<String> seen,
) {
  final String? guildId = input.currentGuildId;
  if (guildId == null) {
    return const <QuickSwitcherResult>[];
  }
  final Map<String, Channel> channels = input.resolver.guildChannelsById;
  final List<Channel> unreadChannels = <Channel>[
    for (final QuickSwitcherUnreadChannel unread in input.unreadChannels)
      if (unread.hasUnread && unread.guildId == guildId)
        ?channels[unread.channelId],
  ].where(_isUnreadListedChannel).toList();
  mergeSort(
    unreadChannels,
    compare: (Channel a, Channel b) => compareQuickSwitcherChannelPositions(
      (channels[a.parentId]?.position, a.position, a.id),
      (channels[b.parentId]?.position, b.position, b.id),
    ),
  );
  return _collectChannelResults(input, <(String, String?)>[
    for (final Channel channel in unreadChannels) (channel.id, guildId),
  ], seen);
}

bool _isUnreadListedChannel(Channel channel) =>
    channel.type == ChannelType.guildText ||
    channel.type == ChannelType.guildAnnouncement;

int _unreadRecency(QuickSwitcherUnreadChannel unread) {
  final DateTime? time = unread.lastMessageTime;
  if (time != null) {
    return time.millisecondsSinceEpoch;
  }
  final String? messageId = unread.lastMessageId;
  if (messageId != null) {
    return dateTimeFromSnowflakeAsLocalOrNow(messageId).millisecondsSinceEpoch;
  }
  return 0;
}

List<QuickSwitcherResult> _collectChannelResults(
  QuickSwitcherDefaultInput input,
  List<(String, String?)> channels,
  Set<String> seen,
) {
  final List<QuickSwitcherResult> results = <QuickSwitcherResult>[];
  for (final (String channelId, String? viewContext) in channels) {
    if (seen.contains(channelId)) {
      continue;
    }
    final QuickSwitcherResult? result = input.resolver.resultForChannelId(
      channelId,
      viewContext: viewContext,
    );
    if (result == null) {
      continue;
    }
    seen.add(channelId);
    results.add(result);
  }
  return results;
}

String? _resultChannelId(QuickSwitcherResult result) => switch (result) {
  QuickSwitcherUserResult(:final dmChannelId, :final userId) =>
    dmChannelId ?? userId,
  QuickSwitcherGroupDmResult(:final channelId) => channelId,
  QuickSwitcherTextChannelResult(:final channelId) => channelId,
  QuickSwitcherVoiceChannelResult(:final channelId) => channelId,
  _ => null,
};
