import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/kind_icon.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoriteKindGlyph extends StatelessWidget {
  const FavoriteKindGlyph({
    required this.item,
    required this.size,
    this.color,
    super.key,
  });

  final FavoriteItem item;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => PhosphorIcon(
    item.isUnavailable ? favoriteMissingIcon : favoriteKindIcon(item.kind),
    size: size,
    color: color,
  );
}
