import 'package:fluxer_app/core/permissions/channel_permission_resolver.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_permission_overwrite_update.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_dart/constants.dart';

final BigInt _kRequestToSpeak = BigInt.from(PermissionBits.requestToSpeak);

List<StageAudienceRow> stageRequestRows(StageAudienceList? list) {
  return <StageAudienceRow>[
    for (final StageAudienceRow? row
        in list?.items ?? const <StageAudienceRow?>[])
      if (row != null &&
          (row.role == StageRole.requesting || row.role == StageRole.invited))
        row,
  ];
}

int stageRaisedHandCount(StageAudienceList? list) {
  int count = 0;
  for (final StageAudienceRow? row
      in list?.items ?? const <StageAudienceRow?>[]) {
    if (row?.role == StageRole.requesting) {
      count++;
    }
  }
  return count;
}

bool stageEveryoneCanRequest({
  required Channel channel,
  required int everyonePermissions,
}) {
  for (final ChannelOverwriteEntry entry
      in parseChannelPermissionOverwritesJson(
        channel.permissionOverwritesJson,
      )) {
    if (!entry.isRoleType || entry.id != channel.guildId) {
      continue;
    }
    if ((entry.deny & _kRequestToSpeak) != BigInt.zero) {
      return false;
    }
    if ((entry.allow & _kRequestToSpeak) != BigInt.zero) {
      return true;
    }
  }
  return hasPermission(everyonePermissions, PermissionBits.requestToSpeak);
}

List<ChannelPermissionOverwriteEntry> stageEveryoneRequestOverwrites({
  required Channel channel,
  required bool allowed,
}) {
  final List<ChannelPermissionOverwriteEntry> entries =
      parseChannelPermissionOverwriteEntries(channel.permissionOverwritesJson);
  final ChannelPermissionOverwriteEntry current =
      entries
          .where((ChannelPermissionOverwriteEntry e) => e.id == channel.guildId)
          .firstOrNull ??
      ChannelPermissionOverwriteEntry(
        id: channel.guildId,
        type: 0,
        allow: BigInt.zero,
        deny: BigInt.zero,
        label: channel.guildId,
        isEveryone: true,
      );
  return <ChannelPermissionOverwriteEntry>[
    for (final ChannelPermissionOverwriteEntry e in entries)
      if (e.id != channel.guildId) e,
    setPermissionState(
      entry: current,
      permissionBit: _kRequestToSpeak,
      state: allowed
          ? ChannelPermissionState.allow
          : ChannelPermissionState.deny,
    ),
  ];
}
