import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_start_draft.dart';
import 'package:fluxer_app/features/voice/utils/stage/listener_count.dart';

void main() {
  int count({
    StageStartDraft draft = StageStartDraft.idle,
    bool live = false,
    bool inStage = true,
    bool canModerate = true,
    StageRole role = StageRole.audience,
  }) => resolveStageListenerCount(
    draft: draft,
    channelId: 'c1',
    count: 5,
    live: live,
    inStage: inStage,
    canModerate: canModerate,
    role: role,
  );

  test('a held draft count wins', () {
    const StageStartDraft draft = StageStartDraft(
      heldListeners: (channelId: 'c1', count: 2),
    );
    expect(count(draft: draft), 2);
    expect(count(live: true), 5);
  });

  test('a waiting moderator does not count themselves', () {
    expect(count(), 4);
    expect(count(role: StageRole.speaker), 5);
    expect(count(canModerate: false), 5);
    expect(count(inStage: false), 5);
  });
}
