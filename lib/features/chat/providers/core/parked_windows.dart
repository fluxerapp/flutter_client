import 'dart:collection';

import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_window.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/message_sync.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/references_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ParkedWindows {
  ParkedWindows(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  final LinkedHashMap<String, ParkedChannelWindow> parkedWindows =
      LinkedHashMap<String, ParkedChannelWindow>();

  String? _forgottenLiveChannelId;

  int get limit => ref.read(chatPaneRoleProvider) == ChatPaneRole.side
      ? kMaxSideParkedWindows
      : kMaxParkedWindows;

  void appendCreatedToParkedWindow(MessageRealtimeEvent ev) {
    if (ev is! MessageCreated) {
      return;
    }
    final String channelId = ev.event.message.channelId;
    final ParkedChannelWindow? parked = parkedWindows[channelId];
    if (channelId == state.channelId ||
        parked == null ||
        parked.messages.isEmpty ||
        parked.hasMoreNewerMessages) {
      return;
    }
    final Message msg = _ctx
        .toDomain(ev.event.message)
        .copyWith(isMentioned: ev.snapshot.mentionsCurrentUser);
    if (compareSnowflakeIds(msg.id, parked.messages.last.id) <= 0) {
      return;
    }
    final List<Message> appended = <Message>[...parked.messages, msg];
    final bool trimOldest = appended.length > kTrimmedMessageWindowSize;
    parkedWindows[channelId] = ParkedChannelWindow(
      messages: List<Message>.unmodifiable(
        trimOldest ? appended.sublist(1) : appended,
      ),
      hasMoreMessages: parked.hasMoreMessages || trimOldest,
      hasMoreNewerMessages: false,
      scrollAnchor: parked.scrollAnchor,
      verifiedAt: parked.verifiedAt,
      fromCache: parked.fromCache,
    );
  }

  void applyChangeToParkedWindow(MessageRealtimeEvent ev) {
    final String channelId;
    final String messageId;
    switch (ev) {
      case MessageUpdated(:final event):
        channelId = event.message.channelId;
        messageId = event.message.id;
      case MessageReactionsChanged(
        channelId: final String reactionChannelId,
        messageId: final String reactionMessageId,
        :final reactionsJson,
      ):
        if (reactionsJson == null) {
          return;
        }
        channelId = reactionChannelId;
        messageId = reactionMessageId;
      case MessagePollChanged(
        channelId: final String pollChannelId,
        messageId: final String pollMessageId,
      ):
        channelId = pollChannelId;
        messageId = pollMessageId;
      case MessageCreated():
      case MessageDeleted():
      case MessagesDeletedBulk():
        return;
    }
    if (channelId == state.channelId) {
      return;
    }
    final ParkedChannelWindow? parked = parkedWindows[channelId];
    if (parked == null) {
      return;
    }
    final int index = parked.messages.indexWhere(
      (Message message) => message.id == messageId,
    );
    if (index == -1) {
      return;
    }
    final Message existing = parked.messages[index];
    final Message next = switch (ev) {
      MessageUpdated(:final event, :final mentionsCurrentUser) =>
        existing.applyGatewayUpdate(
          event.message,
          isMentioned: mentionsCurrentUser,
        ),
      MessageReactionsChanged(:final reactionsJson) => existing.copyWith(
        reactions: Message.reactionsFromStorageJson(reactionsJson!),
      ),
      MessagePollChanged(:final poll) => existing.copyWith(poll: poll),
      _ => existing,
    };
    if (identical(next, existing)) {
      return;
    }
    final List<Message> messages = List<Message>.of(parked.messages);
    messages[index] = next;
    parkedWindows[channelId] = ParkedChannelWindow(
      messages: List<Message>.unmodifiable(messages),
      hasMoreMessages: parked.hasMoreMessages,
      hasMoreNewerMessages: parked.hasMoreNewerMessages,
      scrollAnchor: parked.scrollAnchor,
      verifiedAt: parked.verifiedAt,
      fromCache: parked.fromCache,
    );
  }

  void dropDeletedFromParkedWindow(MessageRealtimeEvent ev) {
    final String channelId = switch (ev) {
      MessageDeleted(:final event) => event.channelId,
      MessagesDeletedBulk(:final event) => event.channelId,
      _ => '',
    };
    if (channelId.isEmpty) {
      return;
    }
    final Set<String> deletedIds = _ctx.realtime.deletedMessageIdsFor(ev);
    if (deletedIds.isEmpty) {
      return;
    }
    final ParkedChannelWindow? parked = parkedWindows[channelId];
    if (parked == null || parked.messages.isEmpty) {
      return;
    }
    final List<Message> remaining = <Message>[
      for (final Message message in parked.messages)
        if (!deletedIds.contains(message.id)) message,
    ];
    if (remaining.length == parked.messages.length) {
      return;
    }
    if (remaining.isEmpty) {
      dropParkedWindow(channelId);
      return;
    }
    parkedWindows[channelId] = ParkedChannelWindow(
      messages: List<Message>.unmodifiable(remaining),
      hasMoreMessages: parked.hasMoreMessages,
      hasMoreNewerMessages: parked.hasMoreNewerMessages,
      scrollAnchor: parked.scrollAnchor,
      verifiedAt: parked.verifiedAt,
      fromCache: parked.fromCache,
    );
  }

  void forgetChannel(String channelId) {
    _ctx.drafts.draftMemo.remove(channelId);
    if (channelId == state.channelId) {
      _forgottenLiveChannelId = channelId;
    }
    dropParkedWindow(channelId);
  }

  void parkLoadedWindow(String channelId) {
    final ({String channelId, String messageId})? pendingTrim =
        _ctx.pagination.pendingTrimAround;
    _ctx.pagination.pendingTrimAround = null;
    if (_forgottenLiveChannelId == channelId) {
      _forgottenLiveChannelId = null;
      return;
    }
    if (channelId.isEmpty || state.messages.isEmpty) {
      return;
    }
    final MessageWindowTrim trim = pendingTrim?.channelId == channelId
        ? trimMessageWindowAround(
            state.messages,
            aroundId: pendingTrim!.messageId,
          )
        : MessageWindowTrim(
            messages: state.messages,
            droppedOlder: false,
            droppedNewer: false,
          );
    final List<Message> parkedMessages = <Message>[];
    for (final Message message in trim.messages) {
      final String? nonce = message.clientNonce;
      if (nonce != null &&
          isLocalSendPlaceholder(message) &&
          _ctx.outbox.localSends.containsKey(nonce)) {
        _ctx.outbox.localSends[nonce] = message;
        continue;
      }
      parkedMessages.add(message);
    }
    parkedWindows.remove(channelId);
    parkedWindows[channelId] = ParkedChannelWindow(
      messages: List<Message>.unmodifiable(parkedMessages),
      hasMoreMessages: state.hasMoreMessages || trim.droppedOlder,
      hasMoreNewerMessages: state.hasMoreNewerMessages || trim.droppedNewer,
      scrollAnchor: _ctx.switcher.scrollAnchorSources[channelId]?.call(),
    );
    while (parkedWindows.length > limit) {
      dropParkedWindow(parkedWindows.keys.first);
    }
  }

  void releaseParkedDisplayWarmers() {
    for (final String channelId in parkedWindows.keys) {
      if (channelId != state.channelId) {
        _ctx.displayWarmer.release(channelId);
      }
    }
  }

  void releaseParkedWindows() {
    for (final String channelId in parkedWindows.keys.toList()) {
      dropParkedWindow(channelId);
    }
  }

  void dropParkedWindow(String channelId) {
    parkedWindows.remove(channelId);
    if (channelId == state.channelId) {
      return;
    }
    _ctx.displayWarmer.release(channelId);
    if (!_ctx.outbox.channelHeldElsewhere(channelId)) {
      ref.read(messageReferencesProvider.notifier).clearChannel(channelId);
    }
  }

  bool canRestoreParkedWindow(ParkedChannelWindow parked, String channelId) {
    return parked.hasMoreNewerMessages ||
        !_ctx.sync.messagesNeedResync(channelId) ||
        (parked.verifiedAt != null &&
            parked.verifiedAt == _ctx.sync.currentResyncGenerations());
  }

  void reset() {
    parkedWindows.clear();
    _forgottenLiveChannelId = null;
  }
}

const kMaxParkedWindows = 16;

const kMaxSideParkedWindows = 4;

class ParkedChannelWindow {
  const ParkedChannelWindow({
    required this.messages,
    required this.hasMoreMessages,
    required this.hasMoreNewerMessages,
    this.scrollAnchor,
    this.verifiedAt,
    this.fromCache = false,
  });

  final List<Message> messages;
  final bool hasMoreMessages;
  final bool hasMoreNewerMessages;
  final ChannelScrollAnchor? scrollAnchor;
  final ResyncGenerations? verifiedAt;
  final bool fromCache;
}
