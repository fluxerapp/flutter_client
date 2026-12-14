import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

bool isSearchableGuildChannel(Channel channel) =>
    isGuildTextBasedChannelType(channel.type) ||
    isThreadOnlyChannelType(channel.type.wireValue) ||
    isThreadChannelType(channel.type.wireValue);

SearchChannelCandidate guildSearchCandidate(Channel channel) =>
    SearchChannelCandidate(
      id: channel.id,
      name: channel.name.trim(),
      type: channel.type,
      guildId: channel.guildId,
    );

SearchChannelCandidate privateSearchCandidate(
  DmConversation dm, {
  required FluxerLocalizations l10n,
  required String? currentUserId,
  required bool uniqueUsernames,
}) => SearchChannelCandidate(
  id: dm.id,
  name: dm.isGroup || dm.isPersonalNotes
      ? dm.displayNameWith(null, l10n: l10n, currentUserId: currentUserId)
      : dm.recipientTag(uniqueUsernames: uniqueUsernames) ?? dm.recipientName,
  type: ChannelType.fromWire(dm.type),
);

List<SearchChannelCandidate> rankSearchChannelCandidates(
  List<SearchChannelCandidate> candidates,
  String term, {
  required String? currentChannelId,
  required List<String> recentChannelIds,
  required int limit,
}) {
  final List<SearchChannelCandidate> matches = rankSearchSuggestions(
    candidates,
    term,
    (SearchChannelCandidate candidate) => <String>[candidate.name],
  );
  final Map<String, int> recency = <String, int>{};
  for (int index = 0; index < recentChannelIds.length; index++) {
    recency.putIfAbsent(recentChannelIds[index], () => index);
  }
  int rankOf(SearchChannelCandidate candidate) {
    if (candidate.id == currentChannelId) {
      return -1;
    }
    return recency[candidate.id] ?? 1 << 30;
  }

  final List<(SearchChannelCandidate, int)> indexed =
      <(SearchChannelCandidate, int)>[
        for (int index = 0; index < matches.length; index++)
          (matches[index], index),
      ]..sort((
        (SearchChannelCandidate, int) a,
        (SearchChannelCandidate, int) b,
      ) {
        final int byRecency = rankOf(a.$1).compareTo(rankOf(b.$1));
        return byRecency != 0 ? byRecency : a.$2.compareTo(b.$2);
      });
  return <SearchChannelCandidate>[
    for (final (SearchChannelCandidate candidate, _) in indexed.take(limit))
      candidate,
  ];
}

String? resolveChannelIdByName(
  List<ChannelCategory> categories,
  String channelName,
) {
  final String normalized = channelName.toLowerCase();
  for (final ChannelCategory category in categories) {
    for (final Channel channel in category.channels) {
      if (channel.name.toLowerCase() == normalized) {
        return channel.id;
      }
    }
  }
  for (final ChannelCategory category in categories) {
    for (final Channel channel in category.channels) {
      if (channel.name.toLowerCase().contains(normalized)) {
        return channel.id;
      }
    }
  }
  return null;
}
