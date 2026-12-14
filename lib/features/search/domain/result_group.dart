import 'package:fluxer_app/features/search/domain/result_entry.dart';

class SearchResultGroup {
  const SearchResultGroup({
    required this.key,
    required this.channelId,
    required this.entries,
  });

  final String key;
  final String channelId;
  final List<MessageSearchResultEntry> entries;
}
