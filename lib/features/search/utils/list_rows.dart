import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/list_row.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';
import 'package:fluxer_app/features/search/utils/result_grouping.dart';

List<SearchListRow> buildSearchListRows(
  List<MessageSearchResultEntry> results,
  ChannelCollapseContext collapse,
) {
  final List<SearchResultGroup> groups = buildSearchResultGroups(results);
  final bool showHeaders = countSearchResultChannels(groups) > 1;
  return <SearchListRow>[
    for (final SearchResultGroup group in groups) ...<SearchListRow>[
      if (showHeaders) SearchListHeader(group),
      for (final SearchResultRow row in buildSearchResultRows(
        group.entries,
        collapse,
      ))
        switch (row) {
          SearchResultMessageRow(:final MessageSearchResultEntry entry) =>
            SearchListEntry(entry),
          final SearchResultCollapsedRow collapsed => SearchListCollapsed(
            collapsed,
          ),
        },
    ],
  ];
}
