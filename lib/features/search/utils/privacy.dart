import 'package:fluxer_app/features/search/domain/query_token.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';
import 'package:fluxer_app/shared/utils/snowflake_id.dart';

const Set<String> _kUnredactedUserValues = <String>{
  '@me',
  'everyone',
  'here',
  '@everyone',
  '@here',
};
final RegExp _needsQuotes = RegExp(r'[\s,\\]');

String truncateNameForStreamerMode(String name) {
  final String trimmed = name.trim();
  if (trimmed.isEmpty) {
    return '…';
  }
  return '${String.fromCharCode(trimmed.runes.first)}…';
}

bool _shouldRedact(String value) =>
    !isProbablySnowflake(value) &&
    !_kUnredactedUserValues.contains(value.toLowerCase());

String _quotePart(String part) {
  if (!_needsQuotes.hasMatch(part) && !part.split('').any(isSearchQuoteChar)) {
    return part;
  }
  final String escaped = part
      .split('')
      .map(
        (String char) =>
            char == r'\' || isSearchQuoteChar(char) ? '\\$char' : char,
      )
      .join();
  return '"$escaped"';
}

({String query, Map<String, String> usersByTag})
redactSearchQueryForStreamerMode(
  String query, {
  Map<String, String> usersByTag = const <String, String>{},
}) {
  final List<SearchQueryToken> tokens = tokenizeSearchQuery(query).tokens;
  final Map<String, String> nextUsers = <String, String>{...usersByTag};
  String result = query;
  for (final SearchQueryToken token in tokens.reversed) {
    final String key = token.key.startsWith('-')
        ? token.key.substring(1)
        : token.key;
    if (key != 'from' && key != 'mentions') {
      continue;
    }
    bool changed = false;
    final List<String> parts = <String>[
      for (final String part in splitSearchCsv(token.value))
        if (!_shouldRedact(part))
          part
        else
          _redactPart(part, usersByTag, nextUsers, () => changed = true),
    ];
    if (!changed) {
      continue;
    }
    result =
        result.substring(0, token.valueStart) +
        parts.map(_quotePart).join(',') +
        result.substring(token.end);
  }
  return (query: result, usersByTag: nextUsers);
}

String _redactPart(
  String part,
  Map<String, String> usersByTag,
  Map<String, String> nextUsers,
  void Function() markChanged,
) {
  final String formatted = truncateNameForStreamerMode(part);
  if (formatted == part) {
    return part;
  }
  markChanged();
  final String? userId = usersByTag[part];
  if (userId != null) {
    nextUsers[formatted] = userId;
  }
  return formatted;
}
