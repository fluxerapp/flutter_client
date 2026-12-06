import 'package:fluxer_app/features/chat/domain/message.dart';

bool isQuietStageMessage({required int type, required bool mentionEveryone}) {
  if (mentionEveryone) {
    return false;
  }
  return switch (type) {
    messageTypeStageStart ||
    messageTypeStageEnd ||
    messageTypeStageSpeaker ||
    messageTypeStageRaiseHand ||
    messageTypeStageTopic => true,
    _ => false,
  };
}
