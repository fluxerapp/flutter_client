import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/face_label.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetSpeakerFace extends StatelessWidget {
  const VoiceJoinSheetSpeakerFace({required this.speaker, super.key});

  final StageSpeaker speaker;

  static const double _kBadgeSize = 22;
  static const double _kBadgeIconSize = 14;
  static const double _kBadgeOffset = -3;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: stageSpeakerStatusLabel(FluxerLocalizations.of(context), speaker),
      excludeSemantics: true,
      child: VoiceJoinSheetFaceLabel(
        face: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            FluxerAvatar.user(
              userId: speaker.userId,
              imageUrl: speaker.avatarUrl,
              fallbackText: speaker.displayName,
              avatarColor: speaker.avatarColor,
              size: VoiceJoinSheetFaceLabel.kFaceSize,
              showStatus: false,
            ),
            if (speaker.muted)
              PositionedDirectional(
                end: _kBadgeOffset,
                bottom: _kBadgeOffset,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: FluxerBottomSheet.cardColorOf(context),
                  ),
                  child: SizedBox.square(
                    dimension: _kBadgeSize,
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIconsFill.microphoneSlash,
                        size: _kBadgeIconSize,
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        label: speaker.displayName,
      ),
    );
  }
}
