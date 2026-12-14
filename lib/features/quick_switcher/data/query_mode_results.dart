import 'dart:math' as math;

import 'package:flutter/foundation.dart' show mergeSort;
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/quick_switcher/data/ranked_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/data/result_converters.dart';
import 'package:fluxer_app/features/quick_switcher/data/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/data/user_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/channel_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_context.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/user_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/query_mode.dart';
import 'package:fluxer_app/features/quick_switcher/domain/ranked_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/utils/channel_order.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

const double _kListingTextScore = 7;
const double _kListingVoiceInTextScore = 6;
const double _kListingFrecencyBonus = 3;

typedef _ListedChannel = ({QuickSwitcherChannelCandidate model, double score});

List<QuickSwitcherResult> generateQuickSwitcherQueryModeResults({
  required QuickSwitcherQueryMode queryMode,
  required String search,
  required DestinationSearchContext context,
  required FluxerLocalizations l10n,
  List<Member> memberSearchResults = const <Member>[],
  List<QuickSwitcherUserCandidate> recentAuthors =
      const <QuickSwitcherUserCandidate>[],
  Map<String, String?> friendNicknameById = const <String, String?>{},
  String? communityName,
}) {
  final List<QuickSwitcherResult> rows = search.isEmpty
      ? <QuickSwitcherResult>[
          for (final QuickSwitcherCandidate candidate in _listCandidates(
            queryMode,
            context,
            recentAuthors,
          ))
            candidateToQuickSwitcherResult(candidate, l10n),
        ]
      : <QuickSwitcherResult>[
          for (final QuickSwitcherRankedCandidate ranked in _searchCandidates(
            queryMode,
            search,
            context,
            memberSearchResults: memberSearchResults,
            friendNicknameById: friendNicknameById,
            communityOnly: communityName != null,
          ))
            rankedCandidateToResult(ranked, l10n),
        ];
  if (rows.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  return <QuickSwitcherResult>[
    QuickSwitcherHeaderResult(
      title: _modeHeaderTitle(queryMode, l10n, communityName),
    ),
    ...rows,
  ];
}

String _modeHeaderTitle(
  QuickSwitcherQueryMode mode,
  FluxerLocalizations l10n,
  String? communityName,
) => switch (mode) {
  QuickSwitcherQueryMode.user =>
    communityName == null
        ? l10n.quickSwitcherSearchingAllUsers
        : l10n.quickSwitcherSearchingCommunityUsers(communityName),
  QuickSwitcherQueryMode.textChannel => l10n.quickSwitcherSearchingTextChannels,
  QuickSwitcherQueryMode.voiceChannel =>
    l10n.quickSwitcherSearchingVoiceChannels,
  QuickSwitcherQueryMode.guild => l10n.quickSwitcherSearchingCommunities,
};

List<QuickSwitcherCandidate> _listCandidates(
  QuickSwitcherQueryMode queryMode,
  DestinationSearchContext context,
  List<QuickSwitcherUserCandidate> recentAuthors,
) => switch (queryMode) {
  QuickSwitcherQueryMode.user => recentAuthors,
  QuickSwitcherQueryMode.textChannel => _listChannels(
    context,
    voiceOnly: false,
  ),
  QuickSwitcherQueryMode.voiceChannel => _listChannels(
    context,
    voiceOnly: true,
  ),
  QuickSwitcherQueryMode.guild => <QuickSwitcherCandidate>[
    ...context.sets.guilds,
    ...context.sets.virtualGuilds,
  ],
};

List<QuickSwitcherRankedCandidate> _searchCandidates(
  QuickSwitcherQueryMode queryMode,
  String search,
  DestinationSearchContext context, {
  required List<Member> memberSearchResults,
  required Map<String, String?> friendNicknameById,
  required bool communityOnly,
}) => switch (queryMode) {
  QuickSwitcherQueryMode.user => _searchUsers(
    search,
    context,
    memberSearchResults: memberSearchResults,
    friendNicknameById: friendNicknameById,
    communityOnly: communityOnly,
  ),
  QuickSwitcherQueryMode.textChannel ||
  QuickSwitcherQueryMode.voiceChannel => rankDestinationResults(
    searchDestinationChannels(
      query: search,
      channels: context.sources.channels,
      voiceOnly: queryMode == QuickSwitcherQueryMode.voiceChannel,
      weights: queryMode == QuickSwitcherQueryMode.voiceChannel
          ? context.sources.weights.voiceChannels
          : context.sources.weights.textChannels,
      limit: kQuickSwitcherModeLimit,
      matchExactIds: true,
    ),
    context.sets,
  ),
  QuickSwitcherQueryMode.guild =>
    sortRankedCandidates(<QuickSwitcherRankedCandidate>[
      ...searchGuildCandidates(search, context, kQuickSwitcherModeLimit),
      ...scoreNavigationCandidates(
        search,
        context.sets.virtualGuilds,
        kQuickSwitcherModeLimit,
      ),
    ]),
};

List<QuickSwitcherCandidate> _listChannels(
  DestinationSearchContext context, {
  required bool voiceOnly,
}) {
  final String? guildId = context.currentGuildId;
  final Map<String, int> guildOrder = <String, int>{
    for (int i = 0; i < context.sets.guilds.length; i++)
      context.sets.guilds[i].guild.id: i,
  };
  final List<_ListedChannel> entries = <_ListedChannel>[];
  for (final DestinationChannelCandidate channel in context.sources.channels) {
    if (!channel.canAccess ||
        (voiceOnly && !channel.isVoice) ||
        (!voiceOnly && channel.isVoice && guildId != null) ||
        (guildId != null && channel.guildId != guildId)) {
      continue;
    }
    final QuickSwitcherChannelCandidate? model =
        context.sets.channelById[channel.id];
    if (model == null) {
      continue;
    }
    final double base = !voiceOnly && channel.isVoice
        ? _kListingVoiceInTextScore
        : _kListingTextScore;
    final double score = channel.hasFrecency
        ? math.min(base + _kListingFrecencyBonus, base >= 7 ? 10.0 : 7.0)
        : base;
    entries.add((model: model, score: score));
  }
  mergeSort(
    entries,
    compare: (_ListedChannel left, _ListedChannel right) {
      if (left.score != right.score) {
        return right.score.compareTo(left.score);
      }
      final int leftGuild = guildOrder[left.model.guildId] ?? 0;
      final int rightGuild = guildOrder[right.model.guildId] ?? 0;
      if (leftGuild != rightGuild) {
        return leftGuild.compareTo(rightGuild);
      }
      return compareQuickSwitcherChannelPositions(
        (left.model.parentPosition, left.model.position, left.model.channelId),
        (
          right.model.parentPosition,
          right.model.position,
          right.model.channelId,
        ),
      );
    },
  );
  return <QuickSwitcherCandidate>[
    for (final _ListedChannel entry in entries.take(kQuickSwitcherModeLimit))
      entry.model,
  ];
}

List<QuickSwitcherRankedCandidate> _searchUsers(
  String search,
  DestinationSearchContext context, {
  required List<Member> memberSearchResults,
  required Map<String, String?> friendNicknameById,
  required bool communityOnly,
}) {
  final List<QuickSwitcherUserCandidate> merged = mergeMemberSearchCandidates(
    baseCandidates: context.sets.users,
    memberSearchResults: memberSearchResults,
    currentUserId: context.currentUserId,
    friendNicknameById: friendNicknameById,
  );
  final Set<String> memberIds = <String>{
    ...context.sets.guildMemberIds,
    for (final Member member in memberSearchResults) member.id,
  };
  final List<QuickSwitcherUserCandidate> scoped = communityOnly
      ? <QuickSwitcherUserCandidate>[
          for (final QuickSwitcherUserCandidate user in merged)
            if (user.isFriend || memberIds.contains(user.userId)) user,
        ]
      : merged;
  final Map<String, QuickSwitcherUserCandidate> byId =
      <String, QuickSwitcherUserCandidate>{
        for (final QuickSwitcherUserCandidate user in merged) user.userId: user,
      };
  return <QuickSwitcherRankedCandidate>[
    for (final DestinationSearchResult result in searchDestinationUsers(
      query: search,
      users: <DestinationUserCandidate>[
        for (final QuickSwitcherUserCandidate user in scoped)
          destinationUserCandidate(user),
      ],
      weights: context.sources.weights.users,
      excludedIds: context.userBlacklist,
      confusables: context.confusables,
      limit: kQuickSwitcherModeLimit,
    ))
      if (byId[result.id] case final QuickSwitcherUserCandidate candidate)
        QuickSwitcherRankedCandidate(
          candidate: candidate,
          matchedText: result.matchedText,
          score: result.score,
        ),
  ];
}
