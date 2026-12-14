import 'package:fluxer_app/features/search/domain/chip_filters.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';

List<SearchToken> dedupeSearchTokens(Iterable<SearchToken> tokens) {
  final Map<String, SearchToken> bySignature = <String, SearchToken>{};
  for (final SearchToken token in tokens) {
    final SearchToken? existing = bySignature[token.signature];
    if (existing == null || (existing.label == null && token.label != null)) {
      bySignature[token.signature] = token;
    }
  }
  return bySignature.values.toList();
}

List<SearchToken> addSearchToken(List<SearchToken> tokens, SearchToken token) {
  final bool singleValue =
      token.kind.isDate || token.kind == SearchTokenKind.pinned;
  return <SearchToken>[
    for (final SearchToken existing in tokens)
      if (existing != token && !(singleValue && existing.kind == token.kind))
        existing,
    token,
  ];
}

String searchTokenQueryValue(SearchToken token) {
  final String raw = switch (token.kind) {
    SearchTokenKind.from ||
    SearchTokenKind.mentions ||
    SearchTokenKind.channel => token.label ?? token.value,
    _ => token.value,
  };
  if (raw.contains(' ') || raw.contains(',') || raw.contains('"')) {
    return '"${raw.replaceAll('"', r'\"')}"';
  }
  return raw;
}

String serializeSearchQuery({
  required String text,
  required Iterable<SearchToken> tokens,
}) {
  return <String>[
    for (final SearchToken token in tokens)
      '${token.kind.key}:${searchTokenQueryValue(token)}',
    if (text.trim().isNotEmpty) text.trim(),
  ].join(' ');
}

String searchQuerySignature({
  required String text,
  required Iterable<SearchToken> tokens,
}) {
  final List<String> parts =
      tokens.map((SearchToken token) => token.signature).toSet().toList()
        ..sort();
  return <String>[...parts, text.trim()].join('\u0000');
}

SearchChipFilters searchChipFiltersForTokens(
  Iterable<SearchToken> tokens, {
  Iterable<SearchToken> extra = const <SearchToken>[],
}) {
  final List<SearchToken> all = <SearchToken>[...tokens, ...extra];
  List<String> values(SearchTokenKind kind) => <String>{
    for (final SearchToken token in all)
      if (token.kind == kind) token.value,
  }.toList();
  final List<String> pinned = values(SearchTokenKind.pinned);
  return SearchChipFilters(
    authorIds: values(SearchTokenKind.from),
    mentionIds: values(SearchTokenKind.mentions),
    channelIds: values(SearchTokenKind.channel),
    contentTypes: <MessageSearchContentFilter>{
      for (final String value in values(SearchTokenKind.has))
        ?MessageSearchContentFilter.fromHasValue(value),
    },
    pinned: pinned.isEmpty ? null : pinned.last == 'true',
    authorTypes: values(SearchTokenKind.authorType),
    dates: <(String, String)>[
      for (final SearchToken token in all)
        if (token.kind.isDate) (token.kind.key, token.value),
    ],
  );
}
