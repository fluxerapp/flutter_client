import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';

enum AccountMentionsState { ready, loading, failed }

class AccountInboxChannel {
  const AccountInboxChannel({
    required this.channelId,
    required this.type,
    required this.name,
    required this.mentionCount,
    required this.lastMessageId,
    this.guildId,
    this.guildName,
  });

  final String channelId;
  final ChannelType type;
  final String name;
  final int mentionCount;
  final String? lastMessageId;
  final String? guildId;
  final String? guildName;

  String get path => switch (guildId) {
    final String guildId => RoutePaths.guildChannel(guildId, channelId),
    null => RoutePaths.dmChannel(channelId),
  };
}

class AccountInboxMention {
  const AccountInboxMention({
    required this.messageId,
    required this.channelId,
    required this.authorId,
    required this.authorName,
    required this.preview,
    this.authorAvatarUrl,
    this.channelName,
    this.guildId,
    this.guildName,
    this.isHidden = false,
  });

  final String messageId;
  final String channelId;
  final String authorId;
  final String authorName;
  final String? authorAvatarUrl;
  final String preview;
  final String? channelName;
  final String? guildId;
  final String? guildName;
  final bool isHidden;

  String get path => switch (guildId) {
    final String guildId => RoutePaths.guildChannelMessage(
      guildId,
      channelId,
      messageId,
    ),
    null => RoutePaths.dmChannelMessage(channelId, messageId),
  };
}

class AccountInboxActivity {
  const AccountInboxActivity({
    this.channels = const <AccountInboxChannel>[],
    this.mentions = const <AccountInboxMention>[],
    this.mentionsState = AccountMentionsState.ready,
    this.hidesMentions = false,
  });

  final List<AccountInboxChannel> channels;
  final List<AccountInboxMention> mentions;
  final AccountMentionsState mentionsState;
  final bool hidesMentions;

  bool get isEmpty => channels.isEmpty && mentions.isEmpty;

  AccountInboxActivity withChannels(List<AccountInboxChannel> channels) =>
      AccountInboxActivity(
        channels: channels,
        mentions: mentions,
        mentionsState: mentionsState,
        hidesMentions: hidesMentions,
      );
}
