sealed class VoiceChannelJoinSheetResult {
  const VoiceChannelJoinSheetResult();
}

class VoiceChannelJoinConnectResult extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinConnectResult({
    required this.initialSelfMute,
    required this.initialSelfDeaf,
    this.asSpeaker = false,
    this.watchTileId,
  });

  final bool initialSelfMute;
  final bool initialSelfDeaf;
  final bool asSpeaker;
  final String? watchTileId;
}

class VoiceChannelJoinOpenChat extends VoiceChannelJoinSheetResult {
  const VoiceChannelJoinOpenChat();
}
