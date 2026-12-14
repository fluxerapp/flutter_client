import 'package:fluxer_app/features/search/domain/date_period.dart';
import 'package:fluxer_app/features/search/utils/query/date_words.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';

final RegExp _compactDatePattern = RegExp(
  r'^(\d{4})(\d{2})(\d{2})(?:T(\d{2})(\d{2})(\d{2})?)?Z?$',
);

SearchDatePeriod? resolveSearchDatePeriod(
  String rawInput, {
  DateTime? now,
  int firstDayOfWeek = DateTime.monday,
}) {
  final DateTime reference = now ?? DateTime.now();
  final String input = stripSearchQuotes(rawInput);
  final String word = input.trim().toLowerCase();
  if (word.isEmpty) {
    return null;
  }
  final SearchDatePeriod? wordPeriod = resolveSearchDateWord(
    word,
    reference,
    firstDayOfWeek,
  );
  if (wordPeriod != null) {
    return wordPeriod;
  }
  final ({DateTime value, bool hasTime})? parsed = _parseCompactDateTime(
    input,
    reference,
  );
  if (parsed == null) {
    return null;
  }
  if (parsed.hasTime) {
    return SearchDatePeriod(start: parsed.value, end: parsed.value);
  }
  return searchDayPeriod(parsed.value);
}

({DateTime value, bool hasTime})? _parseCompactDateTime(
  String input,
  DateTime now,
) {
  final String trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final String lower = trimmed.toLowerCase();
  if (lower == 'now') {
    return (value: now, hasTime: true);
  }
  if (lower == 'today') {
    return (value: startOfSearchDay(now), hasTime: false);
  }
  if (lower == 'yesterday') {
    return (value: DateTime(now.year, now.month, now.day - 1), hasTime: false);
  }
  final String isoCandidate = trimmed
      .replaceFirst('_', 'T')
      .replaceFirst(' ', 'T');
  final ({DateTime value, bool hasTime})? iso = _parseIsoDateTime(isoCandidate);
  if (iso != null) {
    return iso;
  }
  final RegExpMatch? compact = _compactDatePattern.firstMatch(trimmed);
  if (compact != null) {
    final DateTime? value = _validDateTime(
      int.parse(compact.group(1)!),
      int.parse(compact.group(2)!),
      int.parse(compact.group(3)!),
      compact.group(4) == null ? 0 : int.parse(compact.group(4)!),
      compact.group(5) == null ? 0 : int.parse(compact.group(5)!),
      compact.group(6) == null ? 0 : int.parse(compact.group(6)!),
    );
    return value == null
        ? null
        : (value: value, hasTime: compact.group(4) != null);
  }
  final DateTime? loose = _parseLooseDate(trimmed);
  return loose == null ? null : (value: loose, hasTime: false);
}

final RegExp _isoDatePattern = RegExp(
  r'^(\d{4})(?:-(\d{2})(?:-(\d{2}))?)?(?:T(\d{2})(?::?(\d{2})(?::?(\d{2})(?:[.,]\d+)?)?)?)?(Z|[+-]\d{2}(?::?\d{2})?)?$',
);

({DateTime value, bool hasTime})? _parseIsoDateTime(String input) {
  final RegExpMatch? match = _isoDatePattern.firstMatch(input);
  if (match == null) {
    return null;
  }
  final bool hasTime = match.group(4) != null;
  final DateTime? value = match.group(7) != null
      ? DateTime.tryParse(input)
      : _validDateTime(
          int.parse(match.group(1)!),
          match.group(2) == null ? 1 : int.parse(match.group(2)!),
          match.group(3) == null ? 1 : int.parse(match.group(3)!),
          match.group(4) == null ? 0 : int.parse(match.group(4)!),
          match.group(5) == null ? 0 : int.parse(match.group(5)!),
          match.group(6) == null ? 0 : int.parse(match.group(6)!),
        );
  return value == null ? null : (value: value, hasTime: hasTime);
}

DateTime? _validDateTime(
  int year,
  int month,
  int day, [
  int hour = 0,
  int minute = 0,
  int second = 0,
]) {
  if (month < 1 || month > 12 || day < 1 || hour > 24 || minute > 59) {
    return null;
  }
  if (second > 59) {
    return null;
  }
  final DateTime value = DateTime(year, month, day, hour, minute, second);
  if (value.year != year || value.month != month || value.day != day) {
    return null;
  }
  return value;
}

final RegExp _looseSlashPattern = RegExp(
  r'^(\d{1,4})[/.-](\d{1,2})[/.-](\d{1,4})$',
);
final RegExp _looseMonthFirstPattern = RegExp(
  r'^([a-z]+)\.?\s+(\d{1,2})(?:st|nd|rd|th)?,?\s+(\d{4})$',
  caseSensitive: false,
);
final RegExp _looseDayFirstPattern = RegExp(
  r'^(\d{1,2})(?:st|nd|rd|th)?\s+([a-z]+)\.?,?\s+(\d{4})$',
  caseSensitive: false,
);
final RegExp _looseMonthYearPattern = RegExp(
  r'^([a-z]+)\.?,?\s+(\d{4})$',
  caseSensitive: false,
);

DateTime? _parseLooseDate(String input) {
  final String value = input.replaceAll(RegExp(r'\s+'), ' ');
  final RegExpMatch? slash = _looseSlashPattern.firstMatch(value);
  if (slash != null) {
    final String first = slash.group(1)!;
    final int a = int.parse(first);
    final int b = int.parse(slash.group(2)!);
    final int c = int.parse(slash.group(3)!);
    if (first.length == 4) {
      return _validDateTime(a, b, c);
    }
    if (slash.group(3)!.length == 4) {
      return _validDateTime(c, a, b);
    }
    return null;
  }
  final RegExpMatch? monthFirst = _looseMonthFirstPattern.firstMatch(value);
  if (monthFirst != null) {
    final int? month = searchMonthFromName(monthFirst.group(1)!);
    return month == null
        ? null
        : _validDateTime(
            int.parse(monthFirst.group(3)!),
            month,
            int.parse(monthFirst.group(2)!),
          );
  }
  final RegExpMatch? dayFirst = _looseDayFirstPattern.firstMatch(value);
  if (dayFirst != null) {
    final int? month = searchMonthFromName(dayFirst.group(2)!);
    return month == null
        ? null
        : _validDateTime(
            int.parse(dayFirst.group(3)!),
            month,
            int.parse(dayFirst.group(1)!),
          );
  }
  final RegExpMatch? monthYear = _looseMonthYearPattern.firstMatch(value);
  if (monthYear != null) {
    final int? month = searchMonthFromName(monthYear.group(1)!);
    return month == null
        ? null
        : _validDateTime(int.parse(monthYear.group(2)!), month, 1);
  }
  return null;
}

bool isSearchDateValue(String value) {
  if (!value.contains('..')) {
    return resolveSearchDatePeriod(value) != null;
  }
  final List<String> parts = value.split('..');
  return resolveSearchDatePeriod(parts[0]) != null &&
      resolveSearchDatePeriod(parts[1]) != null;
}
