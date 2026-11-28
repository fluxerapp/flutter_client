import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/title_menu.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_mutual_community.dart';
import 'package:fluxer_app/features/profile/presentation/menus/mutual_community_menu.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_empty_state.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_row.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileMutualPlacesList extends ConsumerWidget {
  const UserProfileMutualPlacesList({
    required this.groups,
    required this.communities,
    required this.onGroupTap,
    required this.onCommunityTap,
    super.key,
  });

  final List<DmConversation> groups;
  final List<UserProfileMutualCommunity> communities;
  final ValueChanged<DmConversation> onGroupTap;
  final ValueChanged<String> onCommunityTap;

  static const double _kIconSize = 40;
  static const double _kRowGap = 2;
  static const double _kDividerInset = 8;
  static const double _kDividerMargin = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (groups.isEmpty && communities.isEmpty) {
      return UserProfileMutualEmptyState(
        message: l10n.userProfileNoMutualCommunities,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final DmConversation group in groups)
          Padding(
            padding: const EdgeInsets.only(bottom: _kRowGap),
            child: UserProfileMutualRow(
              leading: GroupDmAvatar.conversation(group, size: _kIconSize),
              title: dmConversationDisplayName(l10n, group),
              subtitle: l10n.userProfileGroupMemberCount(group.memberCount),
              onTap: () => onGroupTap(group),
              onContextMenu: (Offset position) => showGroupDmConversationMenu(
                context,
                ref,
                position: position,
                dm: group,
              ),
            ),
          ),
        if (groups.isNotEmpty && communities.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _kDividerInset,
              vertical: _kDividerMargin,
            ),
            child: Divider(
              height: 1,
              thickness: 1,
              color: context.colors.backgroundModifierAccent,
            ),
          ),
        for (final UserProfileMutualCommunity community in communities)
          Padding(
            padding: const EdgeInsets.only(bottom: _kRowGap),
            child: _communityRow(context, ref, l10n, community),
          ),
      ],
    );
  }

  Widget _communityRow(
    BuildContext context,
    WidgetRef ref,
    FluxerLocalizations l10n,
    UserProfileMutualCommunity community,
  ) {
    final Guild guild = community.guild;
    final String? nick = community.nick?.trim();
    return UserProfileMutualRow(
      leading: FluxerGuildIconAvatar(
        name: guild.name,
        imageUrl: guild.iconUrl,
        isCircle: true,
        size: _kIconSize,
      ),
      title: guild.name,
      subtitle: nick == null || nick.isEmpty
          ? null
          : l10n.userProfileMutualCommunityNickname(nick),
      onTap: () => onCommunityTap(guild.id),
      onContextMenu: (Offset position) => showMutualCommunityMenu(
        context,
        ref,
        position: position,
        guildId: guild.id,
      ),
    );
  }
}
