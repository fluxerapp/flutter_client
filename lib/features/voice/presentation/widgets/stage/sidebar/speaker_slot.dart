import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSpeakerSlot extends StatelessWidget {
  const VoiceStageSpeakerSlot({
    required this.speakers,
    required this.iconColor,
    this.speakingUserIds = const <String>{},
    this.ringSpeaking = false,
    super.key,
  });

  final List<StageSpeaker> speakers;
  final Color iconColor;
  final Set<String> speakingUserIds;
  final bool ringSpeaking;

  static const double _kSlotSize = 20;
  static const double _kIconSize = 16;
  static const double _kPairSize = 13;
  static const double _kPairNudge = -1;
  static const double _kPairPad = 1;
  static const double _kRingGap = 1;
  static const double _kRing = 2;

  Widget _avatar(StageSpeaker speaker, double size) => FluxerAvatar.user(
    userId: speaker.userId,
    imageUrl: speaker.avatarUrl,
    fallbackText: speaker.displayName,
    avatarColor: speaker.avatarColor,
    size: size,
    showStatus: false,
  );

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: _kSlotSize,
        child: switch (speakers) {
          <StageSpeaker>[] => Center(
            child: Icon(
              PhosphorIconsFill.microphone,
              size: _kIconSize,
              color: iconColor,
            ),
          ),
          [final StageSpeaker only] => DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: ringSpeaking && speakingUserIds.contains(only.userId)
                  ? <BoxShadow>[
                      BoxShadow(
                        color: context.colors.statusOnline,
                        spreadRadius: _kRing,
                      ),
                      BoxShadow(
                        color: context.colors.backgroundSecondary,
                        spreadRadius: _kRingGap,
                      ),
                    ]
                  : null,
            ),
            child: _avatar(only, _kSlotSize),
          ),
          [final StageSpeaker front, final StageSpeaker back, ...] => Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              PositionedDirectional(
                top: 0,
                start: 0,
                child: _avatar(back, _kPairSize),
              ),
              PositionedDirectional(
                end: _kPairNudge,
                bottom: _kPairNudge,
                child: Container(
                  padding: const EdgeInsets.all(_kPairPad),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        ringSpeaking && speakingUserIds.contains(front.userId)
                        ? context.colors.statusOnline
                        : context.colors.backgroundSecondary,
                  ),
                  child: _avatar(front, _kPairSize),
                ),
              ),
            ],
          ),
        },
      ),
    );
  }
}
