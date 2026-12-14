import 'package:flutter/foundation.dart' show mergeSort;
import 'package:fluxer_app/features/quick_switcher/data/result_converters.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/result_type.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_context.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/ranked_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

const int kQuickSwitcherCategoryLimit = 5;
const int kQuickSwitcherModeLimit = 100;

List<QuickSwitcherRankedCandidate> rankDestinationResults(
  List<DestinationSearchResult> results,
  QuickSwitcherCandidateSets sets,
) => <QuickSwitcherRankedCandidate>[
  for (final DestinationSearchResult result in results)
    if (_candidateFor(result, sets) case final QuickSwitcherCandidate candidate)
      QuickSwitcherRankedCandidate(
        candidate: candidate,
        matchedText: result.matchedText,
        score: result.score,
      ),
];

QuickSwitcherCandidate? _candidateFor(
  DestinationSearchResult result,
  QuickSwitcherCandidateSets sets,
) => switch (result.type) {
  DestinationResultType.user => sets.userById[result.id],
  DestinationResultType.groupDm =>
    sets.groupDmByChannelId[result.id] ?? sets.userByChannelId[result.id],
  DestinationResultType.guild => sets.guildById[result.id],
  DestinationResultType.textChannel ||
  DestinationResultType.voiceChannel => sets.channelById[result.id],
};

List<QuickSwitcherRankedCandidate> sortRankedCandidates(
  List<QuickSwitcherRankedCandidate> ranked,
) {
  mergeSort(ranked, compare: _compareRanked);
  return ranked;
}

int _compareRanked(
  QuickSwitcherRankedCandidate left,
  QuickSwitcherRankedCandidate right,
) => compareDestinationSearchResults(
  _asSearchResult(left),
  _asSearchResult(right),
);

DestinationSearchResult _asSearchResult(QuickSwitcherRankedCandidate ranked) =>
    DestinationSearchResult(
      matchedText: ranked.matchedText,
      id: ranked.candidate.id,
      score: ranked.score,
      type: ranked.candidate is QuickSwitcherUserCandidate
          ? DestinationResultType.user
          : DestinationResultType.textChannel,
    );

QuickSwitcherResult rankedCandidateToResult(
  QuickSwitcherRankedCandidate ranked,
  FluxerLocalizations l10n,
) {
  final QuickSwitcherResult result = candidateToQuickSwitcherResult(
    ranked.candidate,
    l10n,
  );
  final QuickSwitcherCandidate candidate = ranked.candidate;
  if (result is! QuickSwitcherUserResult ||
      candidate is! QuickSwitcherUserCandidate) {
    return result;
  }
  final String matched = ranked.matchedText;
  if (matched.isEmpty ||
      matched == candidate.username ||
      matched == candidate.userId ||
      matched == candidate.subtitle) {
    return result;
  }
  return QuickSwitcherUserResult(
    title: matched,
    subtitle: result.subtitle,
    userId: result.userId,
    dmChannelId: result.dmChannelId,
    avatar: result.avatar,
    avatarColor: result.avatarColor,
  );
}

List<QuickSwitcherRankedCandidate> scoreNavigationCandidates(
  String query,
  List<QuickSwitcherCandidate> candidates,
  int limit,
) {
  final SearchTerm term = SearchTerm(query.toLowerCase());
  final List<QuickSwitcherRankedCandidate> ranked =
      <QuickSwitcherRankedCandidate>[];
  for (final QuickSwitcherCandidate candidate in candidates) {
    final int score = scoreSearchTerm(candidate.title.toLowerCase(), term);
    if (score > 0) {
      ranked.add(
        QuickSwitcherRankedCandidate(
          candidate: candidate,
          matchedText: candidate.title,
          score: kDestinationScoreScale * score,
        ),
      );
    }
  }
  mergeSort(
    ranked,
    compare:
        (
          QuickSwitcherRankedCandidate left,
          QuickSwitcherRankedCandidate right,
        ) => right.score.compareTo(left.score),
  );
  return ranked.take(limit).toList();
}

List<QuickSwitcherRankedCandidate> searchGuildCandidates(
  String query,
  DestinationSearchContext context,
  int limit,
) => rankDestinationResults(
  searchDestinationGuilds(
    query: query,
    guilds: context.sources.guilds,
    weights: context.sources.weights.guilds,
    excludedIds: context.guildBlacklist,
    limit: limit,
    matchExactIds: true,
  ),
  context.sets,
);
