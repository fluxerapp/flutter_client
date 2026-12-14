import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/file_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';
import 'package:intl/intl.dart';

typedef FavoritesCopiesStatusText = ({String title, String detail, bool busy});

typedef FavoritesCopiesFact = ({String label, String value});

PhosphorIconData favoritesCopiesStatusIcon(FavoritesCopiesPhase phase) =>
    switch (phase) {
      FavoritesCopiesPhase.off => PhosphorIconsFill.hardDrives,
      FavoritesCopiesPhase.copying => PhosphorIconsBold.arrowClockwise,
      FavoritesCopiesPhase.paused => PhosphorIconsFill.pause,
      FavoritesCopiesPhase.offline => PhosphorIconsFill.cloudSlash,
      FavoritesCopiesPhase.error => PhosphorIconsFill.warningCircle,
      FavoritesCopiesPhase.upToDate => PhosphorIconsFill.checkCircle,
    };

String favoritesCopiesErrorText(
  FluxerLocalizations l10n,
  FavoritesCopiesError? error, {
  bool phone = false,
}) {
  if (phone) {
    return error == FavoritesCopiesError.diskFull
        ? l10n.favoriteItemsCopiesDiskFullPhone
        : l10n.favoriteItemsCopiesSaveFailedPhone;
  }
  return switch (error) {
    FavoritesCopiesError.diskFull => l10n.favoriteItemsCopiesDiskFull,
    FavoritesCopiesError.missingFolder => l10n.favoriteItemsCopiesMissingFolder,
    FavoritesCopiesError.otherAccount => l10n.favoriteItemsCopiesOtherAccount,
    FavoritesCopiesError.noPermission ||
    null => l10n.favoriteItemsCopiesNoPermission,
  };
}

String favoritesCopiesHeading(
  FluxerLocalizations l10n,
  FavoritesCopiesState state,
) => state.phone
    ? l10n.favoriteItemsCopiesOnThisPhone
    : l10n.favoriteItemsCopiesOnThisComputer;

String _countAndSize(FluxerLocalizations l10n, FavoritesCopiesState state) =>
    l10n.favoriteItemsCopiesCountAndSize(
      state.files,
      favoriteFileSize(l10n, state.bytes),
    );

String? _relativeTime(FluxerLocalizations l10n, DateTime? at, DateTime now) =>
    at == null ? null : relativeTime(at, l10n, now: now);

FavoritesCopiesStatusText favoritesCopiesStatusText(
  FluxerLocalizations l10n,
  FavoritesCopiesState state, {
  bool long = false,
  DateTime? now,
}) {
  switch (state.phase) {
    case FavoritesCopiesPhase.off:
      return (
        title: state.phone
            ? l10n.favoriteItemsCopiesOffTitlePhone
            : l10n.favoriteItemsCopiesOffTitle,
        detail: state.phone
            ? l10n.favoriteItemsCopiesOffDetailPhone
            : l10n.favoriteItemsCopiesOffDetail,
        busy: false,
      );
    case FavoritesCopiesPhase.copying:
      return (
        title: l10n.favoriteItemsCopiesCopying(state.done, state.total),
        detail: _countAndSize(l10n, state),
        busy: true,
      );
    case FavoritesCopiesPhase.paused:
      return (
        title: l10n.favoriteItemsCopiesPausedTitle,
        detail: long
            ? _countAndSize(l10n, state)
            : l10n.favoriteItemsCopiesPausedDetail,
        busy: false,
      );
    case FavoritesCopiesPhase.offline:
      return (
        title: l10n.favoriteItemsCopiesOfflineTitle,
        detail: l10n.favoriteItemsCopiesOfflineDetail,
        busy: false,
      );
    case FavoritesCopiesPhase.error:
      return (
        title: l10n.favoriteItemsCopiesPausedTitle,
        detail: favoritesCopiesErrorText(l10n, state.error, phone: state.phone),
        busy: false,
      );
    case FavoritesCopiesPhase.upToDate:
      final String? when = _relativeTime(
        l10n,
        state.lastSyncedAt,
        now ?? DateTime.now(),
      );
      return (
        title: long
            ? state.phone
                  ? l10n.favoriteItemsCopiesUpToDateTitlePhone
                  : l10n.favoriteItemsCopiesUpToDateTitle
            : favoritesCopiesHeading(l10n, state),
        detail: long
            ? _countAndSize(l10n, state)
            : when == null
            ? l10n.favoriteItemsCopiesUpToDate
            : l10n.favoriteItemsCopiesUpToDateCopied(when),
        busy: false,
      );
  }
}

List<FavoritesCopiesFact> favoritesCopiesFacts(
  FluxerLocalizations l10n,
  FavoritesCopiesState state,
) {
  final DateTime? synced = state.lastSyncedAt;
  return <FavoritesCopiesFact>[
    (
      label: l10n.favoriteItemsCopiesStatus,
      value: state.phase == FavoritesCopiesPhase.upToDate
          ? l10n.favoriteItemsCopiesUpToDate
          : favoritesCopiesStatusText(l10n, state).title,
    ),
    (
      label: l10n.favoriteItemsCopiesFiles,
      value: NumberFormat.decimalPattern(l10n.localeName).format(state.files),
    ),
    (
      label: state.phone
          ? l10n.favoriteItemsCopiesStorageUsed
          : l10n.favoriteItemsCopiesOnDisk,
      value: favoriteFileSize(l10n, state.bytes),
    ),
    (
      label: l10n.favoriteItemsCopiesLastCopied,
      value: synced == null
          ? l10n.favoriteItemsCopiesNever
          : relativeTime(synced, l10n),
    ),
  ];
}
