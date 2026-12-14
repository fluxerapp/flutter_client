import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';

sealed class SearchResultRow {
  const SearchResultRow();
}

final class SearchResultMessageRow extends SearchResultRow {
  const SearchResultMessageRow(this.entry);

  final MessageSearchResultEntry entry;
}

final class SearchResultCollapsedRow extends SearchResultRow {
  const SearchResultCollapsedRow({
    required this.key,
    required this.type,
    required this.entries,
  });

  final String key;
  final ChannelStreamType type;
  final List<MessageSearchResultEntry> entries;
}
