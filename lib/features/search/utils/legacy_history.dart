import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/segment.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/query/display_text.dart';
import 'package:fluxer_app/features/search/utils/tokens.dart';

final RegExp _snowflakePattern = RegExp(r'^\d{17,20}$');

({String text, List<SearchToken> tokens}) legacySearchHistoryQuery(
  SearchHistoryEntry entry,
) {
  final Map<String, String> userLabels = <String, String>{
    for (final MapEntry<String, String> pair in entry.usersByTag.entries)
      pair.value: pair.key,
  };
  final Map<String, String> channelLabels = <String, String>{
    for (final MapEntry<String, String> pair in entry.channelsByName.entries)
      pair.value: pair.key,
  };
  final List<SearchToken> parsedTokens = <SearchToken>[];
  final List<String> textParts = <String>[];

  for (final SearchSegment segment in parseSearchDisplayText(
    entry.displayText,
  )) {
    if (segment.type == SearchSegmentType.text) {
      textParts.add(segment.display.trim());
      continue;
    }
    final String raw = segment.rawValue ?? segment.display;
    final SearchToken? token = _legacyToken(
      entry,
      filterKey: segment.filterKey,
      raw: raw,
    );
    if (token == null) {
      final String quoted = raw.contains(' ') ? '"$raw"' : raw;
      textParts.add('${segment.filterKey}:$quoted');
    } else {
      parsedTokens.add(token);
    }
  }

  for (final String id in entry.authorId.split(',')) {
    final String trimmed = id.trim();
    if (trimmed.isNotEmpty) {
      parsedTokens.add(
        SearchToken(
          kind: SearchTokenKind.from,
          value: trimmed,
          label: userLabels[trimmed],
        ),
      );
    }
  }
  for (final String id in entry.mentionIds) {
    parsedTokens.add(
      SearchToken(
        kind: SearchTokenKind.mentions,
        value: id,
        label: userLabels[id],
      ),
    );
  }
  for (final String id in entry.channelIds) {
    parsedTokens.add(
      SearchToken(
        kind: SearchTokenKind.channel,
        value: id,
        label: channelLabels[id],
      ),
    );
  }
  for (final int index in entry.contentTypeIndices) {
    if (index >= 0 && index < MessageSearchContentFilter.values.length) {
      parsedTokens.add(
        SearchToken.has(MessageSearchContentFilter.values[index]),
      );
    }
  }
  final bool? pinnedValue = entry.pinned;
  if (pinnedValue != null) {
    parsedTokens.add(
      SearchToken(kind: SearchTokenKind.pinned, value: pinnedValue.toString()),
    );
  }
  for (final String authorType in entry.authorTypes) {
    parsedTokens.add(
      SearchToken(kind: SearchTokenKind.authorType, value: authorType),
    );
  }
  final SearchTokenKind? dateKind = entry.dateFilterKey == null
      ? null
      : SearchTokenKind.fromKey(entry.dateFilterKey!);
  final String? date = entry.dateValue?.trim();
  if (dateKind != null && dateKind.isDate && date != null && date.isNotEmpty) {
    parsedTokens.add(SearchToken(kind: dateKind, value: date));
  }
  for (final (String key, String? value) in <(String, String?)>[
    ('link', entry.linkHostname),
    ('filename', entry.fileName),
    ('ext', entry.fileExtension),
  ]) {
    final String? trimmed = value?.trim();
    if (trimmed != null && trimmed.isNotEmpty) {
      textParts.add('$key:$trimmed');
    }
  }

  return (
    text: textParts.where((String part) => part.isNotEmpty).join(' '),
    tokens: dedupeSearchTokens(parsedTokens),
  );
}

SearchToken? _legacyToken(
  SearchHistoryEntry entry, {
  required String filterKey,
  required String raw,
}) {
  if (filterKey.startsWith('-') || raw.trim().isEmpty) {
    return null;
  }
  final SearchTokenKind? kind = SearchTokenKind.fromKey(filterKey);
  if (kind == null) {
    return null;
  }
  final String value = raw.trim();
  if (kind.isUser) {
    final String? id =
        entry.usersByTag[value] ??
        (_snowflakePattern.hasMatch(value) ? value : null);
    if (id == null) {
      return null;
    }
    return SearchToken(
      kind: kind,
      value: id,
      label: id == value ? null : value,
    );
  }
  if (kind == SearchTokenKind.channel) {
    final String? id =
        entry.channelsByName[value] ??
        (_snowflakePattern.hasMatch(value) ? value : null);
    if (id == null) {
      return null;
    }
    return SearchToken(
      kind: kind,
      value: id,
      label: id == value ? null : value,
    );
  }
  if (kind == SearchTokenKind.has) {
    final MessageSearchContentFilter? filter =
        MessageSearchContentFilter.fromHasValue(value);
    return filter == null ? null : SearchToken.has(filter);
  }
  if (kind == SearchTokenKind.pinned) {
    final String lower = value.toLowerCase();
    if (lower != 'true' && lower != 'false') {
      return null;
    }
    return SearchToken(kind: kind, value: lower);
  }
  return SearchToken(kind: kind, value: value);
}
