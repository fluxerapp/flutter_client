import 'dart:math';

import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_start_draft.dart';

int resolveStageListenerCount({
  required StageStartDraft draft,
  required String channelId,
  required int count,
  required bool live,
  required bool inStage,
  required bool canModerate,
  required StageRole role,
}) {
  if (draft.heldListeners?.channelId == channelId || live) {
    return draft.listeners(channelId, count);
  }
  if (!inStage || !canModerate) {
    return count;
  }
  return role == StageRole.speaker ? count : max(0, count - 1);
}
