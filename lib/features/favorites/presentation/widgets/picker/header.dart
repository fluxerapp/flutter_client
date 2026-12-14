import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesPickerHeader extends StatelessWidget {
  const FavoritesPickerHeader({
    required this.controller,
    required this.menuOpen,
    required this.onOpenMenu,
    this.focusNode,
    this.onSearchActivated,
    this.autofocus = false,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final VoidCallback? onSearchActivated;
  final bool menuOpen;
  final bool autofocus;
  final ValueChanged<Rect> onOpenMenu;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return PickerSearchInput.inline(
      controller: controller,
      hintText: l10n.favoriteItemsSearchPlaceholder,
      focusNode: focusNode,
      onActivated: onSearchActivated,
      autofocus: autofocus,
      trailingAddon: PickerSearchAddonButton(
        icon: PhosphorIconsBold.slidersHorizontal,
        label: l10n.favoriteItemsOptions,
        hasPopup: true,
        active: menuOpen,
        onPressed: onOpenMenu,
      ),
    );
  }
}
