import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_dart/constants.dart';

bool isVoiceMessageAttachment({
  required int messageFlags,
  required Attachment attachment,
}) {
  return (messageFlags & MessageFlagBits.voiceMessage) != 0 &&
      attachment.isAudio &&
      (attachment.waveform?.isNotEmpty ?? false);
}
