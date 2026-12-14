import 'dart:math' as math;

import 'package:flutter/foundation.dart' show mergeSort;
import 'package:fluxer_app/features/quick_switcher/domain/destination/channel_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/group_dm_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/guild_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/result_type.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/user_candidate.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

const double _kSnowflakeScore = 10;
const int _kGroupDmMemberScoreCap = 5;
const double _kChannelContextWeight = 0.5;
const double _kChannelContextScoreCap = 6;
const double _kVoiceInTextSearchPenalty = 1;
const double _kVoiceInTextSearchFloor = 0.5;
const double _kChannelFrecencyBonus = 3;

List<DestinationSearchResult> _sortAndLimit(
  List<DestinationSearchResult> results,
  int limit,
) {
  mergeSort(results, compare: compareDestinationSearchResults);
  return results.take(limit).toList();
}

List<DestinationSearchResult> searchDestinationUsers({
  required String query,
  required List<DestinationUserCandidate> users,
  required Map<String, double> weights,
  required Set<String> excludedIds,
  required Map<String, String> confusables,
  required int limit,
}) {
  final String escapedQuery = RegExp.escape(query);
  final RegExp prefixQuery = RegExp('^$escapedQuery', caseSensitive: false);
  final RegExp substringPattern = RegExp(escapedQuery, caseSensitive: false);
  final String loweredText = query.toLowerCase();
  final String querySkeleton = toConfusableSkeleton(loweredText, confusables);
  int scoreField(String field) {
    if (prefixQuery.hasMatch(field)) {
      return 10;
    }
    if (substringPattern.hasMatch(field)) {
      return 5;
    }
    final String stripped = stripCombiningMarks(field.toLowerCase());
    if (fuzzySearch(loweredText, stripped)) {
      return 1;
    }
    if (fuzzySearch(
      querySkeleton,
      toConfusableSkeleton(stripped, confusables),
    )) {
      return 1;
    }
    return 0;
  }

  final List<DestinationSearchResult> matches = <DestinationSearchResult>[];
  for (final DestinationUserCandidate user in users) {
    if (excludedIds.contains(user.id)) {
      continue;
    }
    final double booster = weights[user.id] ?? 1;
    if (user.id == query) {
      matches.add(
        DestinationSearchResult(
          matchedText: user.id,
          id: user.id,
          score: 10 * booster,
          type: DestinationResultType.user,
        ),
      );
      continue;
    }
    DestinationSearchResult? best;
    for (final String? field in <String?>[
      user.username,
      user.friendAlias,
      user.globalName,
      ...user.nicknames,
    ]) {
      if (field == null) {
        continue;
      }
      final double score = scoreField(field) * booster;
      if (score == 0 || (best != null && best.score >= score)) {
        continue;
      }
      best = DestinationSearchResult(
        matchedText: field,
        id: user.id,
        score: score,
        type: DestinationResultType.user,
      );
    }
    if (best != null) {
      matches.add(best);
    }
  }
  return <DestinationSearchResult>[
    for (final DestinationSearchResult match in _sortAndLimit(matches, limit))
      match.scaled(kDestinationScoreScale),
  ];
}

List<DestinationSearchResult> searchDestinationGroupDms({
  required String query,
  required List<DestinationGroupDmCandidate> groupDms,
  required Map<String, double> weights,
  required Map<String, String> confusables,
  required int limit,
}) {
  String foldText(String text) => stripCombiningMarks(
    toConfusableSkeleton(text.toLowerCase(), confusables),
  );
  final SearchTerm term = SearchTerm(foldText(query));
  final List<DestinationSearchResult> results = <DestinationSearchResult>[];
  for (final DestinationGroupDmCandidate groupDm in groupDms) {
    int score = scoreSearchTerm(foldText(groupDm.name), term);
    for (final String field in groupDm.memberFields) {
      score = math.max(
        score,
        math.min(
          _kGroupDmMemberScoreCap,
          scoreSearchTerm(foldText(field), term),
        ),
      );
    }
    if (score == 0) {
      continue;
    }
    results.add(
      DestinationSearchResult(
        matchedText: groupDm.name,
        id: groupDm.id,
        score: kDestinationScoreScale * score * (weights[groupDm.id] ?? 1),
        type: DestinationResultType.groupDm,
      ),
    );
  }
  return _sortAndLimit(results, limit);
}

