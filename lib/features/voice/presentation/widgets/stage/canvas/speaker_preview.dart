import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageSpeakerPreview extends StatelessWidget {
  const VoiceStageSpeakerPreview({required this.avatars, super.key});

  final List<Widget> avatars;

  static const double _kAvatarSize = 24;
  static const double _kOverlap = -4;
  static const double _kRing = 2;
  static const int _kLimit = 10;

  @override
  Widget build(BuildContext context) {
    return FluxerAvatarStack(
      avatars: avatars.take(_kLimit).toList(),
      size: _kAvatarSize,
      overlap: _kOverlap,
      outlineWidth: _kRing,
      outlineColor: VoiceStageSurface.kCanvas,
    );
  }
}
