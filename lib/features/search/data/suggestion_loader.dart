import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/chat/utils/composer/mention_query.dart';
import 'package:fluxer_app/features/members/data/guild_mention_member_search.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/search/domain/suggestion_mode.dart';
import 'package:fluxer_app/features/search/domain/user_candidate.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';

class SearchSuggestionLoader {
  const SearchSuggestionLoader({
    required this.database,
    required this.memberSearch,
    required this.uniqueUsernames,
  });

  static const int _kMaxResults = 25;

  final db.FluxerDatabase database;
  final GuildMentionMemberSearch Function() memberSearch;
  final bool uniqueUsernames;

  String formatTag(String username, String discriminator, {bool bot = false}) =>
      formatUserTag(
        username,
        discriminator,
        uniqueUsernames: uniqueUsernames,
        bot: bot,
      );

  Future<List<SearchUserCandidate>> users({
    required SearchGuildSuggestionMode mode,
    required String query,
    required String? currentGuildId,
    required Iterable<String> guildIds,
    required Iterable<String> privateUserIds,
    bool fetchRemote = true,
  }) async {
    final String term = query.trim();
    switch (mode) {
      case SearchGuildSuggestionMode.none:
        return await _privateUsers(privateUserIds, term);
      case SearchGuildSuggestionMode.currentGuild:
        if (currentGuildId == null || term.isEmpty) {
          return const <SearchUserCandidate>[];
        }
        return await _guildUsers(
          currentGuildId,
          term,
          fetchRemote: fetchRemote,
        );
      case SearchGuildSuggestionMode.allGuilds:
        return await _allGuildUsers(
          term,
          currentGuildId: currentGuildId,
          guildIds: guildIds,
          privateUserIds: privateUserIds,
          fetchRemote: fetchRemote,
        );
    }
  }

  Future<List<SearchUserCandidate>> _privateUsers(
    Iterable<String> userIds,
    String term,
  ) async {
    final List<db.User> rows = await database.userDao.getUsersByIds(
      userIds.toSet().toList(),
    );
    final List<SearchUserCandidate> candidates = <SearchUserCandidate>[
      for (final db.User row in rows) _fromUserRow(row),
    ];
    for (final SearchUserCandidate user in candidates) {
      if (user.id == term) {
        return <SearchUserCandidate>[user];
      }
    }
    return rankSearchSuggestions(
      candidates,
      term,
      (SearchUserCandidate user) => <String>[user.username, user.tag],
    ).take(_kMaxResults).toList();
  }

  Future<List<SearchUserCandidate>> _guildUsers(
    String guildId,
    String term, {
    required bool fetchRemote,
  }) async {
    final ParsedMentionQuery parsed = parseMentionQuery(term);
    final List<Member> members = term.isEmpty || !fetchRemote
        ? await memberSearch().searchCached(guildId: guildId, parsed: parsed)
        : (await memberSearch().searchCachedThenGateway(
            guildId: guildId,
            query: term,
            parsed: parsed,
          )).members;
    return await _fromMembers(members);
  }

  Future<List<SearchUserCandidate>> _allGuildUsers(
    String term, {
    required String? currentGuildId,
    required Iterable<String> guildIds,
    required Iterable<String> privateUserIds,
    required bool fetchRemote,
  }) async {
    if (term.isEmpty) {
      return const <SearchUserCandidate>[];
    }
    final ParsedMentionQuery parsed = parseMentionQuery(term);
    final Map<String, (Member, int, int)> ranked =
        <String, (Member, int, int)>{};
    final Set<String> privateIds = privateUserIds.toSet();
    int order = 0;
    Future<void> collect(String guildId, {required bool remote}) async {
      final List<Member> members = remote
          ? (await memberSearch().searchCachedThenGateway(
              guildId: guildId,
              query: term,
              parsed: parsed,
            )).members
          : await memberSearch().searchCached(guildId: guildId, parsed: parsed);
      for (final Member member in members) {
        if (ranked.containsKey(member.id)) {
          continue;
        }
        final int boost = privateIds.contains(member.id)
            ? 3
            : guildId == currentGuildId
            ? 2
            : 1;
        ranked[member.id] = (member, boost, order++);
      }
    }

    if (currentGuildId != null) {
      await collect(currentGuildId, remote: fetchRemote);
    }
    for (final String guildId in guildIds) {
      if (guildId != currentGuildId) {
        await collect(guildId, remote: false);
      }
    }
    final List<(Member, int, int)> sorted = ranked.values.toList()
      ..sort(((Member, int, int) a, (Member, int, int) b) {
        final int byBoost = b.$2.compareTo(a.$2);
        return byBoost != 0 ? byBoost : a.$3.compareTo(b.$3);
      });
    return await _fromMembers(<Member>[
      for (final (Member member, _, _) in sorted.take(_kMaxResults)) member,
    ]);
  }

  Future<List<SearchUserCandidate>> _fromMembers(List<Member> members) async {
    final List<Member> limited = members.take(_kMaxResults).toList();
    final List<db.User> rows = await database.userDao.getUsersByIds(<String>[
      for (final Member member in limited) member.id,
    ]);
    final Map<String, db.User> usersById = <String, db.User>{
      for (final db.User row in rows) row.id: row,
    };
    return <SearchUserCandidate>[
      for (final Member member in limited)
        SearchUserCandidate(
          id: member.id,
          username: member.username,
          tag: formatTag(
            member.username,
            usersById[member.id]?.discriminator ?? '0',
            bot: usersById[member.id]?.bot ?? false,
          ),
          displayName: memberDisplayLabel(member),
          avatar: member.avatar,
          avatarColor: member.avatarColor,
        ),
    ];
  }

  SearchUserCandidate _fromUserRow(db.User row) => SearchUserCandidate(
    id: row.id,
    username: row.username,
    tag: formatTag(row.username, row.discriminator, bot: row.bot),
    displayName: row.globalName ?? row.username,
    avatar: row.avatar,
    avatarColor: row.avatarColor,
  );

  Future<Map<String, String>> resolveUserTags(Iterable<String> tags) async {
    final Map<String, String> bareNames = <String, String>{
      for (final String tag in tags)
        if (tag.trim().isNotEmpty)
          tag.trim(): tag.trim().split('#').first.toLowerCase(),
    };
    if (bareNames.isEmpty) {
      return const <String, String>{};
    }
    final List<db.User> rows =
        await (database.select(database.users)..where(
              (db.$UsersTable users) =>
                  users.username.lower().isIn(bareNames.values.toSet()),
            ))
            .get();
    final Map<String, String> resolved = <String, String>{};
    for (final MapEntry<String, String> entry in bareNames.entries) {
      for (final db.User row in rows) {
        if (_matchesTag(row, entry.key)) {
          resolved[entry.key] = row.id;
          break;
        }
      }
    }
    return resolved;
  }

  bool _matchesTag(db.User row, String tag) {
    if ('${row.username}#${row.discriminator}' == tag ||
        formatTag(row.username, row.discriminator, bot: row.bot) == tag) {
      return true;
    }
    return !shouldShowDiscriminator(
          row.discriminator,
          uniqueUsernames: uniqueUsernames,
          bot: row.bot,
        ) &&
        row.username.toLowerCase() == tag.toLowerCase();
  }
}