List<DestinationSearchResult> searchDestinationChannels({
  required String query,
  required List<DestinationChannelCandidate> channels,
  required bool voiceOnly,
  required Map<String, double> weights,
  required int limit,
  bool matchExactIds = false,
}) {
  final List<SearchTerm> terms = buildSearchTerms(query);
  final List<DestinationSearchResult> results = <DestinationSearchResult>[];
  for (final DestinationChannelCandidate channel in channels) {
    if (voiceOnly && !channel.isVoice) {
      continue;
    }
    if (!channel.canAccess) {
      continue;
    }
    final List<SearchTerm> remainingTerms = List<SearchTerm>.of(terms);
    final bool isSnowflakeMatch = matchExactIds && channel.id == query;
    double score = isSnowflakeMatch
        ? _kSnowflakeScore
        : consumeBestSearchTerm(
            channel.name.toLowerCase(),
            remainingTerms,
            fuzzy: true,
          ).toDouble();
    if (score == 0) {
      continue;
    }
    if (!isSnowflakeMatch && remainingTerms.isNotEmpty) {
      for (final String? context in <String?>[
        channel.guildName,
        channel.parentName,
      ]) {
        if (context == null || context.isEmpty) {
          continue;
        }
        score +=
            _kChannelContextWeight *
            consumeBestSearchTerm(
              context.toLowerCase(),
              remainingTerms,
              fuzzy: false,
            );
      }
      score = math.min(_kChannelContextScoreCap, score);
    }
    if (!isSnowflakeMatch && remainingTerms.length > 1) {
      continue;
    }
    if (!isSnowflakeMatch &&
        remainingTerms.length == 1 &&
        !remainingTerms.first.spansWholeQuery) {
      continue;
    }
    if (!voiceOnly && channel.isVoice) {
      score = math.max(
        score - _kVoiceInTextSearchPenalty,
        _kVoiceInTextSearchFloor,
      );
    }
    score = math.min(
      score + (channel.hasFrecency ? _kChannelFrecencyBonus : 0),
      score >= 7 ? 10.0 : 7.0,
    );
    results.add(
      DestinationSearchResult(
        matchedText: channel.name,
        id: channel.id,
        score: kDestinationScoreScale * score * (weights[channel.id] ?? 1),
        type: channel.isVoice
            ? DestinationResultType.voiceChannel
            : DestinationResultType.textChannel,
      ),
    );
  }
  return _sortAndLimit(results, limit);
}

List<DestinationSearchResult> searchDestinationGuilds({
  required String query,
  required List<DestinationGuildCandidate> guilds,
  required Map<String, double> weights,
  required Set<String> excludedIds,
  required int limit,
  bool matchExactIds = false,
}) {
  final SearchTerm term = SearchTerm(query.toLowerCase());
  final List<DestinationSearchResult> results = <DestinationSearchResult>[];
  for (final DestinationGuildCandidate guild in guilds) {
    if (excludedIds.contains(guild.id)) {
      continue;
    }
    final double score = matchExactIds && guild.id == query
        ? _kSnowflakeScore
        : scoreSearchTerm(guild.name.toLowerCase(), term).toDouble();
    if (score == 0) {
      continue;
    }
    results.add(
      DestinationSearchResult(
        matchedText: guild.name,
        id: guild.id,
        score: kDestinationScoreScale * score * (weights[guild.id] ?? 1),
        type: DestinationResultType.guild,
      ),
    );
  }
  mergeSort(
    results,
    compare: (DestinationSearchResult left, DestinationSearchResult right) =>
        right.score.compareTo(left.score),
  );
  return results.take(limit).toList();
}
