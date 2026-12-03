import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageEmptyRow extends StatelessWidget {
  const VoiceStageEmptyRow({required this.text, super.key});

  final String text;

  static const double _kFontSize = 14;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.textStyles.bodyMedium.copyWith(
            color: context.colors.textTertiary,
            fontSize: _kFontSize,
            height: 18 / _kFontSize,
          ),
        ),
      ),
    );
  }
}
