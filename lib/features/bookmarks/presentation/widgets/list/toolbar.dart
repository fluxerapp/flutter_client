import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarksToolbar extends StatelessWidget {
  const BookmarksToolbar({
    required this.controller,
    required this.mobile,
    required this.page,
    required this.scrolled,
    required this.onlyWithFiles,
    required this.onQueryChanged,
    required this.onToggleFiles,
    this.maxWidth,
    super.key,
  });

  final TextEditingController controller;
  final bool mobile;
  final bool page;
  final bool scrolled;
  final bool onlyWithFiles;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onToggleFiles;
  final double? maxWidth;

  static const double _kTopPadding = 12;
  static const double _kPageTopPadding = 16;
  static const double _kBottomPadding = 8;
  static const double _kDesktopSidePadding = 12;
  static const double _kMobileSidePadding = 16;
  static const double _kGap = 8;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final double side = mobile ? _kMobileSidePadding : _kDesktopSidePadding;
    final double? maxWidth = this.maxWidth;
    final Widget inner = Row(
      spacing: _kGap,
      children: <Widget>[
        Expanded(
          child: PickerSearchInput.inline(
            controller: controller,
            hintText: l10n.bookmarksSearchPlaceholder,
            onChanged: onQueryChanged,
          ),
        ),
        _FilterButton(
          mobile: mobile,
          active: onlyWithFiles,
          label: l10n.bookmarksOnlyWithFiles,
          onPressed: onToggleFiles,
        ),
      ],
    );
    return AnimatedContainer(
      duration: context.motion.fast,
      padding: EdgeInsets.fromLTRB(
        side,
        page ? _kPageTopPadding : _kTopPadding,
        side,
        _kBottomPadding,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: scrolled
                ? colors.backgroundModifierAccent
                : colors.backgroundModifierAccent.withValues(alpha: 0),
          ),
        ),
      ),
      child: maxWidth == null
          ? inner
          : Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: inner,
              ),
            ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.mobile,
    required this.active,
    required this.label,
    required this.onPressed,
  });

  final bool mobile;
  final bool active;
  final String label;
  final VoidCallback onPressed;

  static const double _kDesktopSize = 36;
  static const double _kMobileSize = 44;
  static const double _kIconSize = 20;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusMd;
    final double size = mobile ? _kMobileSize : _kDesktopSize;
    return FluxerTooltip(
      message: label,
      position: FluxerTooltipPosition.below,
      excludeFromSemantics: true,
      child: FluxerTappable(
        semanticLabel: label,
        toggled: active,
        excludeChildSemantics: true,
        focusRingRadius: radius,
        focusRingOutset: -2,
        onTap: onPressed,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          final Color background = active
              ? colors.backgroundModifierSelected
              : hovered
              ? colors.backgroundModifierHover
              : colors.backgroundModifierHover.withValues(alpha: 0);
          return AnimatedContainer(
            duration: context.motion.fast,
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: background, borderRadius: radius),
            child: Icon(
              PhosphorIconsBold.paperclip,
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
