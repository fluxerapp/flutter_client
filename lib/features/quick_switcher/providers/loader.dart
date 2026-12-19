import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/frecency_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_query.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/favorites/providers/channels_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/members/data/guild_mention_member_search.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/quick_switcher/data/candidate_builder.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_repository.dart';
import 'package:fluxer_app/features/quick_switcher/data/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/data/user_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/domain/build_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/domain/other_account_index.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_author.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/warm_data.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_providers.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const int _kGuildMemberLimit = 200;
const int _kMemberSearchLimit = 25;

final Provider<QuickSwitcherLoader> quickSwitcherLoaderProvider =
    Provider<QuickSwitcherLoader>(QuickSwitcherLoader.new);

class QuickSwitcherLoader {
  const QuickSwitcherLoader(this._ref);

  final Ref _ref;

  Guild? activeGuild() {
    final String? guildId = _ref.read(activeGuildIdProvider);
    if (guildId == null || guildId.isEmpty) {
      return null;
    }
    for (final Guild guild in _ref.read(guildListViewModelProvider).guilds) {
      if (guild.id == guildId) {
        return guild;
      }
    }
    return null;
  }

  Map<String, Guild> guildsById() => <String, Guild>{
    for (final Guild guild in _ref.read(guildListViewModelProvider).guilds)
      guild.id: guild,
  };

  Map<String, String?> friendNicknames() =>
      friendNicknamesById(_ref.read(dmViewModelProvider).friendsList);

  List<StoredAccount> otherAccounts() {
    final String? currentUserId = _ref.read(currentUserIdProvider);
    return _ref
        .read(switcherAccountsProvider)
        .where((StoredAccount account) => account.userId != currentUserId)
        .toList(growable: false);
  }

  Future<List<QuickSwitcherOtherAccountIndex>> indexOtherAccounts(
    FluxerLocalizations l10n,
  ) async {
    final AccountSessionsController? sessions = _ref.read(
      accountSessionsProvider,
    );
    if (sessions == null || !sessions.tabsEnabled) {
      return const <QuickSwitcherOtherAccountIndex>[];
    }
    final List<QuickSwitcherOtherAccountIndex?> indexes =
        await Future.wait(<Future<QuickSwitcherOtherAccountIndex?>>[
          for (final StoredAccount account in otherAccounts())
            if (sessions.sessionFor(account.userId)
                case final AccountSession session
                when session.loadState == AccountLoadState.ready)
              _indexAccount(account, session, l10n),
        ]);
    return indexes.nonNulls.toList(growable: false);
  }

  static Future<QuickSwitcherOtherAccountIndex?> _indexAccount(
    StoredAccount account,
    AccountSession session,
    FluxerLocalizations l10n,
  ) async {
    try {
      final (
        QuickSwitcherCandidateSets sets,
        DestinationSearchSources sources,
      ) = await session.container
          .read(quickSwitcherLoaderProvider)
          .searchIndex(l10n);
      return QuickSwitcherOtherAccountIndex(
        account: account,
        sets: sets,
        sources: sources,
      );
    } on Object catch (error) {
      talker.debug('[QuickSwitcher] Skipped another account: $error');
      return null;
    }
  }

  Future<(QuickSwitcherCandidateSets, DestinationSearchSources)> searchIndex(
    FluxerLocalizations l10n,
  ) async {
    final QuickSwitcherCandidateSets sets = await loadCandidateSets(
      l10n: l10n,
      guildChannels: await _ref
          .read(quickSwitcherRepositoryProvider)
          .getGuildChannels(),
    );
    return (
      sets,
      buildDestinationSearchSources(
        sets: sets,
        frecency: _ref.read(channelFrecencyProvider),
      ),
    );
  }

  Future<(QuickSwitcherCandidateSets, QuickSwitcherWarmData)?> warm(
    FluxerLocalizations l10n, {
    required bool Function() isOpen,
  }) async {
    final QuickSwitcherRepository repository = _ref.read(
      quickSwitcherRepositoryProvider,
    );
    final List<Channel> guildChannels = await repository.getGuildChannels();
    final QuickSwitcherCandidateSets sets = await loadCandidateSets(
      l10n: l10n,
      guildChannels: guildChannels,
    );
    if (!isOpen()) {
      return null;
    }
    final List<DmConversation> conversations = _ref
        .read(dmViewModelProvider)
        .conversations;
    final List<QuickSwitcherUnreadChannel> unreadChannels = await repository
        .getUnreadChannels(
          currentUserId: _ref.read(currentUserIdProvider),
          conversations: conversations,
        );
    if (!isOpen()) {
      return null;
    }
    final Map<String, Channel> guildChannelsById = <String, Channel>{
      for (final Channel channel in guildChannels) channel.id: channel,
    };
    final List<QuickSwitcherUserCandidate> recentAuthors =
        await loadRecentAuthors(sets, guildChannelsById: guildChannelsById);
    if (!isOpen()) {
      return null;
    }
    return (
      sets,
      QuickSwitcherWarmData(
        unreadChannels: unreadChannels,
        guildChannelsById: guildChannelsById,
        conversationsById: <String, DmConversation>{
          for (final DmConversation convo in conversations) convo.id: convo,
        },
        sources: buildDestinationSearchSources(
          sets: sets,
          frecency: _ref.read(channelFrecencyProvider),
        ),
        recentAuthors: recentAuthors,
      ),
    );
  }

