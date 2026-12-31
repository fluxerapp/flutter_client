import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

String voiceParticipantSemanticsLabel({
  required FluxerLocalizations l10n,
  required String display,
  required VoiceState voice,
  required bool speaking,
  bool isSelf = false,
  bool isScreenShare = false,
  bool focused = false,
  bool hasPriority = false,
}) {
  final String name = isSelf ? '$display, ${l10n.voiceA11yYou}' : display;
  if (isScreenShare) {
    return <String>[
      l10n.voiceA11yScreenOf(name),
      if (focused) l10n.voiceA11yFocused,
    ].join(', ');
  }
  return <String>[
    name,
    if (hasPriority)
      l10n.voiceSpeakingWithPriority
    else if (speaking)
      l10n.voiceParticipantSpeaking,
    if (voice.mute || voice.suppress)
      l10n.voiceParticipantTooltipCommunityMuted
    else if (voice.selfMute)
      l10n.voiceParticipantTooltipMuted,
    if (voice.deaf)
      l10n.voiceParticipantTooltipCommunityDeafened
    else if (voice.selfDeaf)
      l10n.voiceParticipantTooltipDeafened,
    if (voice.selfVideo) l10n.voiceA11yCameraOn,
    if (voice.selfStream) l10n.voiceA11ySharingScreen,
    if (focused) l10n.voiceA11yFocused,
  ].join(', ');
}
