import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/modals/show_channel_invite_modal.dart';
import 'package:fluxer_app/features/channels/utils/channel_invite_capability.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/material_ui.dart';

ChannelInviteCapability watchStageInviteCapability(
  WidgetRef ref,
  Channel channel,
) {
  return resolveChannelInviteCapability(
    permissionBits: ref.watch(
      channelPermissionCacheProvider(
        watchAccountUserId(ref),
      ).select((ChannelPermissionCaches caches) => caches[channel.id]),
    ),
    channel: channel,
    guildId: channel.guildId,
    vanityUrlCode: ref
        .read(guildListViewModelProvider)
        .guilds
        .where((guild) => guild.id == channel.guildId)
        .firstOrNull
        ?.vanityUrlCode,
  );
}

Future<void> openVoiceStageInvite(
  BuildContext context,
  WidgetRef ref, {
  required Channel channel,
  required ChannelInviteCapability capability,
}) {
  return showChannelInviteModal(
    context,
    ref,
    channelId: channel.id,
    channelName: channel.name,
    guildId: channel.guildId,
    useVanityUrl: capability.useVanityUrl,
    vanityUrlCode: capability.vanityUrlCode,
  );
}
