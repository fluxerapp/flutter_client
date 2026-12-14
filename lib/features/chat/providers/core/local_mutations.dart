import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/realtime_sync.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class LocalMutations {
  LocalMutations(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  int _pageFetchOrdinal = 0;

  final Set<int> _outstandingFetchOrdinals = <int>{};

  final Map<String, List<LocalMutation>> localMutations =
      <String, List<LocalMutation>>{};

  int get pendingLocalMutationCount => localMutations.values.fold<int>(
    0,
    (int sum, List<LocalMutation> ops) => sum + ops.length,
  );

  int beginPageFetch() {
    final int ordinal = ++_pageFetchOrdinal;
    _outstandingFetchOrdinals.add(ordinal);
    return ordinal;
  }

  void endPageFetch(int ordinal) {
    _outstandingFetchOrdinals.remove(ordinal);
    retireLocalMutations();
  }

  int recordLocalMutation(
    String messageId,
    LocalMutationKind kind, {
    String? attachmentId,
    String? description,
    String? content,
    DateTime? editedTimestamp,
  }) {
    final int ordinal = ++_pageFetchOrdinal;
    localMutations
        .putIfAbsent(messageId, () => <LocalMutation>[])
        .add(
          LocalMutation(
            kind: kind,
            startOrdinal: ordinal,
            attachmentId: attachmentId,
            description: description,
            content: content,
            editedTimestamp: editedTimestamp,
          ),
        );
    return ordinal;
  }

  LocalMutation? _findLocalMutation(String messageId, int startOrdinal) {
    for (final LocalMutation op in localMutations[messageId] ?? const []) {
      if (op.startOrdinal == startOrdinal) {
        return op;
      }
    }
    return null;
  }

  void acknowledgeLocalMutation(String messageId, int startOrdinal) {
    _findLocalMutation(messageId, startOrdinal)?.ackOrdinal =
        ++_pageFetchOrdinal;
    retireLocalMutations();
  }

  void withdrawLocalMutation(String messageId, int startOrdinal) {
    final List<LocalMutation>? ops = localMutations[messageId];
    if (ops == null) {
      return;
    }
    ops.removeWhere((LocalMutation op) => op.startOrdinal == startOrdinal);
    if (ops.isEmpty) {
      localMutations.remove(messageId);
    }
  }

  void retireLocalMutations() {
    if (localMutations.isEmpty) {
      return;
    }
    int? oldestOutstanding;
    for (final int ordinal in _outstandingFetchOrdinals) {
      if (oldestOutstanding == null || ordinal < oldestOutstanding) {
        oldestOutstanding = ordinal;
      }
    }
    for (final WindowSwapCommit commit in _ctx.realtime.swapCommits) {
      if (oldestOutstanding == null ||
          commit.fetchOrdinal < oldestOutstanding) {
        oldestOutstanding = commit.fetchOrdinal;
      }
    }
    final int? boundary = oldestOutstanding;
    localMutations.removeWhere((_, List<LocalMutation> ops) {
      ops.removeWhere((LocalMutation op) {
        if (op.ackOrdinal == _kUnacknowledgedOrdinal) {
          return false;
        }
        return boundary == null || boundary >= op.ackOrdinal;
      });
      return ops.isEmpty;
    });
  }

  List<Message> _applyPendingLocalMutations(
    List<Message> messages,
    int fetchOrdinal,
  ) {
    if (localMutations.isEmpty) {
      return messages;
    }
    final List<Message> result = <Message>[];
    for (final Message message in messages) {
      final List<LocalMutation>? ops = localMutations[message.id];
      if (ops == null || ops.isEmpty) {
        result.add(message);
        continue;
      }
      Message current = message;
      var deleted = false;
      for (final LocalMutation op in ops) {
        if (fetchOrdinal >= op.ackOrdinal) {
          continue;
        }
        switch (op.kind) {
          case LocalMutationKind.deleteMessage:
            deleted = true;
          case LocalMutationKind.removeAttachment:
            current = current.copyWith(
              attachments: current.attachments
                  .where((Attachment a) => a.id != op.attachmentId)
                  .toList(),
            );
          case LocalMutationKind.setAttachmentAlt:
            current = current.copyWith(
              attachments: <Attachment>[
                for (final Attachment a in current.attachments)
                  if (a.id == op.attachmentId)
                    a.copyWithDescription(op.description)
                  else
                    a,
              ],
            );
          case LocalMutationKind.editContent:
            current = current.copyWith(
              content: op.content,
              editedTimestamp: op.editedTimestamp,
            );
        }
      }
      if (!deleted) {
        result.add(current);
      }
    }
    return result;
  }

  List<Message> finalizeLoadedMessages(
    String channelId,
    List<Message> messages,
    int fetchOrdinal,
  ) {
    return collapseDeliveredLocalSends(
      _ctx.outbox.mergeInFlightSends(
        channelId,
        _applyPendingLocalMutations(
          _retainMessagesForChannel(channelId, messages),
          fetchOrdinal,
        ),
      ),
    );
  }

  List<Message> _retainMessagesForChannel(
    String channelId,
    List<Message> messages,
  ) {
    if (!chatMessagesFromOtherChannel(
      channelId: channelId,
      messages: messages,
    )) {
      return messages;
    }
    return <Message>[
      for (final Message message in messages)
        if (message.channelId.isEmpty || message.channelId == channelId)
          message,
    ];
  }

  void reset() {
    localMutations.clear();
  }
}

const int _kUnacknowledgedOrdinal = 1 << 62;

enum LocalMutationKind {
  deleteMessage,
  removeAttachment,
  setAttachmentAlt,
  editContent,
}

class LocalMutation {
  LocalMutation({
    required this.kind,
    required this.startOrdinal,
    this.attachmentId,
    this.description,
    this.content,
    this.editedTimestamp,
  });

  final LocalMutationKind kind;
  final int startOrdinal;
  final String? attachmentId;
  final String? description;
  final String? content;
  final DateTime? editedTimestamp;

  int ackOrdinal = _kUnacknowledgedOrdinal;
}
