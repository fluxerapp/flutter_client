import 'dart:math' as math;

const Map<String, String> _kPunctuationQueryAliases = <String, String>{
  '!': 'exclamation',
  '!!': 'bangbang',
  '!?': 'interrobang',
  '?': 'question',
  '+1': 'thumbsup',
  '-1': 'thumbsdown',
};

final RegExp _kLeadingColons = RegExp('^:+');
final RegExp _kTrailingColons = RegExp(r':+$');
final RegExp _kCompactSeparators = RegExp('[_ ]');

const int _kBaseMatchPoints = 1;
const int _kExactNamePoints = 4;
const int _kWholeWordPoints = 2;
const int _kNamePrefixPoints = 1;
const int _kUsageScorePerBoost = 100;

const int _kCodeUnitUnderscore = 0x5F;
const int _kCodeUnitLowerS = 0x73;
const int _kCodeUnitUpperA = 0x41;
const int _kCodeUnitUpperZ = 0x5A;

String normalizeEmojiSearchQuery(String raw) {
  final String stripped = raw
      .trim()
      .replaceFirst(_kLeadingColons, '')
      .replaceFirst(_kTrailingColons, '')
      .replaceAll(' ', '_');
  return (_kPunctuationQueryAliases[stripped] ?? stripped).toLowerCase();
}

String _compactEmojiSearchName(String value) =>
    value.replaceAll(_kCompactSeparators, '');

bool _isUpperAsciiLetter(int codeUnit) =>
    codeUnit >= _kCodeUnitUpperA && codeUnit <= _kCodeUnitUpperZ;

bool _isWordEnd(String name, int index) {
  if (index >= name.length) {
    return true;
  }
  final int c = name.codeUnitAt(index);
  return c == _kCodeUnitUnderscore || _isUpperAsciiLetter(c);
}

bool _isWordStart(String name, int index) =>
    index == 0 ||
    name.codeUnitAt(index - 1) == _kCodeUnitUnderscore ||
    _isUpperAsciiLetter(name.codeUnitAt(index - 1)) ||
    _isUpperAsciiLetter(name.codeUnitAt(index));

bool emojiHasWholeWordMatch(String name, String lowerName, String query) {
  if (query.isEmpty) {
    return false;
  }
  int index = lowerName.indexOf(query);
  while (index != -1) {
    if (_isWordStart(name, index)) {
      final int end = index + query.length;
      if (_isWordEnd(name, end)) {
        return true;
      }
      if (end < lowerName.length &&
          lowerName.codeUnitAt(end) == _kCodeUnitLowerS &&
          _isWordEnd(name, end + 1)) {
        return true;
      }
    }
    index = lowerName.indexOf(query, index + 1);
  }
  return false;
}

bool emojiMatchesQuery({
  required List<String> namesLower,
  required List<String> keywordsLower,
  required String query,
}) {
  if (query.startsWith('-')) {
    return namesLower.contains(query);
  }
  final String compactQuery = _compactEmojiSearchName(query);
  if (compactQuery.isEmpty) {
    return false;
  }
  return namesLower.any(
        (String name) => _compactEmojiSearchName(name).contains(compactQuery),
      ) ||
      keywordsLower.any(
        (String keyword) =>
            _compactEmojiSearchName(keyword).contains(compactQuery),
      );
}

double _emojiSearchPoints({
  required String primaryName,
  required String query,
  int usageScore = 0,
}) {
  final String lowerPrimaryName = primaryName.toLowerCase();
  var points = _kBaseMatchPoints;
  if (lowerPrimaryName == query) {
    points += _kExactNamePoints;
  }
  if (emojiHasWholeWordMatch(primaryName, lowerPrimaryName, query)) {
    points += _kWholeWordPoints;
  }
  if (lowerPrimaryName.startsWith(query)) {
    points += _kNamePrefixPoints;
  }
  return points * math.max(1, usageScore / _kUsageScorePerBoost);
}

List<T> searchEmojis<T>(
  Iterable<T> items, {
  required String query,
  required List<String> Function(T item) names,
  required List<String> Function(T item) namesLower,
  List<String> Function(T item)? keywordsLower,
  int Function(T item)? usageScore,
  int limit = 0,
}) {
  if (query.isEmpty) {
    return const [];
  }
  final ranked = <({T item, double points, String primaryName, int order})>[];
  var order = 0;
  for (final T item in items) {
    final int itemOrder = order++;
    if (!emojiMatchesQuery(
      namesLower: namesLower(item),
      keywordsLower: keywordsLower?.call(item) ?? const <String>[],
      query: query,
    )) {
      continue;
    }
    final String primaryName = names(item).first;
    ranked.add((
      item: item,
      points: _emojiSearchPoints(
        primaryName: primaryName,
        query: query,
        usageScore: usageScore?.call(item) ?? 0,
      ),
      primaryName: primaryName,
      order: itemOrder,
    ));
  }
  ranked.sort((a, b) {
    if (a.points != b.points) {
      return b.points.compareTo(a.points);
    }
    final int byName = a.primaryName.compareTo(b.primaryName);
    return byName != 0 ? byName : a.order - b.order;
  });
  final Iterable<T> results = ranked.map((r) => r.item);
  return (limit > 0 ? results.take(limit) : results).toList(growable: false);
}
