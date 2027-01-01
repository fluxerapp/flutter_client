import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetJoinButton extends StatelessWidget {
  const VoiceJoinSheetJoinButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  static const double _kHeight = 52;
  static const double _kFontSize = 16;
  static const double _kDisabledTextAlpha = 0.65;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onPressed = this.onPressed;
    if (onPressed != null) {
      return VoiceStageLiveButton(
        label: label,
        onPressed: onPressed,
        height: _kHeight,
        radius: context.layout.radiusXxl.topLeft.x,
        fontSize: _kFontSize,
        expand: true,
      );
    }
    return Semantics(
      container: true,
      button: true,
      enabled: false,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: _kHeight),
        padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
        decoration: BoxDecoration(
          color: context.colors.buttonSecondaryFill,
          borderRadius: context.layout.radiusXxl,
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.channelName.copyWith(
              color: context.colors.buttonSecondaryText.withValues(
                alpha: _kDisabledTextAlpha,
              ),
              fontSize: _kFontSize,
              height: 1.25,
            ),
          ),
        ),
      ),
    );
  }
}
