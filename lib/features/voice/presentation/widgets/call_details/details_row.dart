import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

enum DetailsRowTone { neutral, good, warning }

class CallDetailsRow extends StatelessWidget {
  const CallDetailsRow({
    required this.icon,
    required this.label,
    this.detail,
    this.tone = DetailsRowTone.neutral,
    this.onTap,
    this.action,
    super.key,
  });

  static const double _kMinHeight = 38;
  static const double _kIconBox = 28;
  static const double _kIconSize = 16;
  static const double _kChevronSize = 14;
  static const double _kLabelSize = 13;
  static const double _kDetailSize = 12;

  final PhosphorIconData icon;
  final String label;
  final String? detail;
  final DetailsRowTone tone;
  final VoidCallback? onTap;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onTap = this.onTap;
    if (onTap == null) {
      return MergeSemantics(child: _content(context, hovered: false));
    }
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: <String>[label, ?detail].join(', '),
      excludeChildSemantics: true,
      focusRingRadius: _radius(context),
      builder: (BuildContext context, Set<WidgetState> states) =>
          _content(context, hovered: states.contains(WidgetState.hovered)),
    );
  }

  BorderRadius _radius(BuildContext context) =>
      FluxerBottomSheet.isInSheet(context)
      ? context.layout.radiusXl
      : context.layout.radiusMd;

  Widget _content(BuildContext context, {required bool hovered}) {
    final colors = context.colors;
    final layout = context.layout;
    final (Color color, double fill) = switch (tone) {
      DetailsRowTone.neutral => (colors.textSecondary, 0.12),
      DetailsRowTone.good => (colors.statusOnline, 0.16),
      DetailsRowTone.warning => (colors.statusWarning, 0.16),
    };
    return AnimatedContainer(
      duration: context.motion.fast,
      constraints: BoxConstraints(
        minHeight: usesDesktopPointerUi(context)
            ? _kMinHeight
            : kMinInteractiveDimension,
      ),
      padding: EdgeInsets.symmetric(horizontal: layout.s2, vertical: 3),
      decoration: BoxDecoration(
        color: hovered
            ? colors.backgroundModifierHover
            : colors.backgroundModifierHover.withValues(alpha: 0),
        borderRadius: _radius(context),
      ),
      child: Row(
        spacing: layout.s2,
        children: <Widget>[
          Container(
            width: _kIconBox,
            height: _kIconBox,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fluxerCssColorMix(color, Colors.transparent, fill),
              borderRadius: FluxerBottomSheet.isInSheet(context)
                  ? layout.radiusLg
                  : layout.radiusMd,
            ),
            child: PhosphorIcon(icon, size: _kIconSize, color: color),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: _kLabelSize,
                    height: 18 / _kLabelSize,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
                if (detail case final String detail)
                  Text(
                    detail,
                    maxLines: usesDesktopPointerUi(context) ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.timestamp.copyWith(
                      fontSize: _kDetailSize,
                      height: 16 / _kDetailSize,
                      color: colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          ?action,
          if (onTap != null)
            PhosphorIcon(
              Directionality.of(context) == TextDirection.rtl
                  ? PhosphorIconsBold.caretLeft
                  : PhosphorIconsBold.caretRight,
              size: _kChevronSize,
              color: colors.textTertiary,
            ),
        ],
      ),
    );
  }
}
