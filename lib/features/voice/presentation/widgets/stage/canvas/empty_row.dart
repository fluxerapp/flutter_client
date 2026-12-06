import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageEmptyRow extends StatelessWidget {
  const VoiceStageEmptyRow({required this.text, this.start = false, super.key});

  final String text;
  final bool start;

  static const double _kFontSize = 14;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.layout.s4,
        start ? context.layout.s2 : 0,
        context.layout.s4,
        0,
      ),
      child: Align(
        alignment: start ? AlignmentDirectional.topStart : Alignment.center,
        child: Text(
          text,
          textAlign: start ? TextAlign.start : TextAlign.center,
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
