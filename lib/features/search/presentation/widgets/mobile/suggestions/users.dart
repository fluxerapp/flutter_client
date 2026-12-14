import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/domain/user_candidate.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/status.dart';
import 'package:fluxer_app/features/search/providers/user_suggestions_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchUserSuggestions extends ConsumerStatefulWidget {
  const ChannelSearchUserSuggestions({
    required this.kind,
    required this.query,
    required this.channelId,
    required this.guildId,
    required this.scope,
    required this.onPick,
    super.key,
  });

  final SearchTokenKind kind;
  final String query;
  final String channelId;
  final String? guildId;
  final MessageSearchScopeFilter scope;
  final ValueChanged<SearchToken> onPick;

  @override
  ConsumerState<ChannelSearchUserSuggestions> createState() =>
      _ChannelSearchUserSuggestionsState();
}

class _ChannelSearchUserSuggestionsState
    extends ConsumerState<ChannelSearchUserSuggestions> {
  static const Duration _kDebounce = Duration(milliseconds: 150);
  static const double _kAvatarSize = 32;

  Timer? _debounce;
  late String _query = widget.query.trim();

  @override
  void didUpdateWidget(ChannelSearchUserSuggestions oldWidget) {
    super.didUpdateWidget(oldWidget);
    final String next = widget.query.trim();
    if (oldWidget.kind != widget.kind) {
      _debounce?.cancel();
      _query = next;
      return;
    }
    if (next == _query) {
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(_kDebounce, () {
      if (mounted) {
        setState(() => _query = next);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool settling = _query != widget.query.trim();
    final AsyncValue<List<SearchUserCandidate>> users = ref.watch(
      userSuggestionsProvider(
        channelId: widget.channelId,
        guildId: widget.guildId,
        query: _query,
        scope: widget.scope,
      ),
    );
    final List<SearchUserCandidate>? list = users.value;
    if (list == null || (list.isEmpty && (settling || users.isLoading))) {
      return const ChannelSearchSuggestionStatus();
    }
    if (list.isEmpty) {
      return ChannelSearchSuggestionStatus(
        message: FluxerLocalizations.of(context).channelDetailsSearchUsersEmpty,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final SearchUserCandidate user in list)
          ChannelSearchSuggestionRow(
            key: ValueKey<String>('search-user-${user.id}'),
            leading: FluxerAvatar.user(
              imageUrl: FluxerMediaUrl.userAvatar(
                userId: user.id,
                hash: user.avatar,
              ),
              fallbackText: user.displayName,
              avatarColor: user.avatarColor,
              size: _kAvatarSize,
              showStatus: false,
              userId: user.id,
            ),
            title: user.displayName,
            subtitle: user.tag,
            onTap: () => widget.onPick(
              SearchToken(
                kind: widget.kind,
                value: user.id,
                label: user.displayName,
              ),
            ),
          ),
      ],
    );
  }
}
