import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';

class MediaFavoriteState {
  const MediaFavoriteState({
    required this.favoriteItemTarget,
    required FavoriteItem? favoriteItem,
  }) : isFavorited = favoriteItem != null;

  final FavoriteTarget? favoriteItemTarget;
  final bool isFavorited;

  bool get canFavorite => favoriteItemTarget != null;
}
