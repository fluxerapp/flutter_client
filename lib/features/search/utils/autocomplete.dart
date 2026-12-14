import 'package:flutter/services.dart';
import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';

const List<SearchTokenKind> kSearchMenuFilters = <SearchTokenKind>[
  SearchTokenKind.from,
  SearchTokenKind.mentions,
  SearchTokenKind.has,
  SearchTokenKind.channel,
  SearchTokenKind.during,
  SearchTokenKind.before,
  SearchTokenKind.after,
  SearchTokenKind.pinned,
  SearchTokenKind.authorType,
];

bool _channelFilterAllowed({
  required bool isGuildChannel,
  required bool hidePersonalInformation,
}) => isGuildChannel || !hidePersonalInformation;

List<SearchTokenKind> searchMenuFilters({
  required bool isGuildChannel,
  bool hidePersonalInformation = false,
}) => kSearchMenuFilters
    .where(
      (SearchTokenKind kind) =>
          kind != SearchTokenKind.channel ||
          _channelFilterAllowed(
            isGuildChannel: isGuildChannel,
            hidePersonalInformation: hidePersonalInformation,
          ),
    )
    .toList();

SearchActiveFilter? searchActiveFilter(
  TextEditingValue value, {
  required bool isGuildChannel,
  bool hidePersonalInformation = false,
}) {
  final String text = value.text;
  final int cursor = _cursorOf(value);
  final int start = text.lastIndexOf(' ', cursor == 0 ? 0 : cursor - 1) + 1;
  if (start > cursor) {
    return null;
  }
  final String word = text.substring(start, cursor);
  final int colon = word.indexOf(':');
  if (colon <= 0) {
    return null;
  }
  final SearchTokenKind? kind = SearchTokenKind.fromKey(
    word.substring(0, colon),
  );
  if (kind == null ||
      (kind == SearchTokenKind.channel &&
          !_channelFilterAllowed(
            isGuildChannel: isGuildChannel,
            hidePersonalInformation: hidePersonalInformation,
          ))) {
    return null;
  }
  int end = cursor;
  while (end < text.length && text[end] != ' ') {
    end++;
  }
  return SearchActiveFilter(
    kind: kind,
    query: text.substring(start + colon + 1, end),
    start: start,
    end: end,
  );
}

TextEditingValue removeSearchRange(TextEditingValue value, int start, int end) {
  final String before = value.text.substring(0, start).trimRight();
  final String after = value.text.substring(end).trimLeft();
  final String joined = before.isEmpty || after.isEmpty
      ? '$before$after'
      : '$before $after';
  final int offset = before.isEmpty ? 0 : before.length + 1;
  return TextEditingValue(
    text: joined,
    selection: TextSelection.collapsed(offset: offset.clamp(0, joined.length)),
  );
}

TextEditingValue insertSearchFilterPrefix(
  TextEditingValue value,
  SearchTokenKind kind,
) {
  final SearchActiveFilter? active = searchActiveFilter(
    value,
    isGuildChannel: true,
  );
  final TextEditingValue base = active == null
      ? value
      : removeSearchRange(value, active.start, active.end);
  final String text = base.text;
  final int cursor = _cursorOf(base);
  final String before = text.substring(0, cursor);
  final String after = text.substring(cursor);
  final String prefix = before.isEmpty || before.endsWith(' ') ? '' : ' ';
  final String insert = '$prefix${kind.key}:';
  return TextEditingValue(
    text: '$before$insert$after',
    selection: TextSelection.collapsed(offset: before.length + insert.length),
  );
}

List<MessageSearchContentFilter> searchHasSuggestions(
  String query,
  String Function(MessageSearchContentFilter) label,
) {
  final String normalized = query.trim().toLowerCase();
  return MessageSearchContentFilter.values.where((
    MessageSearchContentFilter filter,
  ) {
    if (normalized.isEmpty) {
      return true;
    }
    return label(filter).toLowerCase().contains(normalized) ||
        filter.hasValue.contains(normalized) ||
        filter.name.contains(normalized);
  }).toList();
}

List<String> searchValueSuggestions(SearchTokenKind kind, String query) {
  final List<String> values = switch (kind) {
    SearchTokenKind.pinned => const <String>['true', 'false'],
    SearchTokenKind.authorType => kSearchAuthorTypeValues,
    _ => const <String>[],
  };
  final String normalized = query.trim().toLowerCase();
  return values
      .where((String value) => normalized.isEmpty || value.contains(normalized))
      .toList();
}

int _cursorOf(TextEditingValue value) => value.selection.isValid
    ? value.selection.baseOffset.clamp(0, value.text.length)
    : value.text.length;
