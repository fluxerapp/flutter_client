import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/utils/invites/community_invite_candidates.dart';
import 'package:fluxer_app/features/members/presentation/widgets/user_profile_roles_section.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_image_kind.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_modal_callbacks.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_modal_data.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_modal_tab.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_mutual_community.dart';
import 'package:fluxer_app/features/profile/presentation/menus/image_menu.dart';
import 'package:fluxer_app/features/profile/presentation/menus/profile_more_menu.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/action_buttons.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/frame.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_friends_list.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/mutual_places_list.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/full_profile/note_editor.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_bio_card.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_connections_section.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_header.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_image_menu_target.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_limited_notice.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/voice_activity/section.dart';
import 'package:fluxer_app/features/profile/providers/mutual_groups_provider.dart';
import 'package:fluxer_app/features/profile/utils/mutual_places_label.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_smooth_scrollbar.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileModalContent extends ConsumerStatefulWidget {
  const UserProfileModalContent({
    required this.data,
    required this.callbacks,
    this.autoFocusNote = false,
    super.key,
  });

  final UserProfileModalData data;
  final UserProfileModalCallbacks callbacks;
  final bool autoFocusNote;

  @override
  ConsumerState<UserProfileModalContent> createState() =>
      _UserProfileModalContentState();
}

