import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_candidate_builder.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_default_input.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_result_converters.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_matcher.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';

List<QuickSwitcherResult> generateQuickSwitcherDefaultResults(
  QuickSwitcherDefaultInput input,
) {
  final List<QuickSwitcherResult> results = <QuickSwitcherResult>[];
  final Set<String> recentChannelIds = <String>{};
  for (final RecentChannelVisit visit in input.recentVisits) {
    if (input.excludedChannelIds.contains(visit.channelId)) {
      continue;
    }
    final QuickSwitcherResult? result = input.resolver.resultForChannelId(
      visit.channelId,
      viewContext: visit.guildId,
    );
    if (result == null) {
      continue;
    }
    results.add(result);
    recentChannelIds.add(visit.channelId);
    if (results.length >= kQuickSwitcherMaxRecentResults) {
      break;
    }
  }
  final List<QuickSwitcherUnreadChannel> unreadSorted =
      List<QuickSwitcherUnreadChannel>.from(input.unreadChannels)
        ..sort((QuickSwitcherUnreadChannel a, QuickSwitcherUnreadChannel b) {
          final int aTime =
              a.lastMessageTime?.millisecondsSinceEpoch ??
              (a.lastMessageId != null
                  ? dateTimeFromSnowflakeAsLocalOrNow(
                      a.lastMessageId!,
                    ).millisecondsSinceEpoch
                  : 0);
          final int bTime =
              b.lastMessageTime?.millisecondsSinceEpoch ??
              (b.lastMessageId != null
                  ? dateTimeFromSnowflakeAsLocalOrNow(
                      b.lastMessageId!,
                    ).millisecondsSinceEpoch
                  : 0);
          return bTime.compareTo(aTime);
        });
  int unreadCount = 0;
  for (final QuickSwitcherUnreadChannel unread in unreadSorted) {
    if (input.excludedChannelIds.contains(unread.channelId)) {
      continue;
    }
    if (recentChannelIds.contains(unread.channelId)) {
      continue;
    }
    final QuickSwitcherResult? result = input.resolver.resultForChannelId(
      unread.channelId,
      viewContext: unread.guildId,
    );
    if (result == null) {
      continue;
    }
    results.add(result);
    unreadCount++;
    if (unreadCount >= kQuickSwitcherMaxUnreadResults) {
      break;
    }
  }
  return results;
}

