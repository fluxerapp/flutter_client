import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundPickerStatus extends StatelessWidget {
  static const double _kCircleSize = 64;
  static const double _kIconSize = 30;
  static const double _kGap = 14;

  const SoundPickerStatus({required this.icon, required this.text, super.key});

  final PhosphorIconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    return Column(
      spacing: _kGap,
      children: <Widget>[
        Container(
          width: _kCircleSize,
          height: _kCircleSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.backgroundModifierHover,
          ),
          child: PhosphorIcon(
            icon,
            size: _kIconSize,
            color: colors.textTertiary,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: context.textStyles.bodyMedium.copyWith(
            fontSize: 15,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