class _UserProfileModalContentState
    extends ConsumerState<UserProfileModalContent> {
  UserProfileModalTab _tab = UserProfileModalTab.overview;
  final ScrollController _scrollController = ScrollController();

  static const double _kSectionGap = 20;
  static const double _kConnectionsTopMargin = 12;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<UserProfileModalTab> _tabs(UserProfileModalData data) =>
      <UserProfileModalTab>[
        UserProfileModalTab.overview,
        if (!data.isBot) UserProfileModalTab.mutualFriends,
        UserProfileModalTab.mutualPlaces,
      ];

  String _tabLabel(
    FluxerLocalizations l10n,
    UserProfileModalTab tab, {
    required int groupCount,
    required int communityCount,
  }) => switch (tab) {
    UserProfileModalTab.overview => l10n.userProfileTabOverview,
    UserProfileModalTab.mutualFriends => l10n.userProfileMutualFriends(
      widget.data.mutualFriends.length,
    ),
    UserProfileModalTab.mutualPlaces => mutualPlacesLabel(
      l10n,
      groupCount: groupCount,
      communityCount: communityCount,
    ),
  };

  List<UserProfileMutualCommunity> _watchMutualCommunities() {
    final List<Guild> guilds = ref.watch(
      guildListViewModelProvider.select((GuildListViewState s) => s.guilds),
    );
    final Map<String, Guild> byId = <String, Guild>{
      for (final Guild guild in guilds) guild.id: guild,
    };
    return <UserProfileMutualCommunity>[
      for (final UserProfileFullResponseMutualGuilds mutual
          in widget.data.mutualCommunities)
        if (byId[mutual.id] case final Guild guild)
          UserProfileMutualCommunity(guild: guild, nick: mutual.nick),
    ];
  }

  void _openMore(Offset position, UserPartialResponse user) {
    final UserProfileModalData data = widget.data;
    unawaited(
      showUserProfileMoreMenu(
        context,
        ref,
        position: position,
        state: UserMenuState(
          target: UserMenuTarget(user: user, guildId: data.profileGuildId),
          isSelf: data.isCurrentUser,
          relationship: data.relationship,
          canMention: false,
          developerMode: false,
          directMessagesDisabled: false,
          inviteCandidates: const <CommunityInviteCandidate>[],
          displayName: data.displayName,
          tag: formatUserTag(
            data.username,
            data.discriminator,
            uniqueUsernames: ref.read(uniqueUsernamesProvider),
            bot: data.isBot,
          ),
          avatarUrl: data.avatarUrl,
        ),
        canCall: data.canCall,
        hasGuildProfile: data.hasGuildProfile,
        isShowingGlobalProfile: data.isShowingGlobalProfile,
        onToggleGlobalProfile: widget.callbacks.onToggleGlobalProfile,
        bannerUrl: data.bannerUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final UserProfileModalData data = widget.data;
    final List<DmConversation> groups = ref.watch(
      mutualGroupsProvider(data.userId),
    );
    final List<UserProfileMutualCommunity> communities =
        _watchMutualCommunities();
    final List<UserProfileModalTab> tabs = _tabs(data);
    final UserProfileModalTab tab = tabs.contains(_tab)
        ? _tab
        : UserProfileModalTab.overview;
    final UserPartialResponse? user = data.user;
    return UserProfileModalFrame(
      accentColor: data.accentColor,
      bannerUrl: data.bannerUrl,
      onBannerSecondaryTap: (Offset position) => unawaited(
        showUserProfileImageMenu(
          context,
          ref,
          position: position,
          url: data.bannerUrl,
          kind: UserProfileImageKind.banner,
        ),
      ),
      avatar: UserProfileImageMenuTarget(
        onMenu: (Offset position) => unawaited(
          showUserProfileImageMenu(
            context,
            ref,
            position: position,
            url: data.avatarUrl,
            kind: UserProfileImageKind.avatar,
          ),
        ),
        child: _ModalAvatar(data: data),
      ),
      actions: user == null
          ? const SizedBox.shrink()
          : UserProfileModalActions(
              user: user,
              displayName: data.displayName,
              isSelf: data.isCurrentUser,
              relationship: data.relationship,
              onMessage: widget.callbacks.onMessage,
              onEditProfile: widget.callbacks.onEditProfile,
              onMore: (Offset position) => _openMore(position, user),
            ),
      info: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (data.profileLimited) ...<Widget>[
            const UserProfileLimitedNotice(),
            SizedBox(height: context.layout.s2),
          ],
          UserProfileHeader(
            username: data.username,
            discriminator: data.discriminator,
            displayName: data.displayName,
            badges: data.profileBadges,
            customStatus: data.customStatus,
            pronouns: data.pronouns,
            isBot: data.isBot,
            isSystem: data.isSystem,
            isCurrentUser: data.isCurrentUser,
          ),
        ],
      ),
      tabs: data.isCurrentUser
          ? null
          : FluxerTabs(
              tabs: <FluxerTab>[
                for (final UserProfileModalTab item in tabs)
                  FluxerTab(
                    label: _tabLabel(
                      l10n,
                      item,
                      groupCount: groups.length,
                      communityCount: communities.length,
                    ),
                  ),
              ],
              selectedIndex: tabs.indexOf(tab),
              onChanged: (int index) {
                if (_scrollController.hasClients) {
                  _scrollController.jumpTo(0);
                }
                setState(() => _tab = tabs[index]);
              },
            ),
      body: FluxerSmoothScrollbar(
        controller: _scrollController,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: _buildTab(tab, groups, communities),
        ),
      ),
    );
  }

  Widget _buildTab(
    UserProfileModalTab tab,
    List<DmConversation> groups,
    List<UserProfileMutualCommunity> communities,
  ) {
    final UserProfileModalData data = widget.data;
    final UserProfileModalCallbacks callbacks = widget.callbacks;
    return switch (tab) {
      UserProfileModalTab.overview => _buildOverview(data),
      UserProfileModalTab.mutualFriends => UserProfileMutualFriendsList(
        friends: data.mutualFriends,
        guildId: data.profileGuildId,
        onFriendTap: (UserPartialResponse friend) =>
            callbacks.onOpenUser(friend.id),
      ),
      UserProfileModalTab.mutualPlaces => UserProfileMutualPlacesList(
        groups: groups,
        communities: communities,
        onGroupTap: callbacks.onOpenGroup,
        onCommunityTap: callbacks.onOpenCommunity,
      ),
    };
  }

  Widget _buildOverview(UserProfileModalData data) {
    final String? guildId = data.profileGuildId;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          UserProfileVoiceActivitySection(
            userId: data.userId,
            onNavigate: widget.callbacks.onClose,
            showAll: true,
            padding: const EdgeInsets.only(bottom: _kSectionGap),
          ),
          UserProfileBioCard(
            compact: true,
            sectionGap: _kSectionGap,
            bio: data.bio,
            userId: data.userId,
            guildId: guildId,
            accountMemberSince: data.accountMemberSince,
            guildMemberSince: data.guildMemberSince,
            guildName: data.guildName,
            guildIconUrl: data.guildIconUrl,
            timezoneOffset: data.timezoneOffset,
          ),
          if (guildId != null) ...<Widget>[
            const SizedBox(height: _kSectionGap),
            UserProfileRolesSection(
              guildId: guildId,
              userId: data.userId,
              memberRoles: data.memberRoles,
              memberRoleIds: data.memberRoleIds,
              allGuildRoles: data.allGuildRoles,
              canManageRoles: data.canManageRoles,
              isGuildOwner: data.isGuildOwner,
              viewerHighestRole: data.viewerHighestRole,
              compact: true,
            ),
          ],
          if (data.connections.isNotEmpty) ...<Widget>[
            const SizedBox(height: _kSectionGap + _kConnectionsTopMargin),
            UserProfileConnectionsSection(
              connections: data.connections,
              embedded: true,
              variant: UserProfileConnectionsVariant.cards,
            ),
          ],
          if (!data.isCurrentUser) ...<Widget>[
            const SizedBox(height: _kSectionGap),
            UserProfileNoteEditor(
              userId: data.userId,
              note: data.note,
              autoFocus: widget.autoFocusNote,
            ),
          ],
        ],
      ),
    );
  }
}

class _ModalAvatar extends StatelessWidget {
  const _ModalAvatar({required this.data});

  final UserProfileModalData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UserProfileModalFrame.kAvatarRing),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colors.backgroundPrimary,
      ),
      child: FluxerAvatar.userPresence(
        userId: data.userId,
        imageUrl: data.avatarUrl,
        fallbackText: data.displayName,
        avatarColor: data.avatarColor,
        size: UserProfileModalFrame.kAvatarSize,
        semanticLabel: data.displayName,
      ),
    );
  }
}
