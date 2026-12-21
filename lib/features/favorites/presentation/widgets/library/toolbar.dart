import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/library_layout.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/layout_toggle.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

class FavoritesLibraryToolbar extends StatelessWidget {
  const FavoritesLibraryToolbar({
    required this.queryController,
    required this.onQuery,
    required this.kinds,
    required this.kind,
    required this.onKind,
    required this.sort,
    required this.onSort,
    required this.layout,
    required this.onLayout,
    required this.selecting,
    required this.onToggleSelecting,
    required this.onUpload,
    required this.onAddLink,
    required this.touch,
    super.key,
  });

  static const double _kNarrow = 640;
  static const double _kSelectWidth = 160;
  static const double _kSelectSlot = 72;

  final TextEditingController queryController;
  final ValueChanged<String> onQuery;
  final List<sdk.FavoriteKind> kinds;
  final sdk.FavoriteKind? kind;
  final ValueChanged<sdk.FavoriteKind?> onKind;
  final FavoriteSort sort;
  final ValueChanged<FavoriteSort> onSort;
  final FavoritesLibraryLayout layout;
  final ValueChanged<FavoritesLibraryLayout> onLayout;
  final bool selecting;
  final VoidCallback onToggleSelecting;
  final VoidCallback onUpload;
  final VoidCallback onAddLink;
  final bool touch;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double gap = context.layout.s2;
    final Widget search = FluxerInput(
      controller: queryController,
      hint: l10n.favoriteItemsSearchPlaceholder,
      semanticHint: l10n.favoriteItemsSearchPlaceholder,
      prefixIcon: const PhosphorIcon(
        PhosphorIconsBold.magnifyingGlass,
        size: 16,
      ),
      textInputAction: TextInputAction.search,
      onChanged: onQuery,
    );
    final Widget typeSelect = FluxerSelect<sdk.FavoriteKind?>(
      semanticLabel: l10n.favoriteItemsType,
      sheetTitle: l10n.favoriteItemsType,
      value: kind,
      enableSearch: false,
      stretch: true,
      density: touch
          ? FluxerSelectDensity.regular
          : FluxerSelectDensity.compact,
      items: <FluxerSelectItem<sdk.FavoriteKind?>>[
        FluxerSelectItem<sdk.FavoriteKind?>(
          value: null,
          label: l10n.favoriteItemsAllTypes,
        ),
        for (final sdk.FavoriteKind entry in kinds)
          FluxerSelectItem<sdk.FavoriteKind?>(
            value: entry,
            label: favoriteKindFilterLabel(l10n, entry),
          ),
      ],
      onChanged: onKind,
    );
    final Widget sortSelect = FluxerSelect<FavoriteSort>(
      semanticLabel: l10n.favoriteItemsSortBy,
      sheetTitle: l10n.favoriteItemsSortBy,
      value: sort,
      enableSearch: false,
      stretch: true,
      density: touch
          ? FluxerSelectDensity.regular
          : FluxerSelectDensity.compact,
      items: <FluxerSelectItem<FavoriteSort>>[
        for (final FavoriteSort entry in FavoriteSort.values)
          FluxerSelectItem<FavoriteSort>(
            value: entry,
            label: favoriteSortLabel(l10n, entry),
          ),
      ],
      onChanged: onSort,
    );
    final Widget toggle = FavoritesLayoutToggle(
      value: layout,
      onChanged: onLayout,
      touch: touch,
    );
    final Widget selectButton = ConstrainedBox(
      constraints: const BoxConstraints(minWidth: _kSelectSlot),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        widthFactor: 1,
        child: FluxerButton.secondary(
          label: selecting ? l10n.favoriteItemsDone : l10n.favoriteItemsSelect,
          size: touch ? FluxerButtonSize.compact : FluxerButtonSize.small,
          fitContent: true,
          onPressed: onToggleSelecting,
        ),
      ),
    );
    final FluxerButtonSize buttonSize = touch
        ? FluxerButtonSize.compact
        : FluxerButtonSize.small;
    final Widget uploadButton = FluxerButton.secondary(
      label: l10n.favoriteItemsUploadFiles,
      size: buttonSize,
      fitContent: true,
      onPressed: onUpload,
    );
    final Widget linkButton = FluxerButton.secondary(
      label: l10n.favoriteItemsAddFromLinks,
      size: buttonSize,
      fitContent: true,
      onPressed: onAddLink,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool narrow = touch || constraints.maxWidth < _kNarrow;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: gap,
          children: <Widget>[
            search,
            if (narrow) ...<Widget>[
              Row(
                spacing: gap,
                children: <Widget>[
                  Expanded(child: typeSelect),
                  Expanded(child: sortSelect),
                ],
              ),
              Row(children: <Widget>[toggle, const Spacer(), selectButton]),
              Row(
                spacing: gap,
                children: <Widget>[
                  Expanded(
                    child: FluxerButton.secondary(
                      label: l10n.favoriteItemsUploadFiles,
                      size: buttonSize,
                      onPressed: onUpload,
                    ),
                  ),
                  Expanded(
                    child: FluxerButton.secondary(
                      label: l10n.favoriteItemsAddFromLinks,
                      size: buttonSize,
                      onPressed: onAddLink,
                    ),
                  ),
                ],
              ),
            ] else
              OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: gap,
                overflowSpacing: gap,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: gap,
                    children: <Widget>[
                      SizedBox(width: _kSelectWidth, child: typeSelect),
                      SizedBox(width: _kSelectWidth, child: sortSelect),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: gap,
                    children: <Widget>[
                      toggle,
                      uploadButton,
                      linkButton,
                      selectButton,
                    ],
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
