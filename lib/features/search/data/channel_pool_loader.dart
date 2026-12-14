import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/features/search/domain/suggestion_mode.dart';
import 'package:fluxer_app/features/search/utils/channels.dart';
import 'package:fluxer_app/features/search/utils/suggestion_plans.dart';

typedef SearchPermissionReader =
    Future<Map<String, bool>> Function(
      String guildId,
      Iterable<String> channelIds,
    );

class SearchChannelPoolLoader {
  const SearchChannelPoolLoader(this.database);

  final db.FluxerDatabase database;

  Future<List<SearchChannelCandidate>> load({
    required SearchChannelSuggestionPlan plan,
    required bool hidePersonalInformation,
    required List<SearchChannelCandidate> currentPrivate,
    required List<SearchChannelCandidate> openPrivate,
    required String? currentGuildId,
    required List<Channel> currentGuildChannels,
    SearchPermissionReader? permissions,
  }) async {
    final Map<String, SearchChannelCandidate> candidates =
        <String, SearchChannelCandidate>{};
    if (!hidePersonalInformation) {
      switch (plan.dmMode) {
        case SearchDmSuggestionMode.none:
          break;
        case SearchDmSuggestionMode.current:
          for (final SearchChannelCandidate candidate in currentPrivate) {
            candidates[candidate.id] = candidate;
          }
        case SearchDmSuggestionMode.open:
        case SearchDmSuggestionMode.all:
          for (final SearchChannelCandidate candidate
              in <SearchChannelCandidate>[...openPrivate, ...currentPrivate]) {
            candidates[candidate.id] = candidate;
          }
      }
    }
    if (plan.guildMode == SearchGuildSuggestionMode.none) {
      return _named(candidates.values);
    }
    final Map<String, List<Channel>> byGuild = <String, List<Channel>>{};
    void add(Channel channel) {
      if (isSearchableGuildChannel(channel)) {
        byGuild.putIfAbsent(channel.guildId, () => <Channel>[]).add(channel);
      }
    }

    for (final Channel channel in currentGuildChannels) {
      add(channel);
    }
    try {
      final Set<String> joined = await database.threadDao.getJoinedThreadIds();
      final Set<String> seen = <String>{
        for (final Channel channel in currentGuildChannels) channel.id,
      };
      final List<db.Channel> rows =
          plan.guildMode == SearchGuildSuggestionMode.allGuilds
          ? await database.channelDao.getAllChannels(includeThreads: true)
          : currentGuildId == null
          ? const <db.Channel>[]
          : await database.threadDao.getThreadsForGuild(currentGuildId);
      for (final db.Channel row in rows) {
        final bool hiddenThread =
            isThreadChannelType(row.type) &&
            ((row.threadArchived ?? false) ||
                (row.type == ChannelType.privateThread.wireValue &&
                    !joined.contains(row.id)));
        if (!hiddenThread && seen.add(row.id)) {
          add(Channel.fromRow(row));
        }
      }
    } on Object {
      byGuild.removeWhere((String guildId, _) => guildId != currentGuildId);
    }
    for (final MapEntry<String, List<Channel>> entry in byGuild.entries) {
      final bool isCurrentGuild = entry.key == currentGuildId;
      final Map<String, bool> allowed = permissions == null
          ? const <String, bool>{}
          : await permissions(entry.key, <String>[
              for (final Channel channel in entry.value) channel.id,
            ]);
      for (final Channel channel in entry.value) {
        final bool? canSearch = permissions == null
            ? true
            : allowed[channel.id];
        if (canSearch ?? isCurrentGuild) {
          candidates.putIfAbsent(
            channel.id,
            () => guildSearchCandidate(channel),
          );
        }
      }
    }
    return _named(candidates.values);
  }

  List<SearchChannelCandidate> _named(
    Iterable<SearchChannelCandidate> candidates,
  ) => <SearchChannelCandidate>[
    for (final SearchChannelCandidate candidate in candidates)
      if (candidate.name.isNotEmpty) candidate,
  ];
}
