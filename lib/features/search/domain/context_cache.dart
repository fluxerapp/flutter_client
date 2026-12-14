import 'package:fluxer_app/features/search/domain/context_snapshot.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';

class SearchContextCache {
  final Map<String, SearchContextSnapshot> _snapshots =
      <String, SearchContextSnapshot>{};

  SearchContextSnapshot? snapshotFor(String contextKey) =>
      _snapshots[contextKey];

  void storeState(String contextKey, SearchResultsState search) {
    if (!search.hasSearched && !search.isSearching) {
      _snapshots.remove(contextKey);
      return;
    }
    final SearchContextSnapshot? previous = _snapshots[contextKey];
    _snapshots[contextKey] = SearchContextSnapshot(
      state: search,
      scrollOffset:
          previous != null &&
              identical(previous.state.results, search.results) &&
              previous.state.query.page == search.query.page
          ? previous.scrollOffset
          : 0,
    );
  }

  void storeScrollOffset(String contextKey, double offset) {
    final SearchContextSnapshot? previous = _snapshots[contextKey];
    if (previous == null) {
      return;
    }
    _snapshots[contextKey] = SearchContextSnapshot(
      state: previous.state,
      scrollOffset: offset,
    );
  }
}
