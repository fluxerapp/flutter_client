import 'dart:async';
import 'dart:math' as math;

import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/search/data/mature_content.dart';
import 'package:fluxer_app/features/search/domain/context_cache.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/providers/context_cache_provider.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'results_provider.g.dart';

typedef _SearchResult = ({MessageSearchQuery query, MessageSearchPage page});

@riverpod
class SearchResults extends _$SearchResults {
  Timer? _indexingPoll;
  int _indexingPollCount = 0;
  int _generation = 0;

  String get _contextKey =>
      searchContextKey(channelId: channelId, guildId: guildId);

  @override
  SearchResultsState build(String channelId, String? guildId) {
    ref.onDispose(_stopIndexingPoll);
    final SearchContextCache cache = ref.read(searchContextCacheProvider);
    listenSelf(
      (SearchResultsState? previous, SearchResultsState next) =>
          cache.storeState(_contextKey, next),
    );
    final SearchResultsState? cached = cache.snapshotFor(_contextKey)?.state;
    if (cached == null) {
      return SearchResultsState(
        query: MessageSearchQuery(channelId: channelId, guildId: guildId),
      );
    }
    final SearchResultsState restored = cached.copyWith(
      query: cached.query.copyWith(channelId: channelId, guildId: guildId),
      isLoadingMore: false,
    );
    if (restored.isSearching || restored.indexing) {
      unawaited(
        Future<void>.microtask(() {
          if (ref.mounted) {
            unawaited(search(query: restored.query));
          }
        }),
      );
    }
    return restored;
  }

  Future<void> search({MessageSearchQuery? query, String? rawQuery}) async {
    final MessageSearchQuery nextQuery =
        query ??
        MessageSearchQuery.build(
          channelId: channelId,
          guildId: guildId,
          rawQuery: rawQuery ?? state.query.rawQuery,
          uiScope: state.query.uiScope,
          uiSort: state.query.uiSort,
        );
    final int generation = ++_generation;
    _stopIndexingPoll();
    if (!nextQuery.hasSearchTerms) {
      final String raw = nextQuery.rawQuery.trim();
      state = SearchResultsState(
        query: nextQuery,
        hasSearched: raw.isNotEmpty,
        unsearchableQuery: raw,
      );
      return;
    }

    state = state.copyWith(
      query: nextQuery,
      isSearching: true,
      isLoadingMore: false,
      hasSearched: true,
      indexing: false,
      unsearchableQuery: '',
      failure: null,
    );
    await _fetchPage(nextQuery, generation);
  }

  Future<void> goToPage(int page) async {
    final MessageSearchQuery currentQuery = state.query;
    if (!currentQuery.hasSearchTerms ||
        page < 1 ||
        page > kMessageSearchMaxPage ||
        page == currentQuery.page) {
      return;
    }
    final int generation = ++_generation;
    _stopIndexingPoll();
    final MessageSearchQuery nextQuery = currentQuery.copyWith(page: page);
    state = state.copyWith(
      query: nextQuery,
      isSearching: true,
      isLoadingMore: false,
      failure: null,
    );
    await _fetchPage(nextQuery, generation);
  }

  void removeResult(String messageId) {
    final List<MessageSearchResultEntry> results = <MessageSearchResultEntry>[
      for (final MessageSearchResultEntry entry in state.results)
        if (entry.message.id != messageId) entry,
    ];
    if (results.length == state.results.length) {
      return;
    }
    state = state.copyWith(
      results: results,
      total: state.total > 0 ? state.total - 1 : 0,
    );
  }

  Future<void> loadMore() async {
    if (state.isSearching ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.results.isEmpty) {
      return;
    }
    final MessageSearchQuery currentQuery = state.query;
    if (currentQuery.page >= kMessageSearchMaxPage) {
      return;
    }
    final MessageSearchQuery nextQuery = currentQuery.copyWith(
      page: currentQuery.page + 1,
    );
    final int generation = _generation;
    state = state.copyWith(isLoadingMore: true, failure: null);
    await _fetch(
      nextQuery,
      isCurrent: () => generation == _generation,
      onPage: (_SearchResult result) => _setSearchPage(
        result.query,
        result.page,
        results: <MessageSearchResultEntry>[
          ...state.results,
          ...result.page.results,
        ],
      ),
      onError: (Exception error) => state = state.copyWith(
        isLoadingMore: false,
        failure: SearchFailure.from(error, kind: SearchFailureKind.loadMore),
      ),
    );
  }

