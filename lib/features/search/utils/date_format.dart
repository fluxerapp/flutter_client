import 'package:fluxer_app/material_ui.dart';

final RegExp _isoDatePattern = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})$');

String formatSearchDate(DateTime date) {
  return '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}

String formatSearchDateTime(DateTime date) {
  return '${formatSearchDate(date)}T'
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';
}

DateTime? parseSearchDate(String value) {
  final RegExpMatch? match = _isoDatePattern.firstMatch(value.trim());
  if (match == null) {
    return null;
  }
  final int year = int.parse(match.group(1)!);
  final int month = int.parse(match.group(2)!);
  final int day = int.parse(match.group(3)!);
  final DateTime date = DateTime(year, month, day);
  if (date.year != year || date.month != month || date.day != day) {
    return null;
  }
  return date;
}

int searchFirstDayOfWeek(BuildContext context) {
  final int index = MaterialLocalizations.of(context).firstDayOfWeekIndex;
  return index == 0 ? DateTime.sunday : index;
}
