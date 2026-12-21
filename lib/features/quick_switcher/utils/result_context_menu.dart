import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/guild_sidebar/guild_sidebar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/title_menu.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/profile/presentation/menus/show_user_menu.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/threads/presentation/thread_menu_sheet.dart';
import 'package:fluxer_app/material_ui.dart';

bool hasResultContextMenu(QuickSwitcherResult result) => switch (result) {
  QuickSwitcherUserResult() ||
  QuickSwitcherGroupDmResult() ||
  QuickSwitcherTextChannelResult() ||
  QuickSwitcherVoiceChannelResult() ||
  QuickSwitcherGuildResult() => true,
  _ => false,
};

Future<void> showResultContextMenu(
  BuildContext context,
  WidgetRef ref, {
  required QuickSwitcherResult result,
  required Offset position,
}) async {
  switch (result) {
    case QuickSwitcherUserResult(:final userId, :final dmChannelId):
      await showUserMenu(
        context,
        ref,
        position: position,
        userId: userId,
        channelId: dmChannelId,
      );
    case QuickSwitcherGroupDmResult(:final channelId):
      final DmConversation? dm = _conversation(ref, channelId);
      if (dm != null) {
        await showGroupDmConversationMenu(
          context,
          ref,
          position: position,
          dm: dm,
        );
      }
    case QuickSwitcherTextChannelResult(:final channelId, :final guildId) ||
        QuickSwitcherVoiceChannelResult(:final channelId, :final guildId):
      await _showChannelMenu(
        context,
        ref,
        channelId: channelId,
        guildId: guildId,
        position: position,
      );
    case QuickSwitcherGuildResult(:final guild):
      await presentGuildContextMenuAt(
        context,
        ref,
        guild: guild,
        position: position,
      );
    case QuickSwitcherHeaderResult() ||
        QuickSwitcherVirtualGuildResult() ||
        QuickSwitcherSettingsResult() ||
        QuickSwitcherLinkResult() ||
        QuickSwitcherAccountResult() ||
        QuickSwitcherAccountDestinationResult():
      break;
  }
}

DmConversation? _conversation(WidgetRef ref, String channelId) {
  final DmConversation? cached = ref
      .read(quickSwitcherProvider.notifier)
      .conversation(channelId);
  if (cached != null) {
    return cached;
  }
  for (final DmConversation convo
      in ref.read(dmViewModelProvider).conversations) {
    if (convo.id == channelId) {
      return convo;
    }
  }
  return null;
}

Future<void> _showChannelMenu(
  BuildContext context,
  WidgetRef ref, {
  required String channelId,
  required String guildId,
  required Offset position,
}) async {
  final Channel? channel = ref
      .read(quickSwitcherProvider.notifier)
      .guildChannel(channelId);
  if (channel == null) {
    return;
  }
  if (isThreadChannelType(channel.type.wireValue)) {
    await showThreadMenuSheet(context, ref, channel);
    return;
  }
  Guild? guild;
  for (final Guild candidate in ref.read(guildListViewModelProvider).guilds) {
    if (candidate.id == guildId) {
      guild = candidate;
      break;
    }
  }
  if (guild == null) {
    return;
  }
  await showGuildChannelContextMenu(
    context,
    ref,
    channel: channel,
    guild: guild,
    position: position,
  );
}
