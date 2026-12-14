const Set<String> _quoteChars = <String>{'"', '“', '”', '‟', '″', '«', '»'};

final RegExp _csvSeparator = RegExp(r'[\s,]');

bool isSearchQuoteChar(String? char) =>
    char != null && _quoteChars.contains(char);

bool _isQuoted(String value) =>
    value.length >= 2 &&
    isSearchQuoteChar(value[0]) &&
    isSearchQuoteChar(value[value.length - 1]);

String stripSearchQuotes(String value) {
  final String trimmed = value.trim();
  return _isQuoted(trimmed) ? trimmed.substring(1, trimmed.length - 1) : value;
}

String unquoteSearchValue(String value) {
  final String trimmed = value.trim();
  if (!_isQuoted(trimmed)) {
    return trimmed;
  }
  return trimmed
      .substring(1, trimmed.length - 1)
      .replaceAllMapped(RegExp(r'\\(.)'), (Match match) => match.group(1)!);
}

List<String> splitSearchCsv(String input) {
  final List<String> items = <String>[];
  int index = 0;
  final int length = input.length;
  while (index < length) {
    while (index < length && _csvSeparator.hasMatch(input[index])) {
      index++;
    }
    if (index >= length) {
      break;
    }
    bool quoted = false;
    final StringBuffer buffer = StringBuffer();
    if (isSearchQuoteChar(input[index])) {
      quoted = true;
      index++;
    }
    bool escaped = false;
    for (; index < length; index++) {
      final String char = input[index];
      if (escaped) {
        buffer.write(char);
        escaped = false;
        continue;
      }
      if (char == r'\') {
        escaped = true;
        continue;
      }
      if (quoted) {
        if (isSearchQuoteChar(char)) {
          index++;
          break;
        }
        buffer.write(char);
      } else {
        if (char == ',') {
          break;
        }
        buffer.write(char);
      }
    }
    final String value = buffer.toString().trim();
    if (value.isNotEmpty) {
      items.add(value);
    }
    while (index < length && input[index] != ',') {
      index++;
    }
    if (index < length && input[index] == ',') {
      index++;
    }
  }
  return items;
}
