import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  const VoiceState voice = VoiceState(
    userId: 'u1',
    channelId: 'c1',
    connectionId: 'conn1',
  );

  test('matches bare, user-prefixed and mirrored identities', () {
    expect(voiceStateIsSpeaking(<String>{'conn1'}, voice), isTrue);
    expect(voiceStateIsSpeaking(<String>{'user_u1_conn1'}, voice), isTrue);
    expect(voiceStateIsSpeaking(<String>{'m:u1:conn1'}, voice), isTrue);
  });

  test('does not match other connections', () {
    expect(voiceStateIsSpeaking(<String>{'user_u1_conn10'}, voice), isFalse);
    expect(voiceStateIsSpeaking(<String>{'user_u2_conn2'}, voice), isFalse);
    expect(voiceStateIsSpeaking(const <String>{}, voice), isFalse);
  });
}
