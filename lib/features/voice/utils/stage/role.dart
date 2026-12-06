import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_dart/gateway.dart';

StageRole resolveStageRole(VoiceState? voiceState) {
  if (voiceState == null) {
    return StageRole.audience;
  }
  final bool hasRequest = voiceState.requestToSpeakTimestamp != null;
  if (!voiceState.suppress) {
    return hasRequest ? StageRole.invited : StageRole.speaker;
  }
  return hasRequest ? StageRole.requesting : StageRole.audience;
}

bool isStageSpeakerState(VoiceState? voiceState) =>
    resolveStageRole(voiceState) == StageRole.speaker;

StageRole resolveStageRoleFromWire({
  required bool suppress,
  required String? requestToSpeakTimestamp,
}) {
  if (requestToSpeakTimestamp == null) {
    return StageRole.audience;
  }
  return suppress ? StageRole.requesting : StageRole.invited;
}

StageRole resolveOptimisticStageRole(
  VoiceState? voiceState,
  StageRoleMove? move,
) {
  if (move != null && voiceState?.channelId == move.channelId) {
    return move.role;
  }
  return resolveStageRole(voiceState);
}
