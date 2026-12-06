import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageDialogSheet extends StatelessWidget {
  const VoiceStageDialogSheet({
    required this.icon,
    required this.title,
    required this.text,
    required this.actions,
    this.body,
    super.key,
  });

  final IconData icon;
  final String title;
  final String text;
  final List<Widget> actions;
  final Widget? body;

  static const double _kBadgeSize = 48;
  static const double _kIconSize = 24;
  static const double _kFillMix = 0.76;
  static const Color _kBlack = Color(0xFF000000);
  static const Color _kWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: layout.s4),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Center(
              child: Container(
                width: _kBadgeSize,
                height: _kBadgeSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: fluxerCssColorMix(
                    colors.statusOnline,
                    _kBlack,
                    _kFillMix,
                  ),
                  shape: BoxShape.circle,
                ),
                child: ExcludeSemantics(
                  child: Icon(icon, size: _kIconSize, color: _kWhite),
                ),
              ),
            ),
            SizedBox(height: layout.s3),
            Semantics(
              header: true,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: textStyles.channelName,
              ),
            ),
            SizedBox(height: layout.s1),
            Text(
              text,
              textAlign: TextAlign.center,
              style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
            ),
            if (body != null) ...<Widget>[SizedBox(height: layout.s4), body!],
            SizedBox(height: layout.s4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: layout.s2,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }
}
