import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/member_icon_role_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

class MessageAuthorScope extends ConsumerWidget {
  const MessageAuthorScope({
    super.key,
    required this.message,
    required this.guildId,
    required this.currentUserId,
    required this.prefersPersistedAuthor,
    required this.builder,
  });

  final Message message;
  final String? guildId;
  final String? currentUserId;
  final bool prefersPersistedAuthor;
  final Widget Function(
    GuildUserDisplay display,
    Color? roleColor,
    MemberRole? iconRole,
  )
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Color? authorRoleColor;
    MemberRole? iconRole;
    if (guildId != null && !prefersPersistedAuthor) {
      authorRoleColor = ref.watch(
        memberRoleColorProvider((message.authorId, guildId!)),
      );
      iconRole = ref.watch(
        memberIconRoleProvider((message.authorId, guildId!)),
      );
    }
    final GuildUserDisplay authorDisplay = watchMessageAuthorDisplay(
      ref: ref,
      message: message,
      guildId: guildId,
      currentUserId: currentUserId,
    );
    return builder(authorDisplay, authorRoleColor, iconRole);
  }
}
