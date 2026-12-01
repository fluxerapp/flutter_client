import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageMetaItem extends StatelessWidget {
  const VoiceStageMetaItem({
    required this.icon,
    required this.label,
    this.style,
    this.gap,
    super.key,
  });

  static const double iconSize = 14;
  static const double _kFontSize = 13;

  final IconData icon;
  final String label;
  final TextStyle? style;
  final double? gap;

  @override
  Widget build(BuildContext context) {
    final TextStyle resolved =
        style ??
        context.textStyles.bodySmall.copyWith(
          color: context.colors.textTertiary,
          fontSize: _kFontSize,
          height: 18 / _kFontSize,
        );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: gap ?? context.layout.s1,
      children: <Widget>[
        Icon(icon, size: iconSize, color: resolved.color),
        Flexible(
          child: Text(
            label,
            style: resolved,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
