import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/utils/quiet_stage_message.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

void main() {
  test('stage system messages are quiet unless they mention everyone', () {
    for (final int type in <int>[
      messageTypeStageStart,
      messageTypeStageEnd,
      messageTypeStageSpeaker,
      messageTypeStageRaiseHand,
      messageTypeStageTopic,
    ]) {
      expect(isQuietStageMessage(type: type, mentionEveryone: false), isTrue);
    }
    expect(
      isQuietStageMessage(type: messageTypeStageStart, mentionEveryone: true),
      isFalse,
    );
    expect(
      isQuietStageMessage(type: messageTypeDefault, mentionEveryone: false),
      isFalse,
    );
  });
}
