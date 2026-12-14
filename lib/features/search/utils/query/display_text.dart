import 'package:fluxer_app/features/search/domain/query_token.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';

List<SearchSegment> parseSearchDisplayText(String text) {
  final List<SearchSegment> segments = <SearchSegment>[];
  int position = 0;
  void addText(int end) {
    if (end > position) {
      segments.add(
        SearchSegment(
          type: SearchSegmentType.text,
          filterKey: '',
          display: text.substring(position, end),
        ),
      );
    }
  }

  for (final SearchQueryToken token in tokenizeSearchQuery(text).tokens) {
    addText(token.start);
    final String filterKey = token.exclude ? '-${token.key}' : token.key;
    final String value = unquoteSearchValue(token.value);
    segments.add(
      SearchSegment(
        type: _segmentType(filterKey),
        filterKey: filterKey,
        display: value,
        rawValue: value,
      ),
    );
    position = token.end;
  }
  addText(text.length);
  return segments;
}

SearchSegmentType _segmentType(String filterKey) {
  if (isUserFilterKey(filterKey)) {
    return SearchSegmentType.user;
  }
  if (isDateFilterKey(filterKey)) {
    return SearchSegmentType.date;
  }
  if (normalizeSearchFilterKey(filterKey) == 'in') {
    return SearchSegmentType.channel;
  }
  return SearchSegmentType.filter;
}
