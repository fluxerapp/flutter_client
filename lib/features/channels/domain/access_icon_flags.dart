import 'package:fluxer_app/core/permissions/channel_permission_resolver.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_dart/constants.dart';

bool isChannelEveryonePrivateForIcon({
  required ChannelType type,
  required String guildId,
  required String? permissionOverwritesJson,
}) {
  if (guildId.isEmpty) {
    return false;
  }
  final List<ChannelOverwriteEntry> entries =
      parseChannelPermissionOverwritesJson(permissionOverwritesJson);
  ChannelOverwriteEntry? everyoneOverwrite;
  for (final ChannelOverwriteEntry e in entries) {
    if (e.isRoleType && e.id == guildId) {
      everyoneOverwrite = e;
      break;
    }
  }
  if (everyoneOverwrite == null) {
    return false;
  }
  final BigInt deny = everyoneOverwrite.deny;
  final BigInt viewMask = BigInt.from(PermissionBits.viewChannel);
  switch (type) {
    case ChannelType.guildVoice:
    case ChannelType.guildStageVoice:
      final BigInt connectMask = BigInt.from(PermissionBits.connect);
      return (deny & viewMask) == viewMask ||
          (deny & connectMask) == connectMask;
    case ChannelType.guildText:
    case ChannelType.guildAnnouncement:
    case ChannelType.guildLink:
    case ChannelType.guildForum:
    case ChannelType.guildMedia:
      final BigInt mask = BigInt.from(PermissionBits.viewChannel);
      return (deny & mask) == mask;
    case ChannelType.guildCategory:
    case ChannelType.unknown:
    case ChannelType.announcementThread:
    case ChannelType.publicThread:
    case ChannelType.privateThread:
    case ChannelType.dm:
    case ChannelType.groupDm:
    case ChannelType.dmPersonalNotes:
      return false;
  }
}
