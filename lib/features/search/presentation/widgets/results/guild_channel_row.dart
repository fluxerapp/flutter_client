import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_icon_avatar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchGuildChannelRow extends StatelessWidget {
  const ChannelSearchGuildChannelRow({
    required this.guild,
    required this.channel,
    required this.channelName,
    super.key,
  });

  final Guild guild;
  final Channel channel;
  final String channelName;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        FluxerGuildIconAvatar(
          name: guild.name,
          imageUrl: guild.iconUrl,
          size: 12,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            guild.name,
            style: context.textStyles.timestamp.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: PhosphorIcon(
            PhosphorIconsBold.caretRight,
            size: 12,
            color: context.colors.textPrimaryMuted,
          ),
        ),
        ChannelIcon(
          type: channel.type,
          size: 14,
          color: context.colors.textPrimaryMuted,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            channelName,
            style: context.textStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
