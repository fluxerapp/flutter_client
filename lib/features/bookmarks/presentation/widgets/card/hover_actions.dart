import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarkHoverActions extends StatelessWidget {
  const BookmarkHoverActions({
    required this.onRemove,
    required this.onMore,
    this.onJump,
    super.key,
  });

  final VoidCallback? onJump;
  final VoidCallback onRemove;
  final ValueChanged<Rect> onMore;

  static const double _kGap = 4;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoidCallback? jump = onJump;
    return FluxerConstrainedUiTextScale(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _kGap,
        children: <Widget>[
          if (jump != null)
            _ActionButton(
              semanticLabel: l10n.notificationsJump,
              onPressed: (_) => jump(),
              child: Text(l10n.notificationsJump),
            ),
          FluxerTooltip(
            message: l10n.savedMessagesRemoveTooltip,
            excludeFromSemantics: true,
            child: _ActionButton(
              semanticLabel: l10n.savedMessagesRemoveTooltip,
              onPressed: (_) => onRemove(),
              child: const Icon(PhosphorIconsBold.x),
            ),
          ),
          FluxerTooltip(
            message: l10n.a11yMoreOptions,
            excludeFromSemantics: true,
            child: _ActionButton(
              semanticLabel: l10n.a11yMoreOptions,
              onPressed: onMore,
              child: const Icon(PhosphorIconsBold.dotsThree),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.semanticLabel,
    required this.onPressed,
    required this.child,
  });

  final String semanticLabel;
  final ValueChanged<Rect> onPressed;
  final Widget child;

  static const double _kSize = 24;
  static const double _kIconSize = 16;
  static const double _kTextPadding = 8;
  static const double _kTextFontSize = 11;
  static const double _kTextLineHeight = 20;
  static const double _kHoverScale = 1.035;

  void _press(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      onPressed(box.localToGlobal(Offset.zero) & box.size);
      return;
    }
    onPressed(Rect.zero);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusSm;
    final bool isText = child is Text;
    return Builder(
      builder: (BuildContext buttonContext) => FluxerTappable(
        semanticLabel: semanticLabel,
        excludeChildSemantics: true,
        focusRingRadius: radius,
        onTap: () => _press(buttonContext),
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool active =
              states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.focused);
          final Color foreground = active
              ? colors.textPrimary
              : colors.textPrimaryMuted;
          return Transform.scale(
            scale: states.contains(WidgetState.hovered) ? _kHoverScale : 1,
            child: Container(
              constraints: const BoxConstraints(
                minWidth: _kSize,
                minHeight: _kSize,
              ),
              padding: isText
                  ? const EdgeInsets.symmetric(horizontal: _kTextPadding)
                  : EdgeInsets.zero,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.backgroundPrimary,
                borderRadius: radius,
              ),
              child: IconTheme.merge(
                data: IconThemeData(size: _kIconSize, color: foreground),
                child: DefaultTextStyle.merge(
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: _kTextFontSize,
                    height: _kTextLineHeight / _kTextFontSize,
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                  maxLines: 1,
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
