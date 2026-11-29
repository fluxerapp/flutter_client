import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';

const double _kRingWidth = 2;

class VoiceParticipantSpeakingAvatar extends StatelessWidget {
  const VoiceParticipantSpeakingAvatar({
    required this.userId,
    required this.avatarUrl,
    required this.displayName,
    required this.speaking,
    this.size = 24,
    super.key,
  });

  final String userId;
  final String? avatarUrl;
  final String displayName;
  final bool speaking;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          FluxerAvatar.user(
            userId: userId,
            imageUrl: avatarUrl,
            fallbackText: displayName,
            size: size,
            showStatus: false,
          ),
          if (speaking)
            Positioned(
              left: -_kRingWidth,
              top: -_kRingWidth,
              right: -_kRingWidth,
              bottom: -_kRingWidth,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: context.colors.statusOnline,
                      width: _kRingWidth,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