  Future<QuickSwitcherCandidateSets> loadCandidateSets({
    required FluxerLocalizations l10n,
    required List<Channel> guildChannels,
  }) async {
    final dmState = _ref.read(dmViewModelProvider);
    final guilds = _ref.read(guildListViewModelProvider).guilds;
    final favorites = _ref.read(favoriteChannelsProvider).value ?? const [];
    final String? selectedGuildId = _ref.read(activeGuildIdProvider);
    List<Member> guildMembers = const <Member>[];
    if (selectedGuildId != null && selectedGuildId.isNotEmpty) {
      guildMembers = await _ref
          .read(memberRepositoryProvider)
          .getMembers(selectedGuildId, limit: _kGuildMemberLimit);
    }
    final bool isTouchPrimary = _ref.read(inputModalityProvider);
    final bool favoritesEnabled = _ref.read(favoritesEnabledProvider);
    final runtimeConfig = _ref.read(instanceRuntimeConfigProvider);
    return buildQuickSwitcherCandidateSets(
      QuickSwitcherBuildInput(
        l10n: l10n,
        currentUserId: _ref.read(currentUserIdProvider),
        conversations: dmState.conversations,
        friends: dmState.friendsList,
        guildChannels: guildChannels,
        guilds: guilds,
        guildMembers: guildMembers,
        hasFavorites: favorites.isNotEmpty,
        directMessagesDisabled: runtimeConfig.directMessagesDisabled,
        uniqueUsernames: _ref.read(uniqueUsernamesProvider),
        favoritesEnabled: favoritesEnabled,
        settingsSections: visibleUserSettingsSearchSections(
          showBilling: _ref.read(premiumBillingNavVisibleProvider),
          showGifts: _ref.read(premiumGiftBillingNavVisibleProvider),
          isTouchPrimary: isTouchPrimary,
          showFavorites: favoritesEnabled,
        ),
        isTouchPrimary: isTouchPrimary,
        productName: runtimeConfig.productName,
      ),
    );
  }

  Future<List<QuickSwitcherUserCandidate>> loadRecentAuthors(
    QuickSwitcherCandidateSets sets, {
    required Map<String, Channel> guildChannelsById,
  }) async {
    final String? channelId = _ref.read(activeChannelIdProvider);
    if (channelId == null || channelId.isEmpty) {
      return const <QuickSwitcherUserCandidate>[];
    }
    try {
      final List<RecentAuthor> authors = await _ref
          .read(quickSwitcherRepositoryProvider)
          .getRecentAuthors(
            channelId,
            currentUserId: _ref.read(currentUserIdProvider),
          );
      final String? guildId = guildChannelsById[channelId]?.guildId;
      final bool isGuildChannel = guildId != null && guildId.isNotEmpty;
      final Map<String, Member> members = isGuildChannel
          ? <String, Member>{
              for (final Member member
                  in await _ref
                      .read(memberRepositoryProvider)
                      .getCachedMembersByUserIds(guildId, <String>[
                        for (final RecentAuthor author in authors)
                          author.userId,
                      ]))
                member.id: member,
            }
          : const <String, Member>{};
      final Map<String, String?> nicknames = friendNicknames();
      return <QuickSwitcherUserCandidate>[
        for (final RecentAuthor author in authors)
          if (!isGuildChannel || members.containsKey(author.userId))
            ?recentAuthorCandidate(
              author,
              existing: sets.userById[author.userId],
              member: members[author.userId],
              friendNickname: nicknames[author.userId],
            ),
      ];
    } on Object {
      return const <QuickSwitcherUserCandidate>[];
    }
  }

  Future<List<Member>> searchMembers(String rawSearch) async {
    final String? guildId = _ref.read(activeGuildIdProvider);
    if (guildId == null || guildId.isEmpty) {
      return const <Member>[];
    }
    List<Member> results;
    try {
      final GuildMentionMemberSearch search = _ref.read(
        guildMentionMemberSearchProvider,
      );
      final ParsedMentionQuery parsed = parseMentionQuery(rawSearch);
      results = await search.searchCached(guildId: guildId, parsed: parsed);
      if (await search.shouldFetchFromGateway(guildId, rawSearch)) {
        results = (await search.fetchGatewayAndMerge(
          guildId: guildId,
          query: rawSearch,
          parsed: parsed,
        )).members;
      }
    } on Object {
      results = const <Member>[];
    }
    return results.take(_kMemberSearchLimit).toList();
  }
}
