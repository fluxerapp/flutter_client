import 'package:fluxer_app/features/search/domain/results_state.dart';

class SearchContextSnapshot {
  const SearchContextSnapshot({required this.state, this.scrollOffset = 0});

  final SearchResultsState state;
  final double scrollOffset;
}
