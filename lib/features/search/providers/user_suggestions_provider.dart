import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/dm/data/conversation_mapper.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/search/data/suggestion_loader.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/user_candidate.dart';
import 'package:fluxer_app/features/search/utils/suggestion_plans.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_suggestions_provider.g.dart';

const int _kUserSuggestionLimit = 12;

@riverpod
Future<List<SearchUserCandidate>> userSuggestions(
  Ref ref, {
  required String channelId,
  required String? guildId,
  required String query,
  required MessageSearchScopeFilter scope,
}) async {
  final String? currentGuildId = guildId?.isEmpty ?? true ? null : guildId;
  final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
  final String? currentUserId = ref.read(currentUserIdProvider);
  final db.DmChannel? dmRow = currentGuildId != null
      ? null
      : await database.dmChannelDao.getDmChannelById(channelId);
  final List<SearchUserCandidate> users =
      await SearchSuggestionLoader(
        database: database,
        memberSearch: () => ref.read(guildMentionMemberSearchProvider),
        uniqueUsernames: ref.read(uniqueUsernamesProvider),
      ).users(
        mode: searchUserSuggestionMode(scope, currentGuildId: currentGuildId),
        query: query,
        currentGuildId: currentGuildId,
        guildIds: <String>[
          for (final guild in ref.read(guildListViewModelProvider).guilds)
            guild.id,
        ],
        privateUserIds: <String>[
          ?currentUserId,
          if (dmRow != null)
            ...buildDmRemoteRecipientIds(
              parseDmChannelRecipientIds(dmRow.recipientIds),
              dmRow.recipientId,
              isGroup: isDmGroupType(dmRow.type),
            ),
        ],
      );
  return users.take(_kUserSuggestionLimit).toList();
}
