import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String? stageSpeakerMediaStatus(
  FluxerLocalizations l10n,
  StageSpeaker speaker,
) {
  if (speaker.voiceState.selfStream) {
    return l10n.stageJoinSheetSharingScreen;
  }
  if (speaker.voiceState.selfVideo) {
    return l10n.stageJoinSheetCameraOn;
  }
  return null;
}

String stageSpeakerStatusLabel(FluxerLocalizations l10n, StageSpeaker speaker) {
  final String base = speaker.muted
      ? l10n.stageSpeakerTileMutedLabel(speaker.displayName)
      : l10n.stageSpeakerTileLabel(speaker.displayName);
  final String? media = stageSpeakerMediaStatus(l10n, speaker);
  return media == null ? base : '$base, $media';
}
