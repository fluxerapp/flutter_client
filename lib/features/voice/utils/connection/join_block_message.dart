import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String? joinBlockMessage(
  FluxerLocalizations l10n,
  VoiceJoinEligibility? eligibility, {
  required bool stage,
}) {
  if (eligibility == null || eligibility.canJoin) {
    return null;
  }
  return switch (eligibility.blockReason) {
    VoiceJoinBlockReason.timedOut => l10n.voiceJoinTimedOut,
    VoiceJoinBlockReason.unclaimed => l10n.voiceJoinClaimAccount,
    VoiceJoinBlockReason.userLimit =>
      stage ? l10n.stageJoinFull : l10n.voiceJoinUserLimit,
    VoiceJoinBlockReason.noPermission ||
    null => l10n.voiceChannelNoConnectPermission,
  };
}
