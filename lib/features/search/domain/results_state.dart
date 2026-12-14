import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';

class SearchResultsState {
  const SearchResultsState({
    required this.query,
    this.results = const <MessageSearchResultEntry>[],
    this.total = 0,
    this.hitsPerPage = kMessageSearchPageSize,
    this.hasMore = false,
    this.isSearching = false,
    this.isLoadingMore = false,
    this.indexing = false,
    this.hasSearched = false,
    this.unsearchableQuery = '',
    this.failure,
  });

  final MessageSearchQuery query;
  final List<MessageSearchResultEntry> results;
  final int total;
  final int hitsPerPage;
  final bool hasMore;
  final bool isSearching;
  final bool isLoadingMore;
  final bool indexing;
  final bool hasSearched;
  final String unsearchableQuery;
  final SearchFailure? failure;

  bool get hasFailure => failure != null;

  bool get isUnsearchable => unsearchableQuery.isNotEmpty;

  int get totalPages => messageSearchPageCount(total, hitsPerPage).totalPages;

  bool get isPageCapped => messageSearchPageCount(total, hitsPerPage).capped;

  bool get reachedPageCap =>
      isPageCapped && query.page >= totalPages && !hasMore;

  SearchResultsState copyWith({
    MessageSearchQuery? query,
    List<MessageSearchResultEntry>? results,
    int? total,
    int? hitsPerPage,
    bool? hasMore,
    bool? isSearching,
    bool? isLoadingMore,
    bool? indexing,
    bool? hasSearched,
    String? unsearchableQuery,
    Object? failure = _unset,
  }) {
    return SearchResultsState(
      query: query ?? this.query,
      results: results ?? this.results,
      total: total ?? this.total,
      hitsPerPage: hitsPerPage ?? this.hitsPerPage,
      hasMore: hasMore ?? this.hasMore,
      isSearching: isSearching ?? this.isSearching,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      indexing: indexing ?? this.indexing,
      hasSearched: hasSearched ?? this.hasSearched,
      unsearchableQuery: unsearchableQuery ?? this.unsearchableQuery,
      failure: failure == _unset ? this.failure : failure as SearchFailure?,
    );
  }
}

const Object _unset = Object();
