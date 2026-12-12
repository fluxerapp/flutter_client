import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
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
    return Row(
      spacing: context.layout.s2,
      children: <Widget>[
        Expanded(
          child: PickerSearchInput.inline(
            controller: controller,
            hintText: l10n.favoriteItemsSearchPlaceholder,
            focusNode: focusNode,
            onActivated: onSearchActivated,
            autofocus: autofocus,
          ),
        ),
        _MenuButton(
          label: l10n.favoriteItemsOptions,
          open: menuOpen,
          onOpen: onOpenMenu,
        ),
      ],
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.label,
    required this.open,
    required this.onOpen,
  });

  static const double _kSize = 44;
  static const double _kIconSize = 20;

  final String label;
  final bool open;
  final ValueChanged<Rect> onOpen;

  void _open(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    onOpen(box.localToGlobal(Offset.zero) & box.size);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusMd;
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: Builder(
        builder: (BuildContext anchorContext) => FluxerTappable(
          onTap: () => _open(anchorContext),
          expanded: open,
          semanticLabel: label,
          excludeChildSemantics: true,
          focusRingRadius: radius,
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool hovered = states.contains(WidgetState.hovered);
            final Color background = open
                ? colors.backgroundModifierSelected
                : hovered
                ? colors.backgroundModifierHover
                : Colors.transparent;
            return AnimatedContainer(
              duration: context.motion.fast,
              width: _kSize,
              height: _kSize,
              decoration: BoxDecoration(
                color: background,
                borderRadius: radius,
              ),
              alignment: Alignment.center,
              child: PhosphorIcon(
                PhosphorIconsBold.dotsThree,
                size: _kIconSize,
                color: open || hovered
                    ? colors.textPrimary
                    : colors.textPrimaryMuted,
              ),
            );
          },
        ),
      ),
    );
  }
}
