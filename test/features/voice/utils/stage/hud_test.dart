import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/utils/stage/hud.dart';

void main() {
  const StageInstance live = StageInstance(
    id: 's1',
    guildId: 'g1',
    channelId: 'c1',
    topic: 'Topic',
  );

  test('the stage HUD only fades on a live desktop stage', () {
    expect(
      isStageHudPinned(
        mobile: false,
        shownInstance: live,
        role: StageRole.audience,
      ),
      isFalse,
    );
    expect(
      isStageHudPinned(
        mobile: true,
        shownInstance: live,
        role: StageRole.audience,
      ),
      isTrue,
    );
    expect(
      isStageHudPinned(
        mobile: false,
        shownInstance: null,
        role: StageRole.speaker,
      ),
      isTrue,
    );
    expect(
      isStageHudPinned(
        mobile: false,
        shownInstance: live,
        role: StageRole.invited,
      ),
      isTrue,
    );
  });
}
