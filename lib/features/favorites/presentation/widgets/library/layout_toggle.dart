import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/library_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesLayoutToggle extends StatelessWidget {
  const FavoritesLayoutToggle({
    required this.value,
    required this.onChanged,
    this.touch = false,
    super.key,
  });

  static const double _kHeight = 32;
  static const double _kTouchHeight = 40;
  static const double _kRadius = 8;

  final FavoritesLibraryLayout value;
  final ValueChanged<FavoritesLibraryLayout> onChanged;
  final bool touch;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final BorderSide side = BorderSide(color: colors.backgroundHeaderSecondary);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.favoriteItemsLayout,
      child: Container(
        height: touch ? _kTouchHeight : _kHeight,
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          borderRadius: BorderRadius.circular(_kRadius),
          border: Border.fromBorderSide(side),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_kRadius - 1),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (final FavoritesLibraryLayout option
                  in FavoritesLibraryLayout.values) ...<Widget>[
                if (option != FavoritesLibraryLayout.values.first)
                  VerticalDivider(width: 1, thickness: 1, color: side.color),
                _Option(
                  label: option == FavoritesLibraryLayout.grid
                      ? l10n.favoriteItemsGridView
                      : l10n.favoriteItemsListView,
                  selected: option == value,
                  onTap: () => onChanged(option),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  static const Duration _kFade = Duration(milliseconds: 120);

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Duration duration = context.motion.fast < _kFade
        ? context.motion.fast
        : _kFade;
    return FluxerTappable(
      onTap: onTap,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      semanticLabel: label,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> _) {
        return AnimatedContainer(
          duration: duration,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          color: selected ? colors.backgroundTertiary : Colors.transparent,
          child: Text(
            label,
            style: context.textStyles.bodyMedium.copyWith(
              color: selected ? colors.textPrimary : colors.textPrimaryMuted,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
        );
      },
    );
  }
}
