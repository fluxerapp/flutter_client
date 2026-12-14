import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/toggle_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoriteToggleSheetMenuItem extends ConsumerWidget {
  const FavoriteToggleSheetMenuItem({
    required this.target,
    required this.onClose,
    this.hint,
    super.key,
  });

  final FavoriteTarget target;
  final VoidCallback onClose;
  final String? hint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool favorited = watchFavoriteItem(ref, target) != null;
    return FluxerBottomSheetMenuItem(
      icon: favorited ? PhosphorIconsFill.star : PhosphorIconsBold.star,
      label: favorited
          ? l10n.favoriteItemsRemoveFromFavorites
          : l10n.favoriteItemsAddToFavorites,
      hint: hint,
      onTap: () {
        toggleFavoriteTarget(ref, l10n, target);
        onClose();
      },
    );
  }
}
