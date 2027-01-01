import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetWarning extends StatelessWidget {
  const VoiceJoinSheetWarning({required this.message, super.key});

  final String message;

  static const double _kIconSize = 20;
  static const double _kGap = 10;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.dangerTintFill,
          borderRadius: context.layout.radiusXl,
        ),
        child: Padding(
          padding: EdgeInsets.all(context.layout.s3),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: _kGap,
            children: <Widget>[
              ExcludeSemantics(
                child: PhosphorIcon(
                  PhosphorIconsFill.warningCircle,
                  size: _kIconSize,
                  color: context.colors.dangerTintForeground,
                ),
              ),
              Expanded(
                child: Text(
                  message,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
