import 'dart:async';

import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'live_poll_provider.g.dart';

@riverpod
class LivePoll extends _$LivePoll {
  @override
  MessagePoll? build(String channelId, String messageId) {
    final StreamSubscription<MessageRealtimeEvent> subscription = ref
        .watch(messageRealtimeBusProvider)
        .stream
        .listen((MessageRealtimeEvent event) {
          if (event
              case MessagePollChanged(
                channelId: final String changedChannelId,
                messageId: final String changedMessageId,
                :final poll,
              )
              when changedMessageId == messageId &&
                  changedChannelId == channelId) {
            state = poll;
          }
        });
    ref.onDispose(subscription.cancel);
    return null;
  }
}
