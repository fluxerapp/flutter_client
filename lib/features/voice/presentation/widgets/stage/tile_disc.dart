import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/status_disc.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageTileDisc extends StatelessWidget {
  const VoiceStageTileDisc({
    required this.icon,
    this.danger = false,
    super.key,
  });

  final IconData icon;
  final bool danger;

  static const double _kAlpha = 0.72;

  @override
  Widget build(BuildContext context) {
    return VoiceStageStatusDisc(
      icon: icon,
      color: danger
          ? context.colors.statusDanger
          : context.colors.textSecondary,
      background: VoiceStageSurface.kCanvas.withValues(alpha: _kAlpha),
    );
  }
}
