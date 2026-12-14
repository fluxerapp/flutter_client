import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_row_motion.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/chat/utils/messages/grouping_utils.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListMotionTracker {
  MessageListMotionTracker(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  final Map<String, Message> collapsingMessageSnapshots = <String, Message>{};

  final Map<String, int> collapsingMessageIndex = <String, int>{};

  final Set<String> collapsingMessageIds = <String>{};

  final Set<String> rowResizeMessageIds = <String>{};

  Timer? rowResizeClearTimer;

  void armSuppressPinnedTailReconcile(MessagesOrigin? origin) {
    if (origin == MessagesOrigin.liveCreate ||
        origin == MessagesOrigin.ownSend ||
        origin == MessagesOrigin.realtimeEvent) {
      return;
    }
    _ctx.suppressPinnedTailReconcileExtentChanges += 2;
  }

  bool _shouldAnimateMessageRemoval(MessagesOrigin? origin) {
    if (!_ctx.liveTailFollowAnimated) {
      return false;
    }
    return origin == MessagesOrigin.localMutation ||
        origin == MessagesOrigin.realtimeEvent;
  }

  bool applyMessageMotionTransitions({
    required List<Message> previous,
    required List<Message> next,
    required MessagesOrigin? origin,
  }) {
    _ctx.refreshLiveTailFollowAnimated(context);
    final bool removals = _trackMessageRemovals(
      previous: previous,
      next: next,
      origin: origin,
    );
    final bool resizes = _trackRowResizeAnimations(
      previous: previous,
      next: next,
      origin: origin,
    );
    return removals || resizes;
  }

  bool _trackMessageRemovals({
    required List<Message> previous,
    required List<Message> next,
    required MessagesOrigin? origin,
  }) {
    if (!_shouldAnimateMessageRemoval(origin) ||
        previous.length <= next.length) {
      return false;
    }
    final Set<String> nextIds = next.map((Message m) => m.id).toSet();
    final List<(int index, Message message)> removed = <(int, Message)>[];
    for (int index = 0; index < previous.length; index++) {
      final Message message = previous[index];
      if (!nextIds.contains(message.id)) {
        removed.add((index, message));
      }
    }
    if (removed.isEmpty || removed.length > _kMaxSimultaneousDeleteCollapses) {
      return false;
    }
    final List<(int index, Message message)> animated = <(int, Message)>[
      for (final (int index, Message message) in removed)
        if (_messageRemovalAnimates(message, previous)) (index, message),
    ];
    if (animated.isEmpty) {
      return false;
    }
    for (final (int index, Message message) in animated) {
      collapsingMessageSnapshots[message.id] = message;
      collapsingMessageIndex[message.id] = index;
      collapsingMessageIds.add(message.id);
    }
    return true;
  }

  bool _trackRowResizeAnimations({
    required List<Message> previous,
    required List<Message> next,
    required MessagesOrigin? origin,
  }) {
    if (!_ctx.liveTailFollowAnimated) {
      return false;
    }
    bool tracked = false;
    if (next.length > previous.length &&
        (origin == MessagesOrigin.liveCreate ||
            origin == MessagesOrigin.ownSend ||
            origin == MessagesOrigin.realtimeEvent)) {
      final List<String> appendedIds = _ctx.scroll.tailAppendedMessageIds(
        previous,
        next,
      );
      if (appendedIds.length == 1 &&
          rowResizeMessageIds.add(appendedIds.single)) {
        tracked = true;
      }
    }
    if (origin != MessagesOrigin.localMutation &&
        origin != MessagesOrigin.realtimeEvent) {
      if (tracked) {
        _armRowResizeClear();
      }
      return tracked;
    }
    final Map<String, Message> previousById = <String, Message>{
      for (final Message message in previous) message.id: message,
    };
    final List<String> changedIds = <String>[];
    for (final Message message in next) {
      final Message? prior = previousById[message.id];
      if (prior == null ||
          prior.isRenderEquivalent(message) ||
          _onlyPollChanged(prior, message)) {
        continue;
      }
      changedIds.add(message.id);
    }
    if (changedIds.length > _kMaxSimultaneousRowResizes) {
      return tracked;
    }
    for (final String id in changedIds) {
      if (rowResizeMessageIds.add(id)) {
        tracked = true;
      }
    }
    if (tracked) {
      _armRowResizeClear();
    }
    return tracked;
  }

  bool _onlyPollChanged(Message prior, Message message) =>
      prior.poll != null &&
      message.poll != null &&
      prior.copyWith(poll: message.poll).isRenderEquivalent(message);

  void _clearRowResizeMessageIds() {
    rowResizeMessageIds.clear();
  }

  void _armRowResizeClear() {
    rowResizeClearTimer?.cancel();
    rowResizeClearTimer = Timer(kMessageListLiveTailMotionDuration, () {
      rowResizeClearTimer = null;
      if (!mounted || rowResizeMessageIds.isEmpty) {
        return;
      }
      setState(_clearRowResizeMessageIds);
    });
  }

  bool _messageRemovalAnimates(Message message, List<Message> messages) {
    final String? groupKey = getCollapsedMessageGroupKey(
      messages: messages,
      messageId: message.id,
      context: _ctx.streams.collapseContext(),
    );
    if (groupKey == null) {
      return true;
    }
    return ref.read(chatViewModelProvider).revealedCollapsedGroupKey ==
        groupKey;
  }

  Message? _successorMessage(List<Message> messages, String messageId) {
    for (final Message message in messages) {
      if (compareSnowflakeIds(message.id, messageId) > 0) {
        return message;
      }
    }
    return null;
  }

  void _retargetRevealedCollapsedGroup(String messageId) {
    if (ref.read(chatViewModelProvider).revealedCollapsedGroupKey !=
        messageId) {
      return;
    }
    final Message? removed = collapsingMessageSnapshots[messageId];
    final Message? successor = removed == null
        ? null
        : _successorMessage(
            ref.read(chatViewModelProvider).messages,
            messageId,
          );
    if (removed == null ||
        successor == null ||
        !_sameCollapsedRun(removed, successor)) {
      _ctx.chatViewModel.setCollapsedGroupRevealed(null);
      return;
    }
    _ctx.chatViewModel.setCollapsedGroupRevealed(successor.id);
  }

  bool _sameCollapsedRun(Message a, Message b) {
    final ChannelCollapseContext collapse = _ctx.streams.collapseContext();
    final ChannelStreamType? type = collapse.collapsedTypeFor(a);
    return type != null &&
        type == collapse.collapsedTypeFor(b) &&
        isSameLocalDay(a.timestamp, b.timestamp);
  }

  void finishMessageCollapse(String messageId) {
    if (!mounted || !collapsingMessageIds.contains(messageId)) {
      return;
    }
    _retargetRevealedCollapsedGroup(messageId);
    collapsingMessageIds.remove(messageId);
    collapsingMessageSnapshots.remove(messageId);
    collapsingMessageIndex.remove(messageId);
    rowResizeMessageIds.remove(messageId);
    setState(() {});
    if (_ctx.pin.pinned && _ctx.scroll.isNearLiveTail()) {
      _ctx.scroll.schedulePinnedTailGlue();
    }
  }

  List<Message> messagesIncludingCollapsing(List<Message> messages) {
    if (collapsingMessageSnapshots.isEmpty) {
      return messages;
    }
    final Set<String> presentIds = messages.map((Message m) => m.id).toSet();
    final List<String> ghostIds =
        collapsingMessageSnapshots.keys
            .where((String id) => !presentIds.contains(id))
            .toList()
          ..sort(
            (String a, String b) => (collapsingMessageIndex[a] ?? 0).compareTo(
              collapsingMessageIndex[b] ?? 0,
            ),
          );
    if (ghostIds.isEmpty) {
      return messages;
    }
    final List<Message> merged = List<Message>.from(messages);
    for (final String id in ghostIds) {
      final Message ghost = collapsingMessageSnapshots[id]!;
      final int index = (collapsingMessageIndex[id] ?? merged.length).clamp(
        0,
        merged.length,
      );
      merged.insert(index, ghost);
    }
    return merged;
  }
}

const int _kMaxSimultaneousRowResizes = 2;

const int _kMaxSimultaneousDeleteCollapses = 3;
