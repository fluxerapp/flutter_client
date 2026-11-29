import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_mutual_list_type.dart';
import 'package:fluxer_app/features/profile/providers/user_profile_guild_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileMutualList extends ConsumerWidget {
  const UserProfileMutualList({
    required this.type,
    required this.friends,
    required this.communities,
    required this.onFriendTap,
    required this.onCommunityTap,
    this.groups = const <DmConversation>[],
    this.onGroupTap,
    super.key,
  });

  final UserProfileMutualListType type;
  final List<UserPartialResponse> friends;
  final List<UserProfileFullResponseMutualGuilds> communities;
  final List<DmConversation> groups;
  final ValueChanged<UserPartialResponse> onFriendTap;
  final ValueChanged<UserProfileFullResponseMutualGuilds> onCommunityTap;
  final ValueChanged<DmConversation>? onGroupTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (type) {
      UserProfileMutualListType.friends => _MutualFriendList(
        friends: friends,
        onFriendTap: onFriendTap,
      ),
      UserProfileMutualListType.places => _MutualPlacesList(
        groups: groups,
        communities: communities,
        onGroupTap: onGroupTap,
        onCommunityTap: onCommunityTap,
      ),
    };
  }
}

class _MutualFriendList extends ConsumerWidget {
  const _MutualFriendList({required this.friends, required this.onFriendTap});

  final List<UserPartialResponse> friends;
  final ValueChanged<UserPartialResponse> onFriendTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (friends.isEmpty) {
      return _MutualEmptyState(
        icon: PhosphorIconsFill.usersThree,
        label: l10n.userProfileNoMutualFriends,
      );
    }
    final bool uniqueUsernames = ref.watch(uniqueUsernamesProvider);
    final Map<String, String?> friendNicknameById = friendNicknamesById(
      ref.watch(friendsListProvider).value ?? const <Friend>[],
    );
    return FluxerListSection(
      dividers: false,
      children: friends
          .map((UserPartialResponse friend) {
            final String displayName = resolveDisplayName(
              friendNickname: friendNicknameById[friend.id],
              globalName: friend.globalName,
              username: friend.username,
            );
            return FluxerListRow(
              leading: FluxerAvatar.user(
                imageUrl: FluxerMediaUrl.userAvatar(
                  userId: friend.id,
                  hash: friend.avatar,
                ),
                fallbackText: displayName,
                avatarColor: friend.avatarColor,
                userId: friend.id,
                showStatus: false,
              ),
              title: displayName,
              subtitle: formatUserTag(
                friend.username,
                friend.discriminator,
                uniqueUsernames: uniqueUsernames,
              ),
              onTap: () => onFriendTap(friend),
            );
          })
          .toList(growable: false),
    );
  }
}

class _MutualPlacesList extends ConsumerWidget {
  const _MutualPlacesList({
    required this.groups,
    required this.communities,
    required this.onGroupTap,
    required this.onCommunityTap,
  });

  final List<DmConversation> groups;
  final List<UserProfileFullResponseMutualGuilds> communities;
  final ValueChanged<DmConversation>? onGroupTap;
  final ValueChanged<UserProfileFullResponseMutualGuilds> onCommunityTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (groups.isEmpty && communities.isEmpty) {
      return _MutualEmptyState(
        icon: PhosphorIconsFill.usersThree,
        label: l10n.userProfileNoMutualCommunities,
      );
    }
    final List<String> guildIds = communities
        .map((UserProfileFullResponseMutualGuilds community) => community.id)
        .toList(growable: false);
    final String guildIdsKey = guildIds.join(',');
    final Map<String, db.Server> serversById =
        ref.watch(userProfileMutualGuildInfoProvider(guildIdsKey)).value ??
        const <String, db.Server>{};
    final List<Widget> groupRows = <Widget>[
      for (final DmConversation group in groups)
        FluxerListRow(
          leading: GroupDmAvatar.conversation(group, size: 40),
          title: dmConversationDisplayName(l10n, group),
          subtitle: l10n.userProfileGroupMemberCount(group.memberCount),
          onTap: onGroupTap == null ? null : () => onGroupTap!(group),
        ),
    ];
    final Widget communitySection = FluxerListSection(
      dividers: false,
      children: communities
          .map((UserProfileFullResponseMutualGuilds community) {
            final db.Server? server = serversById[community.id];
            final String title = server?.name ?? community.nick ?? community.id;
            final String? nick = community.nick?.trim();
            return FluxerListRow(
              leading: FluxerGuildIconAvatar(
                name: title,
                imageUrl: server == null ? null : Guild.fromRow(server).iconUrl,
                size: 40,
              ),
              title: title,
              subtitle: nick == null || nick.isEmpty
                  ? null
                  : l10n.userProfileMutualCommunityNickname(nick),
              onTap: () => onCommunityTap(community),
            );
          })
          .toList(growable: false),
    );
    if (groupRows.isEmpty) {
      return communitySection;
    }
    if (communities.isEmpty) {
      return FluxerListSection(dividers: false, children: groupRows);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerListSection(dividers: false, children: groupRows),
        SizedBox(height: context.layout.s4),
        communitySection,
      ],
    );
  }
}

class _MutualEmptyState extends StatelessWidget {
  const _MutualEmptyState({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: layout.s8, horizontal: layout.s4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          PhosphorIcon(icon, size: 40, color: colors.textPrimaryMuted),
          SizedBox(height: layout.s2),
          Text(
            label,
            style: context.textStyles.bodySmall.copyWith(
              color: colors.textPrimaryMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
