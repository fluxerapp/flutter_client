import 'dart:ui';

import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceStageDialogCloseButton extends StatelessWidget {
  const VoiceStageDialogCloseButton({required this.onTap, super.key});

  final VoidCallback onTap;

  static const double inset = 12;
  static const double _kSize = 40;
  static const double _kIconSize = 22;
  static const double _kBlur = 10;
  static const double _kBorderMix = 0.7;
  static const double _kBorderHoverMix = 0.95;
  static const double _kFillMix = 0.55;
  static const double _kFillHoverMix = 0.75;
  static const Color _kClear = Color(0x00000000);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: FluxerLocalizations.of(context).uiClose,
      excludeChildSemantics: true,
      focusRingRadius: BorderRadius.circular(_kSize / 2),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        return ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: _kBlur, sigmaY: _kBlur),
            child: AnimatedContainer(
              duration: context.motion.fast,
              width: _kSize,
              height: _kSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: fluxerCssColorMix(
                  colors.backgroundSecondary,
                  _kClear,
                  hovered ? _kFillHoverMix : _kFillMix,
                ),
                border: Border.all(
                  color: fluxerCssColorMix(
                    colors.backgroundModifierAccent,
                    _kClear,
                    hovered ? _kBorderHoverMix : _kBorderMix,
                  ),
                ),
              ),
              child: PhosphorIcon(
                PhosphorIconsBold.x,
                size: _kIconSize,
                color: colors.textPrimary,
              ),
            ),
          ),
        );
      },
    );
  }
}
