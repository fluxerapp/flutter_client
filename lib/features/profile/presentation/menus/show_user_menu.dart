import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/members/presentation/menus/guild_member_context_menu.dart';
import 'package:fluxer_app/features/members/utils/guild_member_menu_state.dart';
import 'package:fluxer_app/features/profile/presentation/menus/user_context_menu.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

Future<void> showUserMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required String userId,
  String? guildId,
  String? channelId,
  Message? message,
}) async {
  if (guildId != null && guildId.isNotEmpty) {
    final GuildMemberResponse? member = await resolveCachedGuildMember(
      ref: ref,
      guildId: guildId,
      userId: userId,
    );
    if (!context.mounted) {
      return;
    }
    if (member != null) {
      await GuildMemberContextMenu.show(
        context,
        ref,
        position: position,
        guildId: guildId,
        member: member,
        channelId: channelId,
        message: message,
      );
      return;
    }
  }
  await UserContextMenu.show(
    context,
    ref,
    position: position,
    userId: userId,
    channelId: channelId,
    message: message,
  );
}
