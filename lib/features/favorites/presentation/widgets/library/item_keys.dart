import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesLibraryItemActions {
  const FavoritesLibraryItemActions({
    required this.onActivate,
    required this.onMenu,
    required this.onLongPress,
    required this.onRename,
    required this.onRemove,
  });

  final void Function(FavoriteItem item, {required bool shift}) onActivate;
  final void Function(FavoriteItem item, {Rect? anchor, Offset? position})
  onMenu;
  final ValueChanged<FavoriteItem> onLongPress;
  final ValueChanged<FavoriteItem> onRename;
  final ValueChanged<FavoriteItem> onRemove;
}

Widget favoritesLibraryItemKeys({
  required FavoriteItem item,
  required bool selecting,
  required FavoritesLibraryItemActions actions,
  required Widget child,
}) => Focus(
  canRequestFocus: false,
  skipTraversal: true,
  onKeyEvent: (FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || selecting) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final bool command = isMacOsKeybindPlatform
        ? HardwareKeyboard.instance.isMetaPressed
        : HardwareKeyboard.instance.isControlPressed;
    if (key == LogicalKeyboardKey.f2) {
      actions.onRename(item);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.delete ||
        (key == LogicalKeyboardKey.backspace && command)) {
      actions.onRemove(item);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  },
  child: child,
);

Map<CustomSemanticsAction, VoidCallback> favoritesLibrarySemanticsActions(
  FluxerLocalizations l10n,
  FavoriteItem item,
  FavoritesLibraryItemActions actions,
) => <CustomSemanticsAction, VoidCallback>{
  CustomSemanticsAction(label: l10n.favoriteItemsMore): () =>
      actions.onMenu(item),
  CustomSemanticsAction(label: l10n.favoriteItemsRename): () =>
      actions.onRename(item),
  CustomSemanticsAction(label: l10n.favoriteItemsRemoveFromFavorites): () =>
      actions.onRemove(item),
};
