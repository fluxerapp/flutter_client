import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageSpeakerBackdrop extends StatelessWidget {
  const VoiceStageSpeakerBackdrop({
    required this.avatarColor,
    this.borderRadius,
    this.border,
    this.width,
    this.height,
    this.child,
    super.key,
  });

  final int? avatarColor;
  final BorderRadius? borderRadius;
  final BoxBorder? border;
  final double? width;
  final double? height;
  final Widget? child;

  static const double _kLightMix = 0.18;
  static const double _kDarkMix = 0.24;

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color surface = light
        ? context.colors.backgroundSecondary
        : context.colors.backgroundTertiary;
    final int? avatarColor = this.avatarColor;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: avatarColor == null
            ? surface
            : fluxerCssColorMix(
                Color(0xFF000000 | avatarColor),
                surface,
                light ? _kLightMix : _kDarkMix,
              ),
        borderRadius: borderRadius,
        border: border,
      ),
      child: child,
    );
  }
}
