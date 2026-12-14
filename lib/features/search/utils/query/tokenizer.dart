import 'package:fluxer_app/features/search/domain/chip.dart';
import 'package:fluxer_app/features/search/domain/query_token.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/tokenized_query.dart';
import 'package:fluxer_app/features/search/utils/query/date_parser.dart';
import 'package:fluxer_app/features/search/utils/query/filters.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';

const Set<String> _nonMutableValueKeys = <String>{
  'has',
  'pinned',
  'author-type',
};

List<String> searchUserFilterValues(String query) {
  final List<String> values = <String>[];
  for (final SearchQueryToken token in tokenizeSearchQuery(query).tokens) {
    if (isUserFilterKey(token.key)) {
      values.addAll(splitSearchCsv(token.value));
    }
  }
  return values;
}

bool _isEveryCsvItem(String value, bool Function(String item) predicate) {
  final List<String> items = splitSearchCsv(value);
  return items.isNotEmpty &&
      items.every((String item) => predicate(item.toLowerCase()));
}

bool _isFilterValueChippable(String key, String value) {
  final String trimmed = value.trim();
  if (trimmed.isEmpty) {
    return false;
  }
  return switch (canonicalSearchFilterKey(key)) {
    'has' => _isEveryCsvItem(
      trimmed,
      (String item) => normalizeSearchHasValue(item) != null,
    ),
    'author-type' => _isEveryCsvItem(trimmed, kSearchAuthorTypeValues.contains),
    'embed-type' => _isEveryCsvItem(trimmed, kSearchEmbedTypeValues.contains),
    'pinned' => parseSearchBoolean(trimmed) != null,
    'mature' => parseSearchStrictBoolean(trimmed) != null,
    'sort' => kSearchSortFields.contains(normalizeSearchToken(trimmed)),
    'order' => kSearchSortOrders.contains(normalizeSearchToken(trimmed)),
    'scope' => splitSearchCsv(
      trimmed,
    ).any((String item) => MessageSearchScopeFilter.fromToken(item) != null),
    'last' => parseSearchDuration(trimmed) != null,
    'before' || 'after' || 'during' => isSearchDateValue(trimmed),
    _ => true,
  };
}

bool _isFilterValueMutable(String key) =>
    !_nonMutableValueKeys.contains(canonicalSearchFilterKey(key));

({String key, bool exclude, int valueStart})? _matchFilterKeyAt(
  String query,
  int index,
) {
  final int length = query.length;
  final bool exclude = query[index] == '-';
  final int keyStart = exclude ? index + 1 : index;
  int cursor = keyStart;
  while (cursor < length && query[cursor] != ':' && query[cursor] != ' ') {
    cursor++;
  }
  if (cursor >= length || query[cursor] != ':' || cursor == keyStart) {
    return null;
  }
  final String key = query.substring(keyStart, cursor).toLowerCase();
  if (!kSearchKnownKeys.contains(key)) {
    return null;
  }
  return (key: key, exclude: exclude, valueStart: cursor + 1);
}

