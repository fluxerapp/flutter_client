sealed class VoiceChannelJoinSheetResult {
  const VoiceChannelJoinSheetResult();
}

class VoiceChannelJoinConnectResult extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinConnectResult({
    required this.initialSelfMute,
    required this.initialSelfDeaf,
    this.asSpeaker = false,
  });

  final bool initialSelfMute;
  final bool initialSelfDeaf;
  final bool asSpeaker;
}

class VoiceChannelJoinOpenChat extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinOpenChat();
}
