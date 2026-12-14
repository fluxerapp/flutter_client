import 'package:fluxer_app/features/quick_switcher/data/ranked_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_context.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/domain/ranked_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

typedef _CategorySearch =
    List<QuickSwitcherRankedCandidate> Function(int limit);

List<QuickSwitcherResult> generateQuickSwitcherGeneralResults({
  required String search,
  required DestinationSearchContext context,
  required FluxerLocalizations l10n,
}) {
  final QuickSwitcherCandidateSets sets = context.sets;
  final DestinationSearchSources sources = context.sources;
  final List<_CategorySearch> runners = <_CategorySearch>[
    (int limit) => rankDestinationResults(
      searchDestinationUsers(
        query: search,
        users: sources.users,
        weights: sources.weights.users,
        excludedIds: context.userBlacklist,
        confusables: context.confusables,
        limit: limit,
      ),
      sets,
    ),
    (int limit) => rankDestinationResults(
      searchDestinationGroupDms(
        query: search,
        groupDms: sources.groupDms,
        weights: sources.weights.groupDms,
        confusables: context.confusables,
        limit: limit,
      ),
      sets,
    ),
    (int limit) => rankDestinationResults(
      searchDestinationChannels(
        query: search,
        channels: sources.channels,
        voiceOnly: false,
        weights: sources.weights.textChannels,
        limit: limit,
        matchExactIds: true,
      ),
      sets,
    ),
    (int limit) => searchGuildCandidates(search, context, limit),
    (int limit) => scoreNavigationCandidates(search, sets.virtualGuilds, limit),
    (int limit) => scoreNavigationCandidates(search, sets.settings, limit),
  ];
  List<List<QuickSwitcherRankedCandidate>> categories =
      <List<QuickSwitcherRankedCandidate>>[
        for (final _CategorySearch run in runners)
          run(kQuickSwitcherCategoryLimit),
      ];
  final List<int> nonEmpty = <int>[
    for (int i = 0; i < categories.length; i++)
      if (categories[i].isNotEmpty) i,
  ];
  if (nonEmpty.length == 1) {
    final int index = nonEmpty.single;
    categories = <List<QuickSwitcherRankedCandidate>>[
      for (int i = 0; i < categories.length; i++)
        if (i == index) runners[i](kQuickSwitcherModeLimit) else categories[i],
    ];
  }
  final Set<String> seen = <String>{};
  final List<QuickSwitcherRankedCandidate> merged =
      <QuickSwitcherRankedCandidate>[
        for (final List<QuickSwitcherRankedCandidate> category in categories)
          for (final QuickSwitcherRankedCandidate ranked in category)
            if (seen.add(
              '${ranked.candidate.runtimeType}|${ranked.candidate.id}',
            ))
              ranked,
      ];
  return <QuickSwitcherResult>[
    for (final QuickSwitcherRankedCandidate ranked in sortRankedCandidates(
      merged,
    ))
      rankedCandidateToResult(ranked, l10n),
  ];
}