List<QuickSwitcherResult> generateQuickSwitcherQueryModeResults({
  required QuickSwitcherQueryMode queryMode,
  required String search,
  required QuickSwitcherCandidateSets sets,
  required FluxerLocalizations l10n,
  required List<Member> memberSearchResults,
  required String? currentUserId,
  required Set<String> excludedChannelIds,
  Map<String, String?> friendNicknameById = const <String, String?>{},
  String? communityName,
}) {
  List<QuickSwitcherCandidate> candidates;
  switch (queryMode) {
    case QuickSwitcherQueryMode.user:
      final bool communityOnly = communityName != null;
      candidates = mergeMemberSearchCandidates(
        baseCandidates: communityOnly
            ? sets.users
                  .where(
                    (QuickSwitcherUserCandidate user) =>
                        sets.guildMemberIds.contains(user.userId),
                  )
                  .toList()
            : sets.users,
        memberSearchResults: memberSearchResults,
        currentUserId: currentUserId,
        friendNicknameById: friendNicknameById,
      );
    case QuickSwitcherQueryMode.textChannel:
      candidates = <QuickSwitcherCandidate>[
        ...sets.textChannels,
        ...sets.threads,
      ];
    case QuickSwitcherQueryMode.voiceChannel:
      candidates = sets.voiceChannels;
    case QuickSwitcherQueryMode.guild:
      candidates = sets.guilds;
  }
  if (search.isEmpty &&
      (queryMode == QuickSwitcherQueryMode.textChannel ||
          queryMode == QuickSwitcherQueryMode.voiceChannel)) {
    candidates = candidates
        .where(
          (QuickSwitcherCandidate candidate) =>
              !excludedChannelIds.contains(candidate.id),
        )
        .toList();
  }
  final List<QuickSwitcherCandidate> matches = matchQuickSwitcherCandidates(
    candidates,
    search,
    kQuickSwitcherMaxQueryModeResults,
  );
  if (matches.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  final QuickSwitcherResultType headerType = quickSwitcherQueryModeToResultType(
    queryMode,
  )!;
  final QuickSwitcherHeaderResult header =
      queryMode == QuickSwitcherQueryMode.user
      ? QuickSwitcherHeaderResult(
          title: communityName == null
              ? l10n.quickSwitcherSearchingAllUsers
              : l10n.quickSwitcherSearchingCommunityUsers(communityName),
        )
      : createQuickSwitcherHeader('query-$queryMode', headerType, l10n);
  return <QuickSwitcherResult>[
    header,
    ...matches.map(
      (QuickSwitcherCandidate candidate) =>
          candidateToQuickSwitcherResult(candidate, l10n),
    ),
  ];
}

List<QuickSwitcherResult> generateQuickSwitcherGeneralResults({
  required String search,
  required QuickSwitcherCandidateSets sets,
  required FluxerLocalizations l10n,
}) {
  final List<
    ({
      QuickSwitcherResultType type,
      String headerId,
      List<QuickSwitcherCandidate> candidates,
    })
  >
  sections =
      <
        ({
          QuickSwitcherResultType type,
          String headerId,
          List<QuickSwitcherCandidate> candidates,
        })
      >[
        (
          type: QuickSwitcherResultType.user,
          headerId: 'people',
          candidates: sets.users,
        ),
        (
          type: QuickSwitcherResultType.groupDm,
          headerId: 'group-dm',
          candidates: sets.groupDms,
        ),
        (
          type: QuickSwitcherResultType.textChannel,
          headerId: 'text-channels',
          candidates: sets.textChannels,
        ),
        (
          type: QuickSwitcherResultType.thread,
          headerId: 'threads',
          candidates: sets.threads,
        ),
        (
          type: QuickSwitcherResultType.voiceChannel,
          headerId: 'voice-channels',
          candidates: sets.voiceChannels,
        ),
        (
          type: QuickSwitcherResultType.guild,
          headerId: 'guilds',
          candidates: sets.guilds,
        ),
        (
          type: QuickSwitcherResultType.settings,
          headerId: 'settings',
          candidates: <QuickSwitcherCandidate>[
            ...sets.virtualGuilds,
            ...sets.settings,
          ],
        ),
      ];
  final List<QuickSwitcherResult> results = <QuickSwitcherResult>[];
  for (final ({
        QuickSwitcherResultType type,
        String headerId,
        List<QuickSwitcherCandidate> candidates,
      })
      section
      in sections) {
    final List<QuickSwitcherCandidate> matches = matchQuickSwitcherCandidates(
      section.candidates,
      search,
      kQuickSwitcherMaxGeneralResults,
    );
    if (matches.isEmpty) {
      continue;
    }
    results
      ..add(
        createQuickSwitcherHeader(
          'section-${section.headerId}',
          section.type,
          l10n,
        ),
      )
      ..addAll(
        matches.map(
          (QuickSwitcherCandidate candidate) =>
              candidateToQuickSwitcherResult(candidate, l10n),
        ),
      );
  }
  return results;
}

List<QuickSwitcherResult> generateQuickSwitcherAccountResults({
  required String search,
  required List<StoredAccount> accounts,
  required FluxerLocalizations l10n,
}) {
  final String query = search.trim().toLowerCase();
  final bool showDomain = accountsSpanSeveralInstances(accounts);
  final List<QuickSwitcherAccountResult> matches = <QuickSwitcherAccountResult>[
    for (final StoredAccount account in accounts)
      if (account.matchesSearch(query))
        QuickSwitcherAccountResult(
          title: showDomain
              ? l10n.quickSwitcherAccountOnHost(
                  account.displayName,
                  account.instanceDomain,
                )
              : account.displayName,
          subtitle: account.isValid
              ? account.identifier
              : l10n.quickSwitcherAccountSessionExpired,
          account: account,
        ),
  ];
  if (matches.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  return <QuickSwitcherResult>[
    createQuickSwitcherHeader(
      'section-accounts',
      QuickSwitcherResultType.account,
      l10n,
    ),
    ...matches,
  ];
}
