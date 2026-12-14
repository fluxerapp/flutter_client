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
  static const int _kLabelFlex = 3;
  static const int _kValueFlex = 2;

  final String label;
  final String value;
  final Color? valueColor;
  final Widget? valueIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final Widget? valueIcon = this.valueIcon;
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
          child: Row(
            spacing: layout.s3,
            children: <Widget>[
              Expanded(
                flex: _kLabelFlex,
                child: Text(
                  label,
                  style: context.textStyles.bodySmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                    height: _kLineHeight,
                  ),
                ),
              ),
              Expanded(
                flex: _kValueFlex,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: layout.s1,
                  children: <Widget>[
                    if (valueIcon != null) ExcludeSemantics(child: valueIcon),
                    Flexible(
                      child: Text(
                        value,
                        textAlign: TextAlign.end,
                        style: context.textStyles.bodySmall.copyWith(
                          color: valueColor ?? colors.textPrimaryMuted,
                          height: _kLineHeight,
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
    );
  }
}