TokenizedSearchQuery tokenizeSearchQuery(String query) {
  final List<SearchQueryToken> tokens = <SearchQueryToken>[];
  final List<SearchChip> chips = <SearchChip>[];
  final List<(int, int)> consumed = <(int, int)>[];
  final int length = query.length;
  int index = 0;
  while (index < length) {
    if (query[index] == ' ') {
      index++;
      continue;
    }
    final ({String key, bool exclude, int valueStart})? match =
        _matchFilterKeyAt(query, index);
    if (match == null) {
      index++;
      continue;
    }
    final int valueStart = match.valueStart;
    int valueIndex = valueStart;
    while (valueIndex < length && query[valueIndex] == ' ') {
      valueIndex++;
    }
    final bool absorbedSpaces = valueIndex > valueStart;
    final SearchChip keyChip = SearchChip(
      role: SearchChipRole.key,
      key: match.key,
      exclude: match.exclude,
      start: index,
      end: valueStart,
      mutable: false,
    );
    if (valueIndex >= length ||
        (absorbedSpaces && _matchFilterKeyAt(query, valueIndex) != null)) {
      chips.add(keyChip);
      consumed.add((index, valueStart));
      index = valueStart;
      continue;
    }
    int end = valueIndex;
    bool inQuotes = false;
    bool escaped = false;
    while (end < length) {
      final String char = query[end];
      if (escaped) {
        escaped = false;
        end++;
        continue;
      }
      if (char == r'\') {
        escaped = true;
        end++;
        continue;
      }
      if (isSearchQuoteChar(char)) {
        inQuotes = !inQuotes;
        end++;
        continue;
      }
      if (!inQuotes && char == ' ') {
        break;
      }
      end++;
    }
    final String value = query.substring(valueIndex, end);
    tokens.add(
      SearchQueryToken(
        key: match.key,
        value: value,
        start: index,
        end: end,
        raw: query.substring(index, end),
        quoted: value.isNotEmpty && isSearchQuoteChar(value[0]),
        exclude: match.exclude,
      ),
    );
    chips.add(keyChip);
    if (_isFilterValueChippable(match.key, value)) {
      chips.add(
        SearchChip(
          role: SearchChipRole.value,
          key: match.key,
          exclude: match.exclude,
          start: valueStart,
          end: end,
          mutable: _isFilterValueMutable(match.key),
        ),
      );
    } else if (value.trim().isNotEmpty) {
      chips.add(
        SearchChip(
          role: SearchChipRole.unappliedValue,
          key: match.key,
          exclude: match.exclude,
          start: valueStart,
          end: end,
          mutable: true,
        ),
      );
    }
    consumed.add((index, end));
    index = end;
  }

  final StringBuffer remaining = StringBuffer();
  int position = 0;
  for (final (int start, int end) in consumed) {
    if (start > position) {
      remaining.write(query.substring(position, start));
    }
    position = end;
  }
  if (position < length) {
    remaining.write(query.substring(position));
  }

  final (String content, List<String> exactPhrases) = _splitExactPhrases(
    remaining.toString(),
  );
  return TokenizedSearchQuery(
    tokens: tokens,
    content: content,
    exactPhrases: exactPhrases,
    chips: chips,
  );
}

(String, List<String>) _splitExactPhrases(String remainingText) {
  final List<String> exactPhrases = <String>[];
  final StringBuffer content = StringBuffer();
  int remainingIndex = 0;
  while (remainingIndex < remainingText.length) {
    if (isSearchQuoteChar(remainingText[remainingIndex])) {
      remainingIndex++;
      final StringBuffer phrase = StringBuffer();
      bool escaped = false;
      while (remainingIndex < remainingText.length) {
        final String char = remainingText[remainingIndex];
        if (escaped) {
          phrase.write(char);
          escaped = false;
          remainingIndex++;
          continue;
        }
        if (char == r'\') {
          escaped = true;
          remainingIndex++;
          continue;
        }
        if (isSearchQuoteChar(char)) {
          remainingIndex++;
          break;
        }
        phrase.write(char);
        remainingIndex++;
      }
      final String trimmedPhrase = phrase.toString().trim();
      if (trimmedPhrase.isNotEmpty) {
        exactPhrases.add(trimmedPhrase);
      }
    } else {
      content.write(remainingText[remainingIndex]);
      remainingIndex++;
    }
  }

  return (
    content.toString().replaceAll(RegExp(r'\s+'), ' ').trim(),
    exactPhrases,
  );
}

SearchChip? resolveSearchChipDeletion(
  String query,
  int caret, {
  required bool isForward,
}) {
  for (final SearchChip chip in tokenizeSearchQuery(query).chips) {
    if (chip.mutable) {
      continue;
    }
    final bool isWithin = isForward
        ? caret >= chip.start && caret < chip.end
        : caret > chip.start && caret <= chip.end;
    if (isWithin) {
      return chip;
    }
  }
  return null;
}
