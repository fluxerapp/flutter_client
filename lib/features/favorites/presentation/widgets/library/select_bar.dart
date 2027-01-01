import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/library_selection.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesSelectBar extends StatelessWidget {
  const FavoritesSelectBar({
    required this.selection,
    required this.onExport,
    required this.onRemove,
    required this.touch,
    super.key,
  });

  static const double _kNarrow = 640;

  final FavoritesLibrarySelection selection;
  final VoidCallback onExport;
  final VoidCallback onRemove;
  final bool touch;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Radius radius = layout.radiusLg.topLeft;
    return ListenableBuilder(
      listenable: selection,
      builder: (BuildContext context, Widget? _) {
        final int count = selection.count;
        final FluxerButtonSize size = touch
            ? FluxerButtonSize.regular
            : FluxerButtonSize.small;
        final Widget summary = Row(
          spacing: layout.s3,
          children: <Widget>[
            MergeSemantics(
              child: Semantics(
                label: l10n.favoriteItemsSelectAll,
                child: FluxerCheckbox(
                  value: selection.allChecked,
                  indeterminate: selection.someChecked,
                  onChanged: (_) => selection.toggleAll(),
                ),
              ),
            ),
            Flexible(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  l10n.favoriteItemsSelectedCount(count),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
        final Widget export = FluxerButton.secondary(
          label: l10n.favoriteItemsExportSelected,
          size: size,
          fitContent: true,
          onPressed: count == 0 ? null : onExport,
        );
        final Widget remove = FluxerButton.dangerPrimary(
          label: l10n.favoriteItemsRemoveFromFavorites,
          size: size,
          fitContent: !touch,
          onPressed: count == 0 ? null : onRemove,
        );
        return Container(
          padding: EdgeInsets.fromLTRB(
            layout.s3,
            layout.s3,
            layout.s3,
            layout.s4 + (touch ? MediaQuery.paddingOf(context).bottom : 0),
          ),
          decoration: BoxDecoration(
            color: fluxerFloatingSurfaceBackground(context),
            borderRadius: BorderRadius.vertical(top: radius),
            border: Border.all(color: colors.backgroundModifierAccent),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: light ? 0.1 : 0.24),
                blurRadius: 16,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (touch || constraints.maxWidth < _kNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: layout.s3,
                  children: <Widget>[
                    summary,
                    Row(
                      spacing: layout.s2,
                      children: <Widget>[
                        export,
                        Expanded(child: remove),
                      ],
                    ),
                  ],
                );
              }
              return Row(
                spacing: layout.s3,
                children: <Widget>[
                  Expanded(child: summary),
                  Wrap(spacing: layout.s2, children: <Widget>[export, remove]),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
