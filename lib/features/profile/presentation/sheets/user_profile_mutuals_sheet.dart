import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_mutual_list_type.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_mutual_list.dart';
import 'package:fluxer_app/features/profile/utils/mutual_places_label.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileMutualsSheet {
  UserProfileMutualsSheet._();

  static Future<void> show(
    BuildContext context, {
    required List<UserPartialResponse> friends,
    required List<UserProfileFullResponseMutualGuilds> communities,
    required UserProfileMutualListType initialType,
    required ValueChanged<UserPartialResponse> onFriendTap,
    required ValueChanged<UserProfileFullResponseMutualGuilds> onCommunityTap,
    List<DmConversation> groups = const <DmConversation>[],
    ValueChanged<DmConversation>? onGroupTap,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerBottomSheet.showScrollable<void>(
      context,
      title: switch (initialType) {
        UserProfileMutualListType.friends => l10n.userProfileMutualFriendsTitle,
        UserProfileMutualListType.places => mutualPlacesTitle(
          l10n,
          groupCount: groups.length,
          communityCount: communities.length,
        ),
      },
      useRootNavigator: true,
      builder: (sheetContext, scrollController, close) => _MutualsSheetBody(
        friends: friends,
        communities: communities,
        groups: groups,
        onGroupTap: onGroupTap,
        initialType: initialType,
        scrollController: scrollController,
        close: close,
        onFriendTap: onFriendTap,
        onCommunityTap: onCommunityTap,
      ),
    );
  }
}

class _MutualsSheetBody extends StatelessWidget {
  const _MutualsSheetBody({
    required this.friends,
    required this.communities,
    required this.groups,
    required this.onGroupTap,
    required this.initialType,
    required this.scrollController,
    required this.close,
    required this.onFriendTap,
    required this.onCommunityTap,
  });

  final List<UserPartialResponse> friends;
  final List<UserProfileFullResponseMutualGuilds> communities;
  final List<DmConversation> groups;
  final ValueChanged<DmConversation>? onGroupTap;
  final UserProfileMutualListType initialType;
  final ScrollController scrollController;
  final VoidCallback close;
  final ValueChanged<UserPartialResponse> onFriendTap;
  final ValueChanged<UserProfileFullResponseMutualGuilds> onCommunityTap;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return ListView(
      controller: scrollController,
      padding: FluxerBottomSheet.scrollViewPadding(
        context,
        padding: EdgeInsets.symmetric(horizontal: layout.s4),
      ),
      children: <Widget>[
        UserProfileMutualList(
          type: initialType,
          friends: friends,
          communities: communities,
          groups: groups,
          onGroupTap: onGroupTap == null
              ? null
              : (DmConversation group) {
                  close();
                  onGroupTap!(group);
                },
          onFriendTap: (UserPartialResponse friend) {
            close();
            onFriendTap(friend);
          },
          onCommunityTap: (UserProfileFullResponseMutualGuilds community) {
            close();
            onCommunityTap(community);
          },
        ),
      ],
    );
  }
}
