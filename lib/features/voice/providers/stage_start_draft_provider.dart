import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_start_draft.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_start_draft_provider.g.dart';

@Riverpod(keepAlive: true)
class StageStartDraftState extends _$StageStartDraftState {
  @override
  StageStartDraft build() => StageStartDraft.idle;

  void begin(
    String channelId, {
    required bool ownsConnection,
    required int listeners,
    required bool selfMute,
  }) {
    state = StageStartDraft(
      channelId: channelId,
      ownsConnection: ownsConnection,
      heldSelfMute: selfMute,
      heldListeners: ownsConnection
          ? (channelId: channelId, count: state.listeners(channelId, listeners))
          : state.heldListeners,
    );
  }

  void end() {
    state = StageStartDraft(
      heldListeners: state.heldListeners,
      heldSelfMute: state.heldSelfMute,
    );
  }

  void setConfirming(String channelId, {required bool confirming}) {
    final StageStartDraft draft = state;
    if (!draft.isDrafting(channelId)) {
      return;
    }
    state = StageStartDraft(
      channelId: draft.channelId,
      ownsConnection: draft.ownsConnection,
      confirming: confirming,
      revealed: confirming && draft.revealed,
      heldListeners: draft.heldListeners,
      heldSelfMute: draft.heldSelfMute,
    );
  }

  void reveal(String channelId) {
    final StageStartDraft draft = state;
    if (!draft.confirming || !draft.isDrafting(channelId) || draft.revealed) {
      return;
    }
    state = StageStartDraft(
      channelId: draft.channelId,
      ownsConnection: draft.ownsConnection,
      confirming: true,
      revealed: true,
      heldListeners: draft.heldListeners,
      heldSelfMute: draft.heldSelfMute,
    );
  }

  void releaseListeners(String channelId) {
    final StageStartDraft draft = state;
    if (draft.heldListeners?.channelId != channelId ||
        draft.isDrafting(channelId)) {
      return;
    }
    state = StageStartDraft(
      channelId: draft.channelId,
      ownsConnection: draft.ownsConnection,
      confirming: draft.confirming,
      revealed: draft.revealed,
      heldSelfMute: draft.heldSelfMute,
    );
  }
}

@riverpod
bool stageHidesStage(Ref ref, String channelId) => ref.watch(
  stageStartDraftStateProvider.select(
    (StageStartDraft draft) => draft.hidesStage(channelId),
  ),
);

@riverpod
bool stageHidesConnection(Ref ref, String channelId) => ref.watch(
  stageStartDraftStateProvider.select(
    (StageStartDraft draft) => draft.hidesConnection(channelId),
  ),
);

@riverpod
int stageHeldListeners(Ref ref, String channelId, int count) => ref.watch(
  stageStartDraftStateProvider.select(
    (StageStartDraft draft) => draft.listeners(channelId, count),
  ),
);
