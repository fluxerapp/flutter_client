import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_raise_hand_line.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_raise_hand_lines_provider.g.dart';

@Riverpod(keepAlive: true)
class StageRaiseHandLines extends _$StageRaiseHandLines {
  @override
  Map<String, StageRaiseHandLine> build() =>
      const <String, StageRaiseHandLine>{};

  void post(String channelId, StageAudienceRow row) {
    final String messageId = clientNonceGenerator.next();
    final bool inserted = ref
        .read(chatPanesProvider.notifier)
        .chatFor(channelId)
        .read(chatViewModelProvider.notifier)
        .insertLocalMessage(
          Message(
            id: messageId,
            channelId: channelId,
            authorId: row.userId,
            authorName: row.displayName,
            content: '',
            timestamp: DateTime.now(),
            type: messageTypeStageRaiseHand,
            clientNonce: messageId,
          ),
        );
    if (!inserted) {
      return;
    }
    state = <String, StageRaiseHandLine>{
      ...state,
      messageId: (
        channelId: channelId,
        userId: row.userId,
        displayName: row.displayName,
      ),
    };
  }

  void dismiss(String messageId) {
    final StageRaiseHandLine? line = state[messageId];
    if (line == null) {
      return;
    }
    state = Map<String, StageRaiseHandLine>.of(state)..remove(messageId);
    for (final ProviderContainer chat
        in ref.read(chatPanesProvider.notifier).all) {
      chat
          .read(chatViewModelProvider.notifier)
          .removeLocalMessage(line.channelId, messageId);
    }
  }

  void retire(String? channelId, Set<String> raisedUserIds) {
    final Map<String, StageRaiseHandLine> next =
        Map<String, StageRaiseHandLine>.of(state)..removeWhere(
          (_, StageRaiseHandLine line) =>
              line.channelId != channelId ||
              !raisedUserIds.contains(line.userId),
        );
    if (next.length != state.length) {
      state = next;
    }
  }
}

@riverpod
StageRaiseHandLine? stageRaiseHandLine(Ref ref, String messageId) => ref.watch(
  stageRaiseHandLinesProvider.select(
    (Map<String, StageRaiseHandLine> lines) => lines[messageId],
  ),
);
