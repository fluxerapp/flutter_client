import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';

class ChannelHeaderSearchState {
  const ChannelHeaderSearchState({
    this.isActive = false,
    this.displayText = '',
    this.segments = const <SearchSegment>[],
    this.scope = MessageSearchScopeFilter.current,
    this.sort = MessageSearchSortFilter.newest,
    this.contentTypes = const <MessageSearchContentFilter>{},
    this.authorId = '',
    this.channelId = '',
    this.guildId,
    this.openRequest = 0,
  });

  final bool isActive;
  final String displayText;
  final List<SearchSegment> segments;
  final MessageSearchScopeFilter scope;
  final MessageSearchSortFilter sort;
  final Set<MessageSearchContentFilter> contentTypes;
  final String authorId;
  final String channelId;
  final String? guildId;
  final int openRequest;

  String get contextKey =>
      searchContextKey(channelId: channelId, guildId: guildId);

  ChannelHeaderSearchState copyWith({
    bool? isActive,
    String? displayText,
    List<SearchSegment>? segments,
    MessageSearchScopeFilter? scope,
    MessageSearchSortFilter? sort,
    Set<MessageSearchContentFilter>? contentTypes,
    String? authorId,
    String? channelId,
    Object? guildId = _unset,
    int? openRequest,
  }) {
    return ChannelHeaderSearchState(
      isActive: isActive ?? this.isActive,
      displayText: displayText ?? this.displayText,
      segments: segments ?? this.segments,
      scope: scope ?? this.scope,
      sort: sort ?? this.sort,
      contentTypes: contentTypes ?? this.contentTypes,
      authorId: authorId ?? this.authorId,
      channelId: channelId ?? this.channelId,
      guildId: guildId == _unset ? this.guildId : guildId as String?,
      openRequest: openRequest ?? this.openRequest,
    );
  }
}

const Object _unset = Object();
