enum SearchSegmentType { text, filter, user, channel, date }

class SearchSegment {
  const SearchSegment({
    required this.type,
    required this.filterKey,
    required this.display,
    this.id,
    this.rawValue,
  });

  final SearchSegmentType type;
  final String filterKey;
  final String display;
  final String? id;
  final String? rawValue;
}
