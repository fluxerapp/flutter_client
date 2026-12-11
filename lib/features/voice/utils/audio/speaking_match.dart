import 'package:fluxer_dart/gateway.dart';

bool voiceStateIsSpeaking(Set<String> speakingKeys, VoiceState voice) {
  if (speakingKeys.isEmpty) {
    return false;
  }
  final String? connectionId = voice.connectionId;
  if (connectionId == null || connectionId.isEmpty) {
    final String? sessionId = voice.sessionId;
    return (sessionId != null && speakingKeys.contains(sessionId)) ||
        speakingKeys.contains(voice.userId);
  }
  return connectionIsSpeaking(speakingKeys, connectionId);
}

bool connectionIsSpeaking(Set<String> speakingKeys, String connectionId) {
  final String underscored = '_$connectionId';
  final String coloned = ':$connectionId';
  for (final String key in speakingKeys) {
    if (key == connectionId ||
        key.endsWith(underscored) ||
        key.endsWith(coloned)) {
      return true;
    }
  }
  return false;
}
