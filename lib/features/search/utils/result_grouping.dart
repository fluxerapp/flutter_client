import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';

List<SearchResultGroup> buildSearchResultGroups(
  List<MessageSearchResultEntry> results,
) {
  final List<SearchResultGroup> groups = <SearchResultGroup>[];
  for (final MessageSearchResultEntry entry in results) {
    final String channelId = entry.message.channelId;
    if (groups.isEmpty || groups.last.channelId != channelId) {
      groups.add(
        SearchResultGroup(
          key: '$channelId-${entry.message.id}',
          channelId: channelId,
          entries: <MessageSearchResultEntry>[],
        ),
      );
    }
    groups.last.entries.add(entry);
  }
  return groups;
}

int countSearchResultChannels(List<SearchResultGroup> groups) =>
    groups.map((SearchResultGroup group) => group.channelId).toSet().length;

List<SearchResultRow> buildSearchResultRows(
  List<MessageSearchResultEntry> entries,
  ChannelCollapseContext context,
) {
  final List<SearchResultRow> rows = <SearchResultRow>[];
  ChannelStreamType? pendingType;
  String? pendingKey;
  List<MessageSearchResultEntry> pending = <MessageSearchResultEntry>[];
  void flush() {
    final ChannelStreamType? type = pendingType;
    final String? key = pendingKey;
    if (type != null && key != null && pending.isNotEmpty) {
      rows.add(
        SearchResultCollapsedRow(key: key, type: type, entries: pending),
      );
    }
    pendingType = null;
    pendingKey = null;
    pending = <MessageSearchResultEntry>[];
  }

  for (final MessageSearchResultEntry entry in entries) {
    final ChannelStreamType? type = context.collapsedTypeFor(entry.message);
    if (type == null) {
      flush();
      rows.add(SearchResultMessageRow(entry));
      continue;
    }
    if (type != pendingType) {
      flush();
      pendingType = type;
      pendingKey = entry.message.id;
    }
    pending.add(entry);
  }
  flush();
  return rows;
}
