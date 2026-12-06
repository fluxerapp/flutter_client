import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageDialogIntro extends StatelessWidget {
  const VoiceStageDialogIntro({
    required this.title,
    required this.text,
    this.textSize = 15,
    this.textMaxWidth,
    this.bottomPadding = 8,
    super.key,
  });

  final String title;
  final String text;
  final double textSize;
  final double? textMaxWidth;
  final double bottomPadding;

  static const double _kGap = 8;
  static const double _kTop = 20;
  static const double _kSide = 24;
  static const double _kTitleSize = 20;
  static const double _kTitleLineHeight = 24;
  static const double _kTextLineHeight = 20;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.fromLTRB(_kSide, _kTop, _kSide, bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: _kGap,
        children: <Widget>[
          Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.bodyMedium.copyWith(
                color: colors.textPrimary,
                fontSize: _kTitleSize,
                fontWeight: FontWeight.w700,
                height: _kTitleLineHeight / _kTitleSize,
              ),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: textMaxWidth ?? double.infinity,
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: context.textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                fontSize: textSize,
                fontWeight: FontWeight.w400,
                height: _kTextLineHeight / textSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
