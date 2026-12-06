import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  VoiceState state({required bool suppress, String? requestedAt}) => VoiceState(
    userId: 'u1',
    channelId: 'c1',
    suppress: suppress,
    requestToSpeakTimestamp: requestedAt,
  );

  test('resolves every stage role from suppress and request timestamp', () {
    expect(resolveStageRole(null), StageRole.audience);
    expect(resolveStageRole(state(suppress: false)), StageRole.speaker);
    expect(
      resolveStageRole(state(suppress: false, requestedAt: 'now')),
      StageRole.invited,
    );
    expect(
      resolveStageRole(state(suppress: true, requestedAt: 'now')),
      StageRole.requesting,
    );
    expect(resolveStageRole(state(suppress: true)), StageRole.audience);
  });
}
