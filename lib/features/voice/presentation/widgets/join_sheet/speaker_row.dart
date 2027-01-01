import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/row.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetSpeakerRow extends StatelessWidget {
  const VoiceJoinSheetSpeakerRow({
    required this.speaker,
    this.idleStatus,
    super.key,
  });

  final StageSpeaker speaker;
  final String? idleStatus;

  static const double _kFaceSize = 36;
  static const double _kIconSize = 20;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      label: stageSpeakerStatusLabel(l10n, speaker),
      excludeSemantics: true,
      child: VoiceJoinSheetRow(
        leading: FluxerAvatar.user(
          userId: speaker.userId,
          imageUrl: speaker.avatarUrl,
          fallbackText: speaker.displayName,
          avatarColor: speaker.avatarColor,
          size: _kFaceSize,
          showStatus: false,
        ),
        title: speaker.displayName,
        subtitle:
            stageSpeakerMediaStatus(l10n, speaker) ??
            (speaker.muted ? l10n.voiceParticipantTooltipMuted : idleStatus),
        trailing: PhosphorIcon(
          speaker.muted
              ? PhosphorIconsFill.microphoneSlash
              : PhosphorIconsFill.microphone,
          size: _kIconSize,
          color: context.colors.textPrimaryMuted,
        ),
      ),
    );
  }
}
