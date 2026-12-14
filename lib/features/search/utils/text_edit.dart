final RegExp _whitespace = RegExp(r'\s');
final RegExp _quoteTrigger = RegExp(r'[\\" ]');
final RegExp _escapeTrigger = RegExp(r'[\\"]');

typedef SearchTokenReplacement = ({
  String text,
  int cursor,
  int start,
  String display,
});

class SearchTextEditResult {
  const SearchTextEditResult({required this.text, required this.cursor});

  final String text;
  final int cursor;
}

String resolveSearchCurrentWord(String value, int cursor) {
  final int bounded = cursor.clamp(0, value.length);
  int start = bounded;
  while (start > 0 && !_whitespace.hasMatch(value[start - 1])) {
    start--;
  }
  return value.substring(start, bounded);
}

String quoteSearchTokenValue(String value) {
  if (!_quoteTrigger.hasMatch(value)) {
    return value;
  }
  final String escaped = value.replaceAllMapped(
    _escapeTrigger,
    (Match match) => '\\${match.group(0)}',
  );
  return '"$escaped"';
}

SearchTextEditResult replaceCurrentWordInSearchText({
  required String text,
  required int cursor,
  required String replacement,
}) {
  final int bounded = cursor.clamp(0, text.length);
  final int start = bounded - resolveSearchCurrentWord(text, bounded).length;
  return SearchTextEditResult(
    text: '${text.substring(0, start)}$replacement${text.substring(bounded)}',
    cursor: start + replacement.length,
  );
}

SearchTokenReplacement replaceSearchTokenAtCursor({
  required String value,
  required int cursor,
  required String syntax,
  required String tokenValue,
  required bool addSpaceAfter,
}) {
  final int bounded = cursor.clamp(0, value.length);
  final String after = value.substring(bounded);
  final int start = bounded - resolveSearchCurrentWord(value, bounded).length;
  final String display = '$syntax${quoteSearchTokenValue(tokenValue)}';
  final bool followedBySpace =
      after.isNotEmpty && _whitespace.hasMatch(after[0]);
  final String space = !followedBySpace && (addSpaceAfter || after.isNotEmpty)
      ? ' '
      : '';
  final String prefix = value.substring(0, start);
  return (
    text: '$prefix$display$space$after',
    cursor: prefix.length + display.length + (addSpaceAfter ? 1 : 0),
    start: start,
    display: display,
  );
}

void pruneSearchHintMaps({
  required String query,
  required Map<String, String> usersByTag,
  required Map<String, String> channelsByName,
}) {
  usersByTag.removeWhere(
    (String tag, String _) => !_queryContainsHintToken(query, tag),
  );
  channelsByName.removeWhere(
    (String name, String _) => !_queryContainsHintToken(query, name),
  );
}

bool _queryContainsHintToken(String query, String token) {
  if (token.isEmpty) {
    return false;
  }
  if (token.contains(' ')) {
    return query.contains(token);
  }
  final RegExp pattern = RegExp(
    r'(?:^|\s)(?:from|mentions|in|-from|-mentions|-in):'
    '(?:"'
    '${RegExp.escape(token)}'
    '"|'
    '${RegExp.escape(token)}'
    r')(?=\s|$)',
    caseSensitive: false,
  );
  return pattern.hasMatch(query);
}
