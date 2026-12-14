import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:fluxer_app/features/search/utils/query/display_text.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'header_provider.g.dart';

@Riverpod(keepAlive: true)
class ChannelHeaderSearch extends _$ChannelHeaderSearch {
  final Map<String, MessageSearchScopeFilter> _scopes =
      <String, MessageSearchScopeFilter>{};
  final Map<String, MessageSearchSortFilter> _sorts =
      <String, MessageSearchSortFilter>{};
  final Map<String, ChannelHeaderSearchState> _activeSearches =
      <String, ChannelHeaderSearchState>{};

  @override
  ChannelHeaderSearchState build() => const ChannelHeaderSearchState();

  void bindChannel({required String channelId, String? guildId}) {
    if (state.channelId == channelId && state.guildId == guildId) {
      return;
    }
    if (state.isActive) {
      _activeSearches[state.contextKey] = state;
    }
    final String contextKey = searchContextKey(
      channelId: channelId,
      guildId: guildId,
    );
    final ChannelHeaderSearchState? active = _activeSearches[contextKey];
    state = ChannelHeaderSearchState(
      channelId: channelId,
      guildId: guildId,
      isActive: active != null,
      displayText: active?.displayText ?? '',
      segments: active?.segments ?? const <SearchSegment>[],
      contentTypes:
          active?.contentTypes ?? const <MessageSearchContentFilter>{},
      authorId: active?.authorId ?? '',
      scope: _scopes[contextKey] ?? MessageSearchScopeFilter.current,
      sort: _sorts[contextKey] ?? MessageSearchSortFilter.newest,
      openRequest: state.openRequest,
    );
  }

  void updateDisplayText(String text) {
    state = state.copyWith(
      displayText: text,
      segments: parseSearchDisplayText(text),
    );
  }

  void setScope(MessageSearchScopeFilter scope) {
    _scopes[state.contextKey] = scope;
    state = state.copyWith(scope: scope);
  }

  void setSort(MessageSearchSortFilter sort) {
    _sorts[state.contextKey] = sort;
    state = state.copyWith(sort: sort);
  }

  void requestOpen({required String channelId, String? guildId}) {
    bindChannel(channelId: channelId, guildId: guildId);
    state = state.copyWith(openRequest: state.openRequest + 1);
  }

  void activateSearch({required String channelId, String? guildId}) {
    state = state.copyWith(
      isActive: true,
      channelId: channelId,
      guildId: guildId,
    );
  }

  void closeSearch() {
    _sorts.remove(state.contextKey);
    _activeSearches.remove(state.contextKey);
    state = ChannelHeaderSearchState(
      channelId: state.channelId,
      guildId: state.guildId,
      scope: state.scope,
      openRequest: state.openRequest,
    );
  }
}
