import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/picker_view.dart';
import 'package:fluxer_app/features/favorites/utils/kind_icon.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesPickerRail extends StatelessWidget {
  const FavoritesPickerRail({
    required this.views,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const double _kWidth = 46;

  final List<FavoritesPickerView> views;
  final FavoritesPickerView selected;
  final ValueChanged<FavoritesPickerView> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.favoriteItemsTab,
      child: Container(
        width: _kWidth,
        decoration: BoxDecoration(
          color: colors.backgroundPrimary,
          border: BorderDirectional(
            end: BorderSide(color: colors.backgroundModifierAccent),
          ),
        ),
        child: FocusTraversalGroup(
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(
              context,
            ).copyWith(scrollbars: false),
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: layout.s2),
              children: <Widget>[
                for (final FavoritesPickerView view in views)
                  Padding(
                    padding: EdgeInsets.only(bottom: layout.s2),
                    child: Center(
                      child: _RailButton(
                        view: view,
                        label: favoritesPickerViewLabel(l10n, view),
                        active: view == selected,
                        onTap: () => onSelected(view),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({
    required this.view,
    required this.label,
    required this.active,
    required this.onTap,
  });

  static const double _kSize = 32;
  static const double _kIconSize = 20;

  final FavoritesPickerView view;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusMd;
    final PhosphorIconData icon = favoritesPickerViewIcon(view);
    return FluxerTooltip(
      message: label,
      position: FluxerTooltipPosition.left,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onTap,
        selected: active,
        toggled: active,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: radius,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          final Color background = active
              ? colors.backgroundModifierSelected
              : hovered
              ? colors.backgroundModifierHover
              : Colors.transparent;
          return AnimatedContainer(
            duration: context.motion.fast,
            width: _kSize,
            height: _kSize,
            decoration: BoxDecoration(color: background, borderRadius: radius),
            alignment: Alignment.center,
            child: PhosphorIcon(
              icon,
              size: _kIconSize,
              color: active || hovered
                  ? colors.textPrimary
                  : colors.textPrimaryMuted,
            ),
          );
        },
      ),
    );
  }
}
