import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/quick_switcher/providers/recent_channel_visits_provider.dart';
import 'package:fluxer_app/features/search/data/channel_pool_loader.dart';
import 'package:fluxer_app/features/search/data/suggestion_loader.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/suggestion_mode.dart';
import 'package:fluxer_app/features/search/domain/user_candidate.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/host.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/utils/channel_permissions.dart';
import 'package:fluxer_app/features/search/utils/channels.dart';
import 'package:fluxer_app/features/search/utils/suggestion_plans.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

class HeaderSearchSources {
  HeaderSearchSources(this._ref, this._host, {required this.onChanged});

  static const Duration _kUserSearchDebounce = Duration(milliseconds: 300);

  final WidgetRef _ref;
  final HeaderSearchFieldHost _host;
  final void Function() onChanged;

  Timer? _userDebounce;
  int _userRequest = 0;
  String? _userQueryKey;
  List<SearchUserCandidate> users = const <SearchUserCandidate>[];
  String? _channelPoolKey;
  List<SearchChannelCandidate> _channelPool = const <SearchChannelCandidate>[];
  List<Channel> _guildThreads = const <Channel>[];

  MessageSearchScopeFilter get _scope =>
      _ref.read(channelHeaderSearchProvider).scope;

  SearchSuggestionLoader get loader => SearchSuggestionLoader(
    database: _ref.read(fluxerDatabaseProvider),
    memberSearch: () => _ref.read(guildMentionMemberSearchProvider),
    uniqueUsernames: _ref.read(uniqueUsernamesProvider),
  );

  SearchGuildSuggestionMode get _userMode =>
      searchUserSuggestionMode(_scope, currentGuildId: _host.guildId);

  void dispose() => _userDebounce?.cancel();

  void resetChannels() {
    _channelPoolKey = null;
    _channelPool = const <SearchChannelCandidate>[];
  }

  void invalidate() {
    _channelPoolKey = null;
    _userQueryKey = null;
  }

  Future<void> loadGuildThreads() async {
    final String? guildId = _host.guildId;
    if (guildId == null) {
      _guildThreads = const <Channel>[];
      return;
    }
    try {
      final List<Channel> threads = <Channel>[
        for (final row
            in await _ref
                .read(fluxerDatabaseProvider)
                .threadDao
                .getThreadsForGuild(guildId))
          if (row.threadArchived != true) Channel.fromRow(row),
      ];
      if (_host.mounted && _host.guildId == guildId) {
        _guildThreads = threads;
      }
    } on Object {
      return;
    }
  }

  void scheduleUsers(String query) {
    _userDebounce?.cancel();
    final String key = '${_scope.name}|$query';
    if (key == _userQueryKey) {
      return;
    }
    _userQueryKey = key;
    if (query.isEmpty || _userMode == SearchGuildSuggestionMode.none) {
      unawaited(_fetchUsers(query));
      return;
    }
    _userDebounce = Timer(_kUserSearchDebounce, () {
      unawaited(_fetchUsers(query));
    });
  }

  Future<void> _fetchUsers(String query) async {
    final int request = ++_userRequest;
    List<SearchUserCandidate> result;
    try {
      result = await loader.users(
        mode: _userMode,
        query: query,
        currentGuildId: _host.guildId,
        guildIds: <String>[
          for (final guild in _ref.read(guildListViewModelProvider).guilds)
            guild.id,
        ],
        privateUserIds: <String>[
          ?_ref.read(currentUserIdProvider),
          ...?currentDm?.remoteRecipientIds,
        ],
      );
    } on Object {
      result = const <SearchUserCandidate>[];
    }
    if (!_host.mounted || request != _userRequest) {
      return;
    }
    users = result;
    onChanged();
  }

  DmConversation? get currentDm {
    final DmConversation? dm = _host.dm;
    if (dm != null || _host.guildId != null) {
      return dm;
    }
    for (final DmConversation conversation
        in _ref.read(dmViewModelProvider).conversations) {
      if (conversation.id == _host.channelId) {
        return conversation;
      }
    }
    return null;
  }

  List<Channel> currentGuildChannels() => <Channel>[
    for (final ChannelCategory category
        in _ref.read(channelListViewModelProvider).categories)
      ...category.channels.where(isSearchableGuildChannel),
    ..._guildThreads,
  ];

  String? currentChannelName() {
    if (_host.guildId == null) {
      return null;
    }
    final String channelId = _host.channelId;
    return _ref.read(channelByIdProvider(channelId)).value?.name ??
        currentGuildChannels()
            .where((Channel channel) => channel.id == channelId)
            .firstOrNull
            ?.name;
  }

  SearchChannelCandidate _privateCandidate(
    DmConversation dm,
    FluxerLocalizations l10n,
  ) => privateSearchCandidate(
    dm,
    l10n: l10n,
    currentUserId: _ref.read(currentUserIdProvider),
    uniqueUsernames: _ref.read(uniqueUsernamesProvider),
  );

  List<SearchChannelCandidate> _openPrivate(FluxerLocalizations l10n) =>
      <SearchChannelCandidate>[
        for (final DmConversation dm
            in _ref.read(dmViewModelProvider).conversations)
          _privateCandidate(dm, l10n),
      ];

  Future<void> ensureChannelPool() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(_host.context);
    final MessageSearchScopeFilter scope = _scope;
    final bool hidePersonal = _ref
        .read(streamerModeProvider)
        .shouldHidePersonalInformation;
    final String key = '${scope.name}|$hidePersonal|${_host.channelId}';
    if (key == _channelPoolKey) {
      return;
    }
    _channelPoolKey = key;
    final DmConversation? dm = currentDm;
    final List<SearchChannelCandidate> pool =
        await SearchChannelPoolLoader(_ref.read(fluxerDatabaseProvider)).load(
          plan: searchChannelSuggestionPlan(
            scope,
            currentGuildId: _host.guildId,
          ),
          hidePersonalInformation: hidePersonal,
          currentPrivate: <SearchChannelCandidate>[
            if (dm != null) _privateCandidate(dm, l10n),
          ],
          openPrivate: _openPrivate(l10n),
          currentGuildId: _host.guildId,
          permissions: searchPermissionReader(_ref),
          currentGuildChannels: currentGuildChannels(),
        );
    if (!_host.mounted || key != _channelPoolKey) {
      return;
    }
    _channelPool = pool;
    onChanged();
  }

  List<SearchChannelCandidate> channelSuggestions(String term, int limit) =>
      rankSearchChannelCandidates(
        _channelPool,
        term,
        currentChannelId: _host.channelId,
        recentChannelIds: <String>[
          for (final visit in _ref.read(recentChannelVisitsProvider))
            visit.channelId,
        ],
        limit: limit,
      );

  String? resolveChannelName(String channelName) {
    final String target = channelName.toLowerCase();
    final List<({String id, String name})> channels = _host.guildId == null
        ? <({String id, String name})>[
            for (final SearchChannelCandidate candidate in _openPrivate(
              FluxerLocalizations.of(_host.context),
            ))
              (id: candidate.id, name: candidate.name),
          ]
        : <({String id, String name})>[
            for (final Channel channel in currentGuildChannels())
              (id: channel.id, name: channel.name),
          ];
    return channels
            .where(
              (({String id, String name}) c) => c.name.toLowerCase() == target,
            )
            .firstOrNull
            ?.id ??
        channels
            .where(
              (({String id, String name}) c) =>
                  c.name.toLowerCase().contains(target),
            )
            .firstOrNull
            ?.id;
  }
}
