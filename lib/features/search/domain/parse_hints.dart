import 'package:fluxer_app/features/search/domain/segment.dart';

class SearchParseHints {
  const SearchParseHints({
    this.usersByTag = const <String, String>{},
    this.channelsByName = const <String, String>{},
  });

  factory SearchParseHints.fromSegments(
    List<SearchSegment> segments, {
    Map<String, String> usersByTag = const <String, String>{},
    Map<String, String> channelsByName = const <String, String>{},
  }) {
    final Map<String, String> mergedUsers = Map<String, String>.from(
      usersByTag,
    );
    final Map<String, String> mergedChannels = Map<String, String>.from(
      channelsByName,
    );
    for (final SearchSegment segment in segments) {
      final String? id = segment.id;
      if (id == null || segment.display.isEmpty) {
        continue;
      }
      if (segment.type == SearchSegmentType.user) {
        mergedUsers[segment.display] = id;
      } else if (segment.type == SearchSegmentType.channel) {
        mergedChannels[segment.display] = id;
      }
    }
    return SearchParseHints(
      usersByTag: mergedUsers,
      channelsByName: mergedChannels,
    );
  }

  final Map<String, String> usersByTag;
  final Map<String, String> channelsByName;
}
