import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:intl/intl.dart';

bool _sameDay(DateTime a, DateTime? b) {
  if (b == null) {
    return false;
  }
  final DateTime left = a.toLocal();
  final DateTime right = b.toLocal();
  return left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;
}

String bookmarkDay(FluxerLocalizations l10n, DateTime value, DateTime now) {
  final DateTime local = value.toLocal();
  final DateFormat format = local.year == now.toLocal().year
      ? DateFormat.MMMd(l10n.localeName)
      : DateFormat.yMMMd(l10n.localeName);
  return format.format(local);
}

String? bookmarkSavedLine(
  FluxerLocalizations l10n,
  BookmarkItem item, {
  DateTime? now,
}) {
  final DateTime? snapshotAt = item.snapshotAt;
  final bool backfilled =
      item.snapshotSource ==
          sdk.SavedMessageItemResponseSnapshotSourceSnapshotSource.backfill &&
      snapshotAt != null;
  final DateTime savedAt = backfilled ? snapshotAt : item.savedAt;
  if (!backfilled && _sameDay(savedAt, item.message?.timestamp)) {
    return null;
  }
  final String day = bookmarkDay(l10n, savedAt, now ?? DateTime.now());
  return backfilled
      ? l10n.bookmarksCopyTakenOn(day)
      : l10n.bookmarksSavedOn(day);
}
