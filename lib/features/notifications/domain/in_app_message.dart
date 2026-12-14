import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

@immutable
class InAppMessage {
  const InAppMessage({
    required this.messageId,
    required this.channelId,
    required this.title,
    required this.body,
    required this.path,
    this.guildId,
    this.subtitle,
    this.markdown,
    this.mentionChannels = const <MessageChannelMention>[],
    this.avatarUrl,
  });

  final String messageId;
  final String channelId;
  final String? guildId;
  final String title;
  final String? subtitle;
  final String body;
  final String? markdown;
  final List<MessageChannelMention> mentionChannels;
  final String? avatarUrl;
  final String path;
}
