import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_dart/export.dart';

class UserMenuTarget {
  const UserMenuTarget({
    required this.user,
    this.guildId,
    this.channelId,
    this.message,
    this.member,
  });

  final UserPartialResponse user;
  final String? guildId;
  final String? channelId;
  final Message? message;
  final GuildMemberResponse? member;

  String get userId => user.id;
  bool get isBot => user.bot ?? false;
  bool get isSystem => user.system ?? false;
}
