import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

class MessagePersistSnapshot {
  const MessagePersistSnapshot({
    required this.mentionsCurrentUser,
    required this.isDm,
    required this.acknowledgedByGateway,
    this.notificationLevel,
    this.isChannelMuted = false,
    this.previousChannelLastMessageId,
  });

  final bool mentionsCurrentUser;
  final bool isDm;
  final bool acknowledgedByGateway;
  final UserNotificationSettings? notificationLevel;
  final bool isChannelMuted;
  final String? previousChannelLastMessageId;
}

class MessageCreateDispatch {
  const MessageCreateDispatch({required this.event, required this.snapshot});

  final MessageCreateEvent event;
  final MessagePersistSnapshot snapshot;
}

sealed class MessageRealtimeEvent {
  const MessageRealtimeEvent();
}

class MessageCreated extends MessageRealtimeEvent {
  const MessageCreated({required this.event, required this.snapshot});

  final MessageCreateEvent event;
  final MessagePersistSnapshot snapshot;
}

class MessageUpdated extends MessageRealtimeEvent {
  final MessageUpdateEvent event;
  final bool mentionsCurrentUser;

  const MessageUpdated(this.event, {required this.mentionsCurrentUser});
}

class MessageDeleted extends MessageRealtimeEvent {
  final MessageDeleteEvent event;

  const MessageDeleted(this.event);
}

class MessagesDeletedBulk extends MessageRealtimeEvent {
  final MessageDeleteBulkEvent event;

  const MessagesDeletedBulk(this.event);
}

class MessageReactionsChanged extends MessageRealtimeEvent {
  final String channelId;
  final String messageId;
  final String? reactionsJson;

  const MessageReactionsChanged({
    required this.channelId,
    required this.messageId,
    this.reactionsJson,
  });
}

class MessagePollChanged extends MessageRealtimeEvent {
  const MessagePollChanged({
    required this.channelId,
    required this.messageId,
    required this.poll,
  });

  final String channelId;
  final String messageId;
  final MessagePoll poll;
}
