import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_icon_avatar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LocationTabIcon extends StatelessWidget {
  const LocationTabIcon({
    required this.description,
    required this.color,
    this.size = kSize,
    super.key,
  });

  static const double kSize = 16;

  final LocationTabDescription description;
  final Color color;
  final double size;

  PhosphorIconData _pageIcon(LocationTabPage page) => switch (page) {
    LocationTabPage.friends => PhosphorIconsFill.users,
    LocationTabPage.favorites => PhosphorIconsFill.star,
    LocationTabPage.explore => PhosphorIconsFill.compass,
    LocationTabPage.bookmarks => PhosphorIconsFill.bookmarkSimple,
    LocationTabPage.mentions => PhosphorIconsBold.at,
    LocationTabPage.notifications => PhosphorIconsFill.bell,
    LocationTabPage.you => PhosphorIconsFill.userCircle,
    LocationTabPage.unknown => PhosphorIconsFill.chatCircle,
  };

  Widget _buildDm(DmConversation dm) {
    if (dm.isGroup || dm.isPersonalNotes) {
      return ChannelIcon(
        type: dm.isGroup ? ChannelType.groupDm : ChannelType.dmPersonalNotes,
        size: size,
        color: color,
      );
    }
    return FluxerAvatar.user(
      fallbackText: dm.recipientName,
      userId: dm.recipientId,
      imageUrl: FluxerMediaUrl.userAvatar(
        userId: dm.recipientId,
        hash: dm.recipientAvatar,
        size: 48,
      ),
      showStatus: false,
      size: size,
    );
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: switch (description) {
        LocationTabPageDescription(:final LocationTabPage page) => PhosphorIcon(
          _pageIcon(page),
          size: size,
          color: color,
        ),
        LocationTabChannelDescription(:final ChannelType type) => ChannelIcon(
          type: type,
          size: size,
          color: color,
        ),
        LocationTabDmDescription(:final DmConversation conversation) =>
          _buildDm(conversation),
        LocationTabGuildDescription(:final guild) => FluxerGuildIconAvatar(
          name: guild.name,
          imageUrl: guild.iconUrl,
          size: size,
        ),
      },
    ),
  );
}
