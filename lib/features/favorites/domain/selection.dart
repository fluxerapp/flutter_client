import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';

class FavoriteItemSelection {
  const FavoriteItemSelection({required this.item, required this.autoSend});

  final FavoriteItem item;
  final bool autoSend;
}
