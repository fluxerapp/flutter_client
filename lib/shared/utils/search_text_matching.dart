import 'package:fluxer_app/shared/utils/unicode_normalization.dart';

final RegExp _combiningMarks = RegExp('[̀-ͯ]');
final RegExp _queryWordSeparators = RegExp('[, ]+');
final RegExp _wordCharacter = RegExp(r'[\p{L}\p{N}]', unicode: true);

class SearchTerm {
  factory SearchTerm(String loweredText) => _buildSearchTerm(
    loweredText,
    RegExp.escape(loweredText),
    spansWholeQuery: false,
  );

  SearchTerm._({
    required this.substringPattern,
    required this.prefixPattern,
    required this.spansWholeQuery,
    required this.loweredText,
  });

  final RegExp substringPattern;
  final RegExp prefixPattern;
  final bool spansWholeQuery;
  final String loweredText;
}

SearchTerm _buildSearchTerm(
  String loweredText,
  String pattern, {
  required bool spansWholeQuery,
}) => SearchTerm._(
  substringPattern: RegExp(pattern, caseSensitive: false),
  prefixPattern: RegExp('^$pattern', caseSensitive: false),
  spansWholeQuery: spansWholeQuery,
  loweredText: loweredText,
);

String stripCombiningMarks(String text) =>
    unicodeNfc(unicodeNfd(text).replaceAll(_combiningMarks, ''));

String toConfusableSkeleton(String text, Map<String, String> confusables) {
  final skeleton = StringBuffer();
  for (final rune in unicodeNfd(text).runes) {
    final character = String.fromCharCode(rune);
    skeleton.write(confusables[character] ?? character);
  }
  return unicodeNfd(skeleton.toString()).toLowerCase();
}

bool fuzzySearch(String needle, String haystack) {
  if (needle.length > haystack.length) {
    return false;
  }
  if (needle.length == haystack.length) {
    return needle == haystack;
  }
  var searchFrom = 0;
  for (var index = 0; index < needle.length; index++) {
    searchFrom = haystack.indexOf(needle[index], searchFrom) + 1;
    if (searchFrom == 0) {
      return false;
    }
  }
  return true;
}

bool _hasWordStartMatch(String needle, String haystack) {
  var index = haystack.indexOf(needle);
  while (index != -1) {
    if (index == 0 || !_wordCharacter.hasMatch(haystack[index - 1])) {
      return true;
    }
    index = haystack.indexOf(needle, index + 1);
  }
  return false;
}

int? _resolveSuggestionTier(
  String needle,
  List<String> names,
  List<String> details,
) {
  if (names.any((name) => name == needle)) {
    return 0;
  }
  if (names.any((name) => name.startsWith(needle))) {
    return 1;
  }
  if (names.any((name) => _hasWordStartMatch(needle, name))) {
    return 2;
  }
  if (names.any((name) => name.contains(needle))) {
    return 3;
  }
  if (details.any((detail) => _hasWordStartMatch(needle, detail))) {
    return 4;
  }
  if (details.any((detail) => detail.contains(needle))) {
    return 5;
  }
  if (names.any((name) => fuzzySearch(needle, name))) {
    return 6;
  }
  return null;
}

List<T> rankSearchSuggestions<T>(
  Iterable<T> items,
  String term,
  Iterable<String> Function(T item) getNames, {
  Iterable<String> Function(T item)? getDetails,
}) {
  final needle = term.trim().toLowerCase();
  if (needle.isEmpty) {
    return [...items];
  }
  final ranked = <(T, int, int)>[];
  var index = 0;
  for (final item in items) {
    final names = [for (final name in getNames(item)) name.toLowerCase()];
    final details = [
      if (getDetails != null)
        for (final detail in getDetails(item)) detail.toLowerCase(),
    ];
    final tier = _resolveSuggestionTier(needle, names, details);
    if (tier != null) {
      ranked.add((item, tier, index));
    }
    index++;
  }
  ranked.sort((a, b) {
    final byTier = a.$2.compareTo(b.$2);
    return byTier != 0 ? byTier : a.$3.compareTo(b.$3);
  });
  return [for (final (item, _, _) in ranked) item];
}

int scoreSearchTerm(String value, SearchTerm term, {bool fuzzy = true}) {
  if (term.prefixPattern.hasMatch(value)) {
    return value.toLowerCase() == term.loweredText ? 10 : 7;
  }
  if (term.substringPattern.hasMatch(value)) {
    return 5;
  }
  final words = term.loweredText.split(_queryWordSeparators);
  if (words.every(
    (word) => RegExp(RegExp.escape(word), caseSensitive: false).hasMatch(value),
  )) {
    return 3;
  }
  if (fuzzy && fuzzySearch(term.loweredText, value)) {
    return 1;
  }
  return 0;
}

int consumeBestSearchTerm(
  String value,
  List<SearchTerm> terms, {
  required bool fuzzy,
}) {
  var bestScore = 0;
  var bestIndex = -1;
  for (var index = 0; index < terms.length; index++) {
    final score = scoreSearchTerm(value, terms[index], fuzzy: fuzzy);
    if (score <= bestScore) {
      continue;
    }
    bestScore = score;
    bestIndex = index;
  }
  if (bestIndex == -1) {
    return 0;
  }
  if (terms[bestIndex].spansWholeQuery) {
    terms.clear();
  } else {
    terms.removeAt(bestIndex);
  }
  return bestScore;
}

List<SearchTerm> buildSearchTerms(String query) {
  final terms = [
    for (final token in query.split(' '))
      if (token.isNotEmpty) SearchTerm(token.toLowerCase()),
  ];
  if (query.contains(' ')) {
    final loweredText = query.toLowerCase();
    terms.insert(
      0,
      _buildSearchTerm(
        loweredText,
        RegExp.escape(loweredText).replaceFirst(' ', '( |-)'),
        spansWholeQuery: true,
      ),
    );
  }
  return terms;
}
