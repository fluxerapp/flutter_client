import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/picker_view.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/add_link/dialog.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/copies_status_row.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Future<void> showFavoritesOptionsMenu(
  BuildContext context,
  WidgetRef ref, {
  required Rect anchorRect,
  required FavoriteSort sort,
  required ValueChanged<FavoriteSort> onSort,
  required FavoritesPickerView view,
  required List<FavoritesPickerView> views,
  required ValueChanged<FavoritesPickerView> onView,
  required bool touch,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerActionMenu.showReactive(
    context,
    position: anchorRect.bottomRight,
    anchorRect: anchorRect,
    placement: FluxerDesktopPlacement.belowEnd,
    sheetTitle: l10n.favoriteItemsTab,
    builder: (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) {
      final int total = menuRef.watch(
        favoriteItemsProvider.select((FavoritesCollection c) => c.total),
      );
      final bool copiesAvailable = menuRef.watch(
        favoritesCopiesProvider.select((FavoritesCopiesState s) => s.available),
      );
      void Function() run(void Function() action) => () {
        close();
        action();
      };
      return fluxerMenuGroups(<List<Widget>>[
        <Widget>[
          FluxerMenuSubmenuItem(
            label: l10n.favoriteItemsSortBy,
            hint: touch ? null : favoriteSortLabel(l10n, sort),
            submenuBuilder: (BuildContext _) => <Widget>[
              for (final FavoriteSort option in FavoriteSort.values)
                FluxerMenuRadioItem(
                  label: favoriteSortLabel(l10n, option),
                  isSelected: option == sort,
                  onPressed: run(() => onSort(option)),
                ),
            ],
          ),
          if (touch)
            FluxerMenuSubmenuItem(
              label: l10n.favoriteItemsType,
              submenuBuilder: (BuildContext _) => <Widget>[
                for (final FavoritesPickerView option in views)
                  FluxerMenuRadioItem(
                    label: favoritesPickerViewLabel(l10n, option),
                    isSelected: option == view,
                    onPressed: run(() => onView(option)),
                  ),
              ],
            ),
        ],
        <Widget>[
          FluxerMenuItem(
            label: l10n.favoriteItemsUploadFile,
            icon: PhosphorIconsFill.fileArrowUp,
            onPressed: run(() => unawaited(pickFavoriteUploads(context))),
          ),
          FluxerMenuItem(
            label: l10n.favoriteItemsAddFromLink,
            icon: PhosphorIconsBold.link,
            onPressed: run(() => unawaited(showAddFavoriteLink(context))),
          ),
        ],
        <Widget>[
          FluxerMenuItem(
            label: l10n.favoriteItemsExport,
            icon: PhosphorIconsFill.trayArrowUp,
            enabled: total > 0,
            onPressed: run(() => unawaited(exportFavorites(context))),
          ),
          FluxerMenuItem(
            label: l10n.favoriteItemsImport,
            icon: PhosphorIconsFill.trayArrowDown,
            onPressed: run(() => unawaited(pickAndImportFavorites(context))),
          ),
        ],
        <Widget>[
          FluxerMenuItem(
            label: l10n.favoriteItemsSettings,
            icon: PhosphorIconsFill.gearSix,
            onPressed: run(() => unawaited(openFavoritesSettings(context))),
          ),
        ],
        if (copiesAvailable && !touch)
          <Widget>[
            FluxerMenuCustomItem(
              child: FluxerTappable(
                onTap: run(() => unawaited(openFavoritesSettings(context))),
                focusRingRadius: menuContext.layout.radiusMd,
                builder: (BuildContext _, Set<WidgetState> states) =>
                    ColoredBox(
                      color: states.contains(WidgetState.hovered)
                          ? menuContext.colors.backgroundModifierHover
                          : Colors.transparent,
                      child: const FavoritesCopiesStatusRow(),
                    ),
              ),
            ),
          ],
      ]);
    },
  );
}
