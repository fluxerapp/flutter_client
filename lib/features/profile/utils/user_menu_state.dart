import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/utils/invites/community_invite_candidates.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';
import 'package:fluxer_dart/export.dart';

class UserMenuState {
  const UserMenuState({
    required this.target,
    required this.isSelf,
    required this.relationship,
    required this.canMention,
    required this.developerMode,
    required this.directMessagesDisabled,
    required this.inviteCandidates,
    required this.displayName,
    required this.tag,
    required this.avatarUrl,
  });

  final UserMenuTarget target;
  final bool isSelf;
  final Friend? relationship;
  final bool canMention;
  final bool developerMode;
  final bool directMessagesDisabled;
  final List<CommunityInviteCandidate> inviteCandidates;
  final String displayName;
  final String tag;
  final String? avatarUrl;

  UserMenuState copyWith({bool? canMention}) => UserMenuState(
    target: target,
    isSelf: isSelf,
    relationship: relationship,
    canMention: canMention ?? this.canMention,
    developerMode: developerMode,
    directMessagesDisabled: directMessagesDisabled,
    inviteCandidates: inviteCandidates,
    displayName: displayName,
    tag: tag,
    avatarUrl: avatarUrl,
  );

  UserPartialResponse get user => target.user;
  String get userId => target.userId;
  FriendStatus? get friendStatus => relationship?.friendStatus;
  bool get isBlocked => friendStatus == FriendStatus.blocked;
  bool get isRestricted => target.isSystem;
}

Future<UserPartialResponse?> resolveUserMenuUser(
  WidgetRef ref,
  String userId,
) async {
  final db.User? row = await ref
      .read(fluxerDatabaseProvider)
      .userDao
      .getUserById(userId);
  return row == null ? null : userPartialFromCachedUser(row);
}

Future<UserMenuState> resolveUserMenuState(
  WidgetRef ref,
  UserMenuTarget target,
) async {
  final String? currentUserId = ref.read(currentUserIdProvider);
  final bool isSelf = currentUserId == target.userId;
  final bool directMessagesDisabled = ref
      .read(instanceRuntimeConfigProvider)
      .directMessagesDisabled;
  final bool offerInvites =
      !isSelf && !target.isBot && !target.isSystem && !directMessagesDisabled;
  final (
    List<Friend> relationships,
    List<CommunityInviteCandidate> invites,
  ) = await (
    ref.read(friendRepositoryProvider).watchRelationships().first,
    offerInvites
        ? resolveCommunityInviteCandidates(ref, target.userId)
        : Future<List<CommunityInviteCandidate>>.value(
            const <CommunityInviteCandidate>[],
          ),
  ).wait;
  Friend? relationship;
  for (final Friend friend in relationships) {
    if (friend.id == target.userId) {
      relationship = friend;
      break;
    }
  }
  final UserPartialResponse user = target.user;
  return UserMenuState(
    target: target,
    isSelf: isSelf,
    relationship: relationship,
    canMention: ref
        .read(chatPanesProvider.notifier)
        .focused
        .read(composerFocusCoordinatorProvider)
        .canInsertUserMention,
    developerMode: ref.read(userSettingsViewModelProvider).developerMode,
    directMessagesDisabled: directMessagesDisabled,
    inviteCandidates: invites,
    displayName: resolveDisplayName(
      guildNickname: target.member?.nick,
      friendNickname: relationship?.nickname,
      globalName: user.globalName,
      username: user.username,
    ),
    tag: formatUserTag(
      user.username,
      user.discriminator,
      uniqueUsernames: ref.read(uniqueUsernamesProvider),
      bot: target.isBot,
    ),
    avatarUrl: FluxerMediaUrl.userAvatar(userId: user.id, hash: user.avatar),
  );
}
