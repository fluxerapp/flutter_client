import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetFaceLabel extends StatelessWidget {
  const VoiceJoinSheetFaceLabel({
    required this.face,
    required this.label,
    super.key,
  });

  final Widget face;
  final String label;

  static const double kFaceSize = 48;
  static const double _kFontSize = 13;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s2,
      children: <Widget>[
        face,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
              fontSize: _kFontSize,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}
