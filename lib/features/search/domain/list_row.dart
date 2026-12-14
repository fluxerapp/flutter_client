import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';

sealed class SearchListRow {
  const SearchListRow();
}

final class SearchListHeader extends SearchListRow {
  const SearchListHeader(this.group);

  final SearchResultGroup group;
}

final class SearchListEntry extends SearchListRow {
  const SearchListEntry(this.entry);

  final MessageSearchResultEntry entry;
}

final class SearchListCollapsed extends SearchListRow {
  const SearchListCollapsed(this.collapsed);

  final SearchResultCollapsedRow collapsed;
}
