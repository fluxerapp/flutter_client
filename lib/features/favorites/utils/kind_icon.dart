import 'package:fluxer_app/features/favorites/domain/picker_view.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

PhosphorIconData favoriteKindIcon(sdk.FavoriteKind kind) => switch (kind) {
  sdk.FavoriteKind.image => PhosphorIconsFill.image,
  sdk.FavoriteKind.gif => PhosphorIconsFill.gif,
  sdk.FavoriteKind.video => PhosphorIconsFill.videoCamera,
  sdk.FavoriteKind.sticker => PhosphorIconsFill.sticker,
  sdk.FavoriteKind.link => PhosphorIconsBold.link,
  sdk.FavoriteKind.audio => PhosphorIconsFill.musicNote,
  sdk.FavoriteKind.$unknown => PhosphorIconsFill.file,
};

PhosphorIconData favoritesPickerViewIcon(FavoritesPickerView view) {
  if (view.recent) {
    return PhosphorIconsFill.clockCounterClockwise;
  }
  final sdk.FavoriteKind? kind = view.kind;
  return kind == null ? PhosphorIconsFill.star : favoriteKindIcon(kind);
}

const PhosphorIconData favoriteMissingIcon = PhosphorIconsFill.imageBroken;
