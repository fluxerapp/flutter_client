import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/thumbnail.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesInspector extends StatelessWidget {
  const FavoritesInspector({required this.item, super.key});

  static const double _kHeight = 48;
  static const double _kThumbSize = 32;
  static const double _kGlyphSize = 16;

  final FavoriteItem? item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FavoriteItem? item = this.item;
    return ExcludeSemantics(
      child: Container(
        constraints: const BoxConstraints(minHeight: _kHeight),
        padding: EdgeInsets.symmetric(horizontal: layout.s4),
        decoration: BoxDecoration(
          color: colors.backgroundPrimary,
          border: Border(
            top: BorderSide(color: colors.backgroundModifierAccent),
          ),
        ),
        child: item == null
            ? null
            : Row(
                spacing: layout.s2,
                children: <Widget>[
                  FavoriteThumb(
                    item: item,
                    size: _kThumbSize,
                    glyphSize: _kGlyphSize,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: <Widget>[
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: colors.textPrimary,
                            fontSize: 16,
                            height: 1.2,
                          ),
                        ),
                        Text(
                          favoritePickerMetaLine(
                            FluxerLocalizations.of(context),
                            item,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.timestamp.copyWith(
                            color: colors.textPrimaryMuted,
                            fontSize: 12,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
