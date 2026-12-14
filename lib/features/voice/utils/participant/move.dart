import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_moderation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;

Future<void> moveVoiceParticipantToChannel(
  BuildContext context,
  WidgetRef ref, {
  required String guildId,
  required String userId,
  required Channel channel,
  String? connectionId,
}) async {
  if (userId == readAccountUserId(ref)) {
    await joinGuildVoiceChannelFromList(
      context: context,
      ref: ref,
      guildId: guildId,
      channel: channel,
    );
    return;
  }
  final String actionLabel = FluxerLocalizations.of(
    context,
  ).permissionMoveMembers;
  final FluxerClient client = ref.read(fluxerClientProvider);
  await runVoiceParticipantModeration(
    ref,
    actionLabel: actionLabel,
    action: () => client.guilds.updateGuildMember(
      guildId: guildId,
      userId: userId,
      body: GuildMemberUpdateRequest(
        channelId: JsonNullable<SnowflakeType>.of(channel.id),
        connectionId: connectionId == null
            ? const JsonNullable<String>.undefined()
            : JsonNullable<String>.of(connectionId),
      ),
    ),
  );
}

Future<List<Channel>> loadVoiceMoveTargets(
  WidgetRef ref, {
  required String guildId,
  required String userId,
  required String? currentChannelId,
}) async {
  final bool isSelf = userId == readAccountUserId(ref);
  final ChannelPermissionCache permissions = ref.read(
    channelPermissionCacheProvider(readAccountUserId(ref)).notifier,
  );
  return (await ref
          .read(fluxerDatabaseProvider)
          .channelDao
          .getChannels(guildId))
      .map(Channel.fromRow)
      .where((Channel channel) {
        if (!channel.type.isVoiceLike || channel.id == currentChannelId) {
          return false;
        }
        final int? bits = permissions.getChannelBits(channel.id);
        return bits == null ||
            hasPermission(
              bits,
              isSelf ? PermissionBits.connect : PermissionBits.moveMembers,
            );
      })
      .toList()
    ..sort((Channel a, Channel b) => a.position.compareTo(b.position));
}
