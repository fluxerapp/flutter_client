import 'package:fluxer_app/features/shell/domain/service_status_maintenance.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart';

String? maintenanceExpectedEndLabel({
  required ServiceStatusMaintenance maintenance,
  required Locale locale,
  required DateTime now,
}) {
  if (maintenance.durationMinutes <= 0) {
    return null;
  }
  final DateTime end = maintenance.start
      .add(Duration(minutes: maintenance.durationMinutes))
      .toLocal();
  final DateTime localNow = now.toLocal();
  if (!end.isAfter(localNow)) {
    return null;
  }
  final String localeName = locale.toString();
  final bool sameDay =
      end.year == localNow.year &&
      end.month == localNow.month &&
      end.day == localNow.day;
  final DateFormat format = sameDay
      ? DateFormat.jm(localeName)
      : DateFormat.MMMd(localeName).add_jm();
  return format.format(end);
}
