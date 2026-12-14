import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/quick_switcher/providers/recent_channel_visits_provider.dart';
import 'package:fluxer_app/features/search/data/channel_pool_loader.dart';
import 'package:fluxer_app/features/search/domain/channel_candidate.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/status.dart';
import 'package:fluxer_app/features/search/utils/channel_permissions.dart';
import 'package:fluxer_app/features/search/utils/channels.dart';
import 'package:fluxer_app/features/search/utils/suggestion_plans.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchChannelSuggestions extends ConsumerStatefulWidget {
  const ChannelSearchChannelSuggestions({
    required this.query,
    required this.channelId,
    required this.guildId,
    required this.scope,
    required this.hidePersonalInformation,
    required this.onPick,
    super.key,
  });

  final String query;
  final String channelId;
  final String? guildId;
  final MessageSearchScopeFilter scope;
  final bool hidePersonalInformation;
  final ValueChanged<SearchToken> onPick;

  @override
  ConsumerState<ChannelSearchChannelSuggestions> createState() =>
      _ChannelSearchChannelSuggestionsState();
}

class _ChannelSearchChannelSuggestionsState
    extends ConsumerState<ChannelSearchChannelSuggestions> {
  static const int _kLimit = 12;

  String? _poolKey;
  List<SearchChannelCandidate>? _pool;

  @override
  void initState() {
    super.initState();
    _loadPoolIfNeeded();
  }

  @override
  void didUpdateWidget(ChannelSearchChannelSuggestions oldWidget) {
    super.didUpdateWidget(oldWidget);
    _loadPoolIfNeeded();
  }

  void _loadPoolIfNeeded() {
    final String key =
        '${widget.scope.name}|${widget.hidePersonalInformation}|'
        '${widget.channelId}';
    if (key == _poolKey) {
      return;
    }
    _poolKey = key;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_loadPool(key));
      }
    });
  }

  Future<void> _loadPool(String key) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? guildId = widget.guildId?.isEmpty ?? true
        ? null
        : widget.guildId;
    final String? currentUserId = ref.read(currentUserIdProvider);
    final bool uniqueUsernames = ref.read(uniqueUsernamesProvider);
    SearchChannelCandidate privateCandidate(DmConversation dm) =>
        privateSearchCandidate(
          dm,
          l10n: l10n,
          currentUserId: currentUserId,
          uniqueUsernames: uniqueUsernames,
        );
    final List<DmConversation> conversations = ref
        .read(dmViewModelProvider)
        .conversations;
    final List<SearchChannelCandidate> pool =
        await SearchChannelPoolLoader(ref.read(fluxerDatabaseProvider)).load(
          plan: searchChannelSuggestionPlan(
            widget.scope,
            currentGuildId: guildId,
          ),
          hidePersonalInformation: widget.hidePersonalInformation,
          currentPrivate: <SearchChannelCandidate>[
            for (final DmConversation dm in conversations)
              if (dm.id == widget.channelId) privateCandidate(dm),
          ],
          openPrivate: <SearchChannelCandidate>[
            for (final DmConversation dm in conversations) privateCandidate(dm),
          ],
          currentGuildId: guildId,
          permissions: searchPermissionReader(ref),
          currentGuildChannels: <Channel>[
            if (guildId != null)
              for (final ChannelCategory category
                  in ref.read(channelListViewModelProvider).categories)
                ...category.channels,
          ],
        );
    if (mounted && key == _poolKey) {
      setState(() => _pool = pool);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<SearchChannelCandidate>? pool = _pool;
    if (pool == null) {
      return const ChannelSearchSuggestionStatus();
    }
    final List<SearchChannelCandidate> channels = rankSearchChannelCandidates(
      pool,
      widget.query.trim(),
      currentChannelId: widget.channelId,
      recentChannelIds: <String>[
        for (final visit in ref.read(recentChannelVisitsProvider))
          visit.channelId,
      ],
      limit: _kLimit,
    );
    if (channels.isEmpty) {
      return ChannelSearchSuggestionStatus(
        message: FluxerLocalizations.of(
          context,
        ).channelDetailsSearchChannelsEmpty,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final SearchChannelCandidate channel in channels)
          ChannelSearchSuggestionRow(
            key: ValueKey<String>('search-channel-${channel.id}'),
            leading: ChannelIcon(
              type: channel.type,
              color: context.colors.textSecondary,
            ),
            title: channel.name,
            onTap: () => widget.onPick(
              SearchToken(
                kind: SearchTokenKind.channel,
                value: channel.id,
                label: channel.name,
              ),
            ),
          ),
      ],
    );
  }
}
