import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';

bool shouldSpeakIncomingMessage({
  required TtsNotificationMode mode,
  required bool enableTtsCommand,
  required bool isExplicitTts,
  required bool isSelfDeafened,
  required bool isSelf,
  required bool isSystemMessage,
  required String messageChannelId,
  required String? activeChannelId,
}) {
  if (isSelfDeafened) {
    return false;
  }
  if (isSelf && !isSystemMessage) {
    return false;
  }
  if (mode == TtsNotificationMode.never) {
    return isExplicitTts && enableTtsCommand;
  }
  if (mode == TtsNotificationMode.forCurrentChannel) {
    if (activeChannelId == null || messageChannelId != activeChannelId) {
      return false;
    }
  }
  return true;
}
