import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/search/data/suggestion_loader.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/utils/channels.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';

class ChannelSearchParseContextBuilder {
  ChannelSearchParseContextBuilder(
    this._ref, {
    required this.isGuild,
    required this.firstDayOfWeek,
  });

  final WidgetRef _ref;
  final bool isGuild;
  final int Function() firstDayOfWeek;
  Map<String, String> _typedUserIds = const <String, String>{};

  Future<void> resolveTypedUsers(
    String text, {
    required bool Function() isCurrent,
  }) async {
    final List<String> tags = searchUserFilterValues(text);
    final Map<String, String> resolved = tags.isEmpty
        ? const <String, String>{}
        : await SearchSuggestionLoader(
            database: _ref.read(fluxerDatabaseProvider),
            memberSearch: () => _ref.read(guildMentionMemberSearchProvider),
            uniqueUsernames: _ref.read(uniqueUsernamesProvider),
          ).resolveUserTags(tags);
    if (isCurrent()) {
      _typedUserIds = resolved;
    }
  }

  SearchParseContext build() => SearchParseContext(
    currentUserId: _ref.read(currentUserIdProvider),
    resolveChannelByName: _resolveChannelName,
    resolveUserByTag: (String tag) => _typedUserIds[tag],
    firstDayOfWeek: firstDayOfWeek(),
  );

  String? _resolveChannelName(String channelName) {
    if (!isGuild) {
      return null;
    }
    return resolveChannelIdByName(
      _ref.read(channelListViewModelProvider).categories,
      channelName,
    );
  }
}
