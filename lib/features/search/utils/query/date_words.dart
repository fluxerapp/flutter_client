import 'package:fluxer_app/features/search/domain/date_period.dart';
import 'package:fluxer_app/shared/utils/search_text_matching.dart';

const int kSearchDateYearFloor = 2015;

const List<String> _monthNames = <String>[
  'january',
  'february',
  'march',
  'april',
  'may',
  'june',
  'july',
  'august',
  'september',
  'october',
  'november',
  'december',
];

const List<String> _weekdayNames = <String>[
  'monday',
  'tuesday',
  'wednesday',
  'thursday',
  'friday',
  'saturday',
  'sunday',
];

const List<String> _relativeDateWords = <String>[
  'today',
  'yesterday',
  'week',
  'month',
  'year',
];

final RegExp _yearPattern = RegExp(r'^\d{4}$');

DateTime startOfSearchDay(DateTime value) => value.isUtc
    ? DateTime.utc(value.year, value.month, value.day)
    : DateTime(value.year, value.month, value.day);

DateTime addSearchDays(DateTime value, int days) => value.isUtc
    ? DateTime.utc(value.year, value.month, value.day + days)
    : DateTime(value.year, value.month, value.day + days);

SearchDatePeriod searchDayPeriod(DateTime start) {
  final DateTime floor = startOfSearchDay(start);
  return SearchDatePeriod(start: floor, end: addSearchDays(floor, 1));
}

int? searchMonthFromName(String name) {
  final String lower = name.toLowerCase();
  if (lower.length < 3) {
    return null;
  }
  for (int index = 0; index < _monthNames.length; index++) {
    if (_monthNames[index].startsWith(lower)) {
      return index + 1;
    }
  }
  return null;
}

List<String> matchSearchDateWords(String term, int limit, {DateTime? now}) {
  final String needle = term.toLowerCase();
  final List<String> exact = <String>[];
  final List<String> prefixed = <String>[];
  final List<String> scattered = <String>[];
  for (final String word in _dateWords(now ?? DateTime.now())) {
    if (word == needle) {
      exact.add(word);
    } else if (word.startsWith(needle)) {
      prefixed.add(word);
    } else if (fuzzySearch(needle, word)) {
      scattered.add(word);
    }
  }
  return <String>[...exact, ...prefixed, ...scattered].take(limit).toList();
}

SearchDatePeriod? resolveSearchDateWord(
  String word,
  DateTime now,
  int firstDayOfWeek,
) {
  switch (word) {
    case 'today':
      return searchDayPeriod(now);
    case 'yesterday':
      return searchDayPeriod(DateTime(now.year, now.month, now.day - 1));
    case 'week':
      final DateTime floor = _weekStart(now, firstDayOfWeek);
      return SearchDatePeriod(start: floor, end: addSearchDays(floor, 7));
    case 'month':
      return SearchDatePeriod(
        start: DateTime(now.year, now.month),
        end: DateTime(now.year, now.month + 1),
      );
    case 'year':
      return SearchDatePeriod(
        start: DateTime(now.year),
        end: DateTime(now.year + 1),
      );
  }
  final int monthIndex = _monthNames.indexOf(word);
  if (monthIndex >= 0) {
    return SearchDatePeriod(
      start: DateTime(now.year, monthIndex + 1),
      end: DateTime(now.year, monthIndex + 2),
    );
  }
  final int weekdayIndex = _weekdayNames.indexOf(word);
  if (weekdayIndex >= 0) {
    final DateTime weekStart = _weekStart(now, firstDayOfWeek);
    for (int offset = 0; offset < 7; offset++) {
      final DateTime candidate = addSearchDays(weekStart, offset);
      if (candidate.weekday == weekdayIndex + 1) {
        return searchDayPeriod(candidate);
      }
    }
    return null;
  }
  if (!_yearPattern.hasMatch(word)) {
    return null;
  }
  final int year = int.parse(word);
  if (year < kSearchDateYearFloor || year > now.year) {
    return null;
  }
  return SearchDatePeriod(start: DateTime(year), end: DateTime(year + 1));
}

List<String> _dateWords(DateTime now) => <String>[
  ..._relativeDateWords,
  for (int year = now.year; year >= kSearchDateYearFloor; year--) '$year',
  ..._monthNames,
  ..._weekdayNames,
];

DateTime _weekStart(DateTime now, int firstDayOfWeek) => DateTime(
  now.year,
  now.month,
  now.day - (now.weekday - firstDayOfWeek + 7) % 7,
);
