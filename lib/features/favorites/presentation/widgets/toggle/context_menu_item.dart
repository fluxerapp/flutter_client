import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/toggle_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoriteToggleContextMenuItem extends ConsumerWidget {
  const FavoriteToggleContextMenuItem({
    required this.target,
    required this.onClose,
    super.key,
  });

  final FavoriteTarget target;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool favorited = watchFavoriteItem(ref, target) != null;
    return ContextMenuItem(
      label: favorited
          ? l10n.favoriteItemsRemoveFromFavorites
          : l10n.favoriteItemsAddToFavorites,
      icon: favorited ? PhosphorIconsFill.star : PhosphorIconsBold.star,
      onTap: () {
        toggleFavoriteTarget(ref, l10n, target);
        onClose();
      },
    );
  }
}
