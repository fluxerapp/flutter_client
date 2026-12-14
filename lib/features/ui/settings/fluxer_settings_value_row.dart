import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerSettingsValueRow extends StatelessWidget {
  const FluxerSettingsValueRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.valueIcon,
    super.key,
  });

  static const double _kVerticalPadding = 12;
  static const double _kLineHeight = 1.35;
  static const double _kValueMaxWidthFactor = 0.65;

  final String label;
  final String value;
  final Color? valueColor;
  final Widget? valueIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final textStyle = context.textStyles.bodySmall.copyWith(
      height: _kLineHeight,
    );
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: layout.settingsSwitchRowMinHeight,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: layout.groupRowInset,
            vertical: _kVerticalPadding,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) => Row(
              spacing: layout.s3,
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    style: textStyle.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth * _kValueMaxWidthFactor,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: layout.s1,
                    children: <Widget>[
                      if (valueIcon case final icon?)
                        ExcludeSemantics(child: icon),
                      Flexible(
                        child: Text(
                          value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: textStyle.copyWith(
                            color: valueColor ?? colors.textPrimaryMuted,
                          ),
                        ),
                      ),
                    ],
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
