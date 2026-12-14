import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/badge.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/thumbnail.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/item_keys.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/preview_thumb.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesLibraryTile extends StatelessWidget {
  const FavoritesLibraryTile({
    required this.item,
    required this.open,
    required this.menuOpen,
    required this.selecting,
    required this.checked,
    required this.touch,
    required this.actions,
    super.key,
  });

  static const double _kGlyph = 28;
  static const double _kNameHeight = 18;

  final FavoriteItem item;
  final bool open;
  final bool menuOpen;
  final bool selecting;
  final bool checked;
  final bool touch;
  final FavoritesLibraryItemActions actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return favoritesLibraryItemKeys(
      item: item,
      selecting: selecting,
      actions: actions,
      child: FluxerTappable(
        onTap: () => actions.onActivate(
          item,
          shift: HardwareKeyboard.instance.isShiftPressed,
        ),
        onLongPress: touch ? () => actions.onLongPress(item) : null,
        onSecondaryTapUp: touch
            ? null
            : (TapUpDetails details) =>
                  actions.onMenu(item, position: details.globalPosition),
        checked: selecting ? checked : null,
        expanded: selecting || touch ? null : open,
        button: !selecting,
        semanticLabel: item.name,
        semanticValue: favoriteMetaLine(l10n, item),
        customSemanticsActions: favoritesLibrarySemanticsActions(
          l10n,
          item,
          actions,
        ),
        excludeChildSemantics: true,
        focusRingRadius: layout.radiusLg,
        focusRingOutset: -2,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered) && !touch;
          final Color background = checked
              ? colors.surfaceInteractiveSelectedBg
              : hovered || open || menuOpen
              ? colors.backgroundModifierHover
              : Colors.transparent;
          return AnimatedContainer(
            duration: context.motion.fast,
            padding: EdgeInsets.all(layout.s1),
            decoration: BoxDecoration(
              color: background,
              borderRadius: layout.radiusLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: layout.s1,
              children: <Widget>[
                AspectRatio(
                  aspectRatio: 1,
                  child: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) =>
                            Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                FavoritePreviewThumb(
                                  item: item,
                                  selecting: selecting,
                                  borderRadius: layout.radiusMd,
                                  child: Opacity(
                                    opacity: item.isUnavailable ? 0.45 : 1,
                                    child: FavoriteThumb(
                                      item: item,
                                      size: constraints.maxWidth,
                                      glyphSize: _kGlyph,
                                      borderRadius: layout.radiusMd,
                                      background: colors.backgroundSecondary,
                                    ),
                                  ),
                                ),
                                if (!selecting) FavoriteBadge(item: item),
                                if (selecting)
                                  PositionedDirectional(
                                    top: layout.s1,
                                    start: layout.s1,
                                    child: IgnorePointer(
                                      child: FluxerCheckbox(
                                        value: checked,
                                        onChanged: (_) {},
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                  ),
                ),
                SizedBox(
                  height: _kNameHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.timestamp.copyWith(
                        color: colors.textPrimaryMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: _kNameHeight / 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
