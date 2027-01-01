import 'package:clock/clock.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/picker_view.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/file_size.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:intl/intl.dart';

String _favoriteKindLabel(FluxerLocalizations l10n, sdk.FavoriteKind kind) =>
    switch (kind) {
      sdk.FavoriteKind.image => l10n.favoriteItemsKindImage,
      sdk.FavoriteKind.gif => l10n.favoriteItemsKindGif,
      sdk.FavoriteKind.video => l10n.favoriteItemsKindVideo,
      sdk.FavoriteKind.sticker => l10n.favoriteItemsKindSticker,
      sdk.FavoriteKind.link => l10n.favoriteItemsKindLink,
      sdk.FavoriteKind.audio => l10n.favoriteItemsKindAudio,
      sdk.FavoriteKind.$unknown => l10n.favoriteItemsKindImage,
    };

String favoriteKindFilterLabel(
  FluxerLocalizations l10n,
  sdk.FavoriteKind? kind,
) => switch (kind) {
  null => l10n.favoriteItemsFilterAll,
  sdk.FavoriteKind.image => l10n.favoriteItemsFilterImages,
  sdk.FavoriteKind.gif => l10n.favoriteItemsFilterGifs,
  sdk.FavoriteKind.video => l10n.favoriteItemsFilterVideos,
  sdk.FavoriteKind.sticker => l10n.favoriteItemsFilterStickers,
  sdk.FavoriteKind.link => l10n.favoriteItemsFilterLinks,
  sdk.FavoriteKind.audio => l10n.favoriteItemsFilterAudio,
  sdk.FavoriteKind.$unknown => l10n.favoriteItemsFilterAll,
};

String favoritesPickerViewLabel(
  FluxerLocalizations l10n,
  FavoritesPickerView view,
) => view.recent
    ? l10n.favoriteItemsRecentlyUsed
    : favoriteKindFilterLabel(l10n, view.kind);

String favoriteSortLabel(FluxerLocalizations l10n, FavoriteSort sort) =>
    switch (sort) {
      FavoriteSort.added => l10n.favoriteItemsSortAdded,
      FavoriteSort.used => l10n.favoriteItemsRecentlyUsed,
      FavoriteSort.name => l10n.favoriteItemsSortName,
      FavoriteSort.size => l10n.favoriteItemsSortSize,
    };

String? favoriteHost(String? url) {
  if (url == null || url.isEmpty) {
    return null;
  }
  final Uri? uri = Uri.tryParse(url);
  final String host = uri?.host ?? '';
  if (host.isEmpty) {
    return null;
  }
  return host.startsWith('www.') ? host.substring(4) : host;
}

String favoriteMetaLine(FluxerLocalizations l10n, FavoriteItem item) {
  if (item.isUnavailable) {
    return l10n.favoriteItemsFileMissing;
  }
  final String kind = _favoriteKindLabel(l10n, item.kind);
  String? detail;
  if (item.kind == sdk.FavoriteKind.link) {
    detail = favoriteHost(item.source.url ?? item.url);
  } else if (item.size > 0) {
    detail = fileSizeLabel(l10n, item.size);
  }
  return detail == null ? kind : l10n.favoriteItemsMeta(kind, detail);
}

String favoritePickerMetaLine(FluxerLocalizations l10n, FavoriteItem item) {
  if (item.isUnavailable) {
    return l10n.favoriteItemsFileMissing;
  }
  final String kind = _favoriteKindLabel(l10n, item.kind);
  final String detail = item.kind == sdk.FavoriteKind.link
      ? favoriteHost(item.source.url ?? item.url) ?? ''
      : item.tags.take(3).join(', ');
  return detail.isEmpty ? kind : l10n.favoriteItemsMeta(kind, detail);
}

String favoriteAddedDate(
  FluxerLocalizations l10n,
  FavoriteItem item, {
  DateTime? now,
}) {
  final DateTime added = DateTime.fromMillisecondsSinceEpoch(item.favoritedAt);
  final DateTime today = now ?? clock.now();
  final DateFormat format = added.year == today.year
      ? DateFormat.MMMd(l10n.localeName)
      : DateFormat.yMMMd(l10n.localeName);
  return format.format(added);
}

String favoriteSendLabel(
  FluxerLocalizations l10n,
  FavoriteItem item, {
  required bool canRestore,
}) {
  if (canRestore) {
    return l10n.favoriteItemsRestoreItem(item.name);
  }
  if (item.isUnavailable) {
    return l10n.favoriteItemsNamedFileMissing(item.name);
  }
  return l10n.favoriteItemsSendItem(item.name);
}
