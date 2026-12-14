import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';

SearchToken? resolveTypedSearchFilter(SearchActiveFilter active) {
  final String query = active.query.trim();
  switch (active.kind) {
    case SearchTokenKind.has:
      final MessageSearchContentFilter? filter =
          MessageSearchContentFilter.fromHasValue(query);
      return filter == null ? null : SearchToken.has(filter);
    case SearchTokenKind.pinned:
    case SearchTokenKind.authorType:
      final List<String> values = searchValueSuggestions(active.kind, query);
      return values.length == 1
          ? SearchToken(kind: active.kind, value: values.single)
          : null;
    case SearchTokenKind.before:
    case SearchTokenKind.during:
    case SearchTokenKind.after:
      final DateTime? date = parseSearchDate(query);
      return date == null
          ? null
          : SearchToken(kind: active.kind, value: formatSearchDate(date));
    case SearchTokenKind.from:
    case SearchTokenKind.mentions:
    case SearchTokenKind.channel:
      return null;
  }
}
