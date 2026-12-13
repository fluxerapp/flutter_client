import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollInfoLine extends StatelessWidget {
  const PollInfoLine({
    required this.icon,
    required this.text,
    required this.color,
    this.fontSize = 14,
    this.lineHeight = 17.5,
    this.iconSize = 16,
    this.iconTop = 1,
    this.iconTooltip,
    super.key,
  });

  static const double _kGap = 6;

  final IconData icon;
  final String text;
  final Color color;
  final double fontSize;
  final double lineHeight;
  final double iconSize;
  final double iconTop;
  final String? iconTooltip;

  @override
  Widget build(BuildContext context) {
    final String? tooltip = iconTooltip;
    final Widget glyph = Padding(
      padding: EdgeInsetsDirectional.only(top: iconTop),
      child: PhosphorIcon(icon, size: iconSize, color: color),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _kGap,
      children: <Widget>[
        if (tooltip == null)
          ExcludeSemantics(child: glyph)
        else
          Semantics(
            container: true,
            image: true,
            child: FluxerTooltip(
              message: tooltip,
              showOnTouchTap: true,
              child: ExcludeSemantics(child: glyph),
            ),
          ),
        Flexible(
          child: Text(
            text,
            style: context.textStyles.bodySmall.copyWith(
              color: color,
              fontSize: fontSize,
              fontWeight: FontWeight.w400,
              height: lineHeight / fontSize,
            ),
          ),
        ),
      ],
    );
  }
}