  Future<void> _fetchPage(MessageSearchQuery query, int generation) => _fetch(
    query,
    isCurrent: () => generation == _generation,
    onPage: (_SearchResult result) => _setSearchPage(result.query, result.page),
    onError: (Exception error) => state = state.copyWith(
      isSearching: false,
      failure: SearchFailure.from(error),
    ),
  );

  Future<void> _fetch(
    MessageSearchQuery query, {
    required bool Function() isCurrent,
    required void Function(_SearchResult result) onPage,
    required void Function(Exception error) onError,
  }) async {
    try {
      final _SearchResult? result = await _executeSearch(query);
      if (ref.mounted && result != null && isCurrent()) {
        onPage(result);
      }
    } on Exception catch (error) {
      if (ref.mounted && isCurrent()) {
        onError(error);
      }
    }
  }

  void _setSearchPage(
    MessageSearchQuery query,
    MessageSearchPage page, {
    List<MessageSearchResultEntry>? results,
  }) {
    state = state.copyWith(
      query: query,
      results: results ?? page.results,
      total: page.total,
      hitsPerPage: page.hitsPerPage,
      hasMore: page.hasMore,
      isSearching: false,
      isLoadingMore: false,
      indexing: page.indexing,
      failure: null,
    );
    if (page.indexing) {
      _scheduleIndexingPoll(query);
    } else {
      _stopIndexingPoll();
    }
  }

  void _scheduleIndexingPoll(MessageSearchQuery query) {
    _indexingPoll?.cancel();
    _indexingPoll = Timer(
      searchIndexingPollInterval(_indexingPollCount),
      () => unawaited(_pollIndexing(query)),
    );
    _indexingPollCount++;
  }

  void _stopIndexingPoll() {
    _indexingPoll?.cancel();
    _indexingPoll = null;
    _indexingPollCount = 0;
  }

  Future<void> _pollIndexing(MessageSearchQuery query) async {
    _indexingPoll = null;
    if (!ref.mounted || !identical(state.query, query)) {
      return;
    }
    await _fetch(
      query,
      isCurrent: () => identical(state.query, query),
      onPage: (_SearchResult result) =>
          _setSearchPage(result.query, result.page),
      onError: (Exception error) {
        _stopIndexingPoll();
        state = state.copyWith(
          indexing: false,
          failure: SearchFailure.from(error),
        );
      },
    );
  }

  Future<_SearchResult?> _executeSearch(MessageSearchQuery query) async {
    final bool shouldShowGate = await ref.read(
      shouldShowMatureContentGateProvider(channelId).future,
    );
    if (!ref.mounted) {
      return null;
    }
    if (shouldShowGate) {
      return (
        query: query,
        page: MessageSearchPage(
          results: const <MessageSearchResultEntry>[],
          total: 0,
          page: query.page,
          hitsPerPage: kMessageSearchPageSize,
          indexing: false,
        ),
      );
    }

    final bool matureAllowed =
        ref.read(sensitiveContentProvider).access == MatureAccess.allowed;
    final bool includeNsfw =
        matureAllowed &&
        await shouldIncludeNsfwInSearch(
          ref.read(fluxerDatabaseProvider),
          query,
          channelId: channelId,
          guildId: guildId,
        );
    if (!ref.mounted) {
      return null;
    }
    final MessageSearchQuery prepared = applyMatureContentToSearchQuery(
      query,
      matureAllowed: matureAllowed,
      includeNsfw: includeNsfw,
    );
    final MessageSearchPage page = await ref
        .read(messageSearchRepositoryProvider)
        .searchMessages(prepared);
    if (!ref.mounted) {
      return null;
    }
    return (query: prepared, page: page);
  }
}

Duration searchIndexingPollInterval(int pollCount) {
  final double millis =
      1500 * math.pow(1.25, math.max(0, pollCount)).toDouble();
  return Duration(milliseconds: math.min(millis, 5000).round());
}
