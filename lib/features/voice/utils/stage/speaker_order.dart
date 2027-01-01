import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';

List<StageSpeaker> orderStageSpeakers(List<StageSpeaker> speakers) {
  final List<StageSpeaker> sharing = <StageSpeaker>[];
  final List<StageSpeaker> onCamera = <StageSpeaker>[];
  final List<StageSpeaker> unmuted = <StageSpeaker>[];
  final List<StageSpeaker> muted = <StageSpeaker>[];
  for (final StageSpeaker speaker in speakers) {
    if (speaker.voiceState.selfStream) {
      sharing.add(speaker);
    } else if (speaker.voiceState.selfVideo) {
      onCamera.add(speaker);
    } else if (speaker.muted) {
      muted.add(speaker);
    } else {
      unmuted.add(speaker);
    }
  }
  return <StageSpeaker>[...sharing, ...onCamera, ...unmuted, ...muted];
}
