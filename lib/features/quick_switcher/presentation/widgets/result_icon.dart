import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/virtual_guild_type.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/other_account_icon.dart';
import 'package:fluxer_app/features/quick_switcher/utils/settings_result_icon.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class QuickSwitcherResultIcon extends StatelessWidget {
  const QuickSwitcherResultIcon({
    required this.result,
    required this.color,
    required this.avatarSize,
    required this.glyphSize,
    super.key,
  });

  final QuickSwitcherResult result;
  final Color color;
  final double avatarSize;
  final double glyphSize;

  @override
  Widget build(BuildContext context) {
    return switch (result) {
      QuickSwitcherUserResult(
        :final userId,
        :final avatar,
        :final avatarColor,
        :final title,
      ) =>
        FluxerAvatar.userPresence(
          fallbackText: title,
          userId: userId,
          imageUrl: FluxerMediaUrl.userAvatar(userId: userId, hash: avatar),
          avatarColor: avatarColor,
          size: avatarSize,
        ),
      QuickSwitcherGroupDmResult(
        :final channelId,
        :final icon,
        :final groupMembers,
      ) =>
        GroupDmAvatar(
          iconUrl: FluxerMediaUrl.guildIcon(guildId: channelId, hash: icon),
          members: groupMembers,
          size: avatarSize,
        ),
      QuickSwitcherTextChannelResult(:final channelType) => ChannelIcon(
        type: channelType,
        size: glyphSize,
        color: color,
      ),
      QuickSwitcherVoiceChannelResult() => ChannelIcon(
        type: ChannelType.guildVoice,
        size: glyphSize,
        color: color,
      ),
      QuickSwitcherGuildResult(:final guild) => FluxerGuildIconAvatar(
        name: guild.name,
        imageUrl: guild.iconUrl,
        isCircle: true,
        size: avatarSize,
      ),
      QuickSwitcherVirtualGuildResult(:final virtualGuildType) => PhosphorIcon(
        virtualGuildType == QuickSwitcherVirtualGuildType.favorites
            ? PhosphorIconsFill.star
            : PhosphorIconsFill.house,
        size: glyphSize,
        color: color,
      ),
      final QuickSwitcherSettingsResult settings => PhosphorIcon(
        settingsResultIcon(settings),
        size: glyphSize,
        color: color,
      ),
      QuickSwitcherLinkResult() => PhosphorIcon(
        PhosphorIconsBold.arrowRight,
        size: glyphSize,
        color: color,
      ),
      QuickSwitcherAccountResult(:final account, :final title) => FluxerAvatar(
        imageUrl: account.avatarUrl(),
        fallbackText: title,
        size: avatarSize,
      ),
      QuickSwitcherAccountDestinationResult(
        :final account,
        :final channelType,
      ) =>
        QuickSwitcherOtherAccountIcon(
          account: account,
          channelType: channelType,
          color: color,
          size: avatarSize,
        ),
      QuickSwitcherHeaderResult() => const SizedBox.shrink(),
    };
  }
}
