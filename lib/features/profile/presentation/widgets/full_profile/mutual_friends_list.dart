import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/profile/presentation/menus/show_user_menu.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_empty_state.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_row.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileMutualFriendsList extends ConsumerWidget {
  const UserProfileMutualFriendsList({
    required this.friends,
    required this.onFriendTap,
    this.guildId,
    super.key,
  });

  final List<UserPartialResponse> friends;
  final String? guildId;
  final ValueChanged<UserPartialResponse> onFriendTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (friends.isEmpty) {
      return UserProfileMutualEmptyState(
        message: FluxerLocalizations.of(context).userProfileNoMutualFriends,
      );
    }
    final bool uniqueUsernames = ref.watch(uniqueUsernamesProvider);
    final Map<String, String?> nicknames = friendNicknamesById(
      ref.watch(friendsListProvider).value ?? const <Friend>[],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final UserPartialResponse friend in friends)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: UserProfileMutualRow(
              leading: FluxerAvatar.user(
                userId: friend.id,
                imageUrl: FluxerMediaUrl.userAvatar(
                  userId: friend.id,
                  hash: friend.avatar,
                ),
                fallbackText: friend.globalName ?? friend.username,
                avatarColor: friend.avatarColor,
                showStatus: false,
              ),
              title: resolveDisplayName(
                friendNickname: nicknames[friend.id],
                globalName: friend.globalName,
                username: friend.username,
              ),
              subtitle: formatUserTag(
                friend.username,
                friend.discriminator,
                uniqueUsernames: uniqueUsernames,
              ),
              onTap: () => onFriendTap(friend),
              onContextMenu: (Offset position) => showUserMenu(
                context,
                ref,
                position: position,
                userId: friend.id,
                guildId: guildId,
              ),
            ),
          ),
      ],
    );
  }
}
