import 'dart:math' as math;

import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/domain/filter_option.dart';
import 'package:fluxer_app/features/search/utils/filter_options.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';

class HeaderSearchSelection {
  SearchAutocompleteMode mode = SearchAutocompleteMode.none;
  SearchFilterOption? activeFilter;
  int position = -1;
  bool hasNavigated = false;
  bool suppressAutoOpen = false;

  bool get isOpen => mode != SearchAutocompleteMode.none;

  bool get showsKeyboardFocus => hasNavigated || mode.isValueMode;

  void setMode(SearchAutocompleteMode next, [SearchFilterOption? filter]) {
    final bool changed = next != mode || filter?.key != activeFilter?.key;
    mode = next;
    activeFilter = filter;
    if (changed) {
      position = next.isValueMode ? 0 : -1;
      hasNavigated = false;
    }
  }

  void resetNavigation() {
    position = -1;
    hasNavigated = false;
  }

  void moveTo(int next) {
    position = next;
    hasNavigated = true;
  }

  void resolve({
    required bool focused,
    required String word,
    required SearchFilterEligibility eligibility,
    required void Function(String query) onUserQuery,
    required void Function() onChannels,
  }) {
    if (!focused || suppressAutoOpen) {
      setMode(SearchAutocompleteMode.none);
      return;
    }
    final SearchFilterOption? filter = matchingSearchFilterOption(word);
    if (filter != null) {
      _resolveFilter(
        filter,
        word.substring(filter.syntaxLabel.length),
        eligibility: eligibility,
        onUserQuery: onUserQuery,
        onChannels: onChannels,
      );
      return;
    }
    if (word.isEmpty) {
      setMode(SearchAutocompleteMode.history);
      return;
    }
    if (hasPartialSearchFilterMatch(word)) {
      setMode(SearchAutocompleteMode.filters);
      return;
    }
    setMode(SearchAutocompleteMode.plaintext);
    onChannels();
    onUserQuery(word.trim());
  }

  void _resolveFilter(
    SearchFilterOption filter,
    String afterColon, {
    required SearchFilterEligibility eligibility,
    required void Function(String query) onUserQuery,
    required void Function() onChannels,
  }) {
    if (!isSearchFilterOptionEligible(filter, eligibility)) {
      setMode(SearchAutocompleteMode.none);
    } else if (isDateFilterKey(filter.key)) {
      setMode(SearchAutocompleteMode.dates, filter);
    } else if (filter.values != null && afterColon.isEmpty) {
      setMode(SearchAutocompleteMode.filterValues, filter);
    } else if (isUserFilterKey(filter.key)) {
      setMode(SearchAutocompleteMode.users, filter);
      onUserQuery(afterColon.trim());
    } else if (filter.baseKey == 'in') {
      setMode(SearchAutocompleteMode.channels, filter);
      onChannels();
    } else if (filter.values != null) {
      setMode(SearchAutocompleteMode.filterValues, filter);
    } else {
      setMode(SearchAutocompleteMode.none);
    }
  }

  String activeFilterTerm(String word) {
    final SearchFilterOption? filter = activeFilter;
    if (filter == null || word.length < filter.syntaxLabel.length) {
      return '';
    }
    return word.substring(filter.syntaxLabel.length);
  }

  int selectedIndex(List<int> selectable) {
    if (position < 0 || selectable.isEmpty) {
      return -1;
    }
    return selectable[math.min(position, selectable.length - 1)];
  }

  int highlightedIndex(List<int> selectable) =>
      showsKeyboardFocus ? selectedIndex(selectable) : -1;
}
