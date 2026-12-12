import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/file_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';

typedef FavoritesCopiesStatusText = ({String title, String detail, bool busy});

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
  FavoritesCopiesError? error,
) => switch (error) {
  FavoritesCopiesError.diskFull => l10n.favoriteItemsCopiesDiskFull,
  FavoritesCopiesError.missingFolder => l10n.favoriteItemsCopiesMissingFolder,
  FavoritesCopiesError.otherAccount => l10n.favoriteItemsCopiesOtherAccount,
  FavoritesCopiesError.noPermission ||
  null => l10n.favoriteItemsCopiesNoPermission,
};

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
        title: l10n.favoriteItemsCopiesOffTitle,
        detail: l10n.favoriteItemsCopiesOffDetail,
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
        detail: favoritesCopiesErrorText(l10n, state.error),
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
            ? l10n.favoriteItemsCopiesUpToDateTitle
            : l10n.favoriteItemsCopiesOnThisComputer,
        detail: long
            ? _countAndSize(l10n, state)
            : when == null
            ? l10n.favoriteItemsCopiesUpToDate
            : l10n.favoriteItemsCopiesUpToDateCopied(when),
        busy: false,
      );
  }
}
