import 'dart:async';

import 'package:fluxer_app/core/constants/user_flags.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/utils/relationship_actions.dart';
import 'package:fluxer_app/features/guilds/utils/invites/community_invite_candidates.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Widget? buildInviteToCommunityItem(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  if (state.inviteCandidates.isEmpty) {
    return null;
  }
  return fluxerAdaptiveSubmenuItem(
    hostContext: scope.hostContext,
    label: scope.l10n.userMenuInviteToCommunity,
    close: scope.close,
    builder: (BuildContext _, VoidCallback close) => <Widget>[
      for (final CommunityInviteCandidate candidate in state.inviteCandidates)
        FluxerMenuItem(
          label: candidate.guildName,
          icon: PhosphorIconsFill.paperPlaneRight,
          onPressed: () {
            close();
            unawaited(
              sendCommunityInvite(
                scope.ref,
                scope.l10n,
                candidate: candidate,
                recipientId: state.userId,
              ),
            );
          },
        ),
    ],
  );
}

List<Widget> buildRelationshipActionItems(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  if (state.isSelf || state.isRestricted) {
    return const <Widget>[];
  }
  final bool friendlyBot =
      state.target.isBot && isFriendlyBot(state.user.flags);
  final FriendStatus? status = state.friendStatus;
  if (state.target.isBot && !friendlyBot) {
    return switch (status) {
      FriendStatus.accepted => <Widget>[
        buildRemoveFriendItem(scope, danger: false),
      ],
      FriendStatus.pendingIncoming => <Widget>[_ignoreRequest(scope)],
      FriendStatus.pendingOutgoing => <Widget>[_cancelRequest(scope)],
      _ => const <Widget>[],
    };
  }
  return switch (status) {
    FriendStatus.accepted => <Widget>[
      buildRemoveFriendItem(scope, danger: false),
    ],
    FriendStatus.pendingIncoming => <Widget>[
      _acceptRequest(scope),
      _ignoreRequest(scope),
    ],
    FriendStatus.pendingOutgoing => <Widget>[
      FluxerMenuItem(
        label: scope.l10n.userMenuFriendRequestSent,
        icon: PhosphorIconsFill.userPlus,
        enabled: false,
        onPressed: () {},
      ),
    ],
    FriendStatus.blocked => const <Widget>[],
    null => <Widget>[_sendRequest(scope)],
  };
}

Widget _sendRequest(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuAddFriend,
    icon: PhosphorIconsFill.userPlus,
    onPressed: scope.run(
      (BuildContext _) =>
          sendFriendRequestTo(scope.ref, scope.l10n, scope.state.userId),
    ),
  );
}

Widget _acceptRequest(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuAcceptFriendRequest,
    icon: PhosphorIconsFill.checkCircle,
    onPressed: scope.run(
      (BuildContext _) =>
          acceptFriendRequestFrom(scope.ref, scope.state.userId),
    ),
  );
}

Widget _ignoreRequest(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuIgnoreFriendRequest,
    icon: PhosphorIconsBold.x,
    onPressed: scope.run(
      (BuildContext _) =>
          ignoreFriendRequestFrom(scope.ref, scope.state.userId),
    ),
  );
}

Widget _cancelRequest(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuCancelFriendRequest,
    icon: PhosphorIconsFill.clockCounterClockwise,
    onPressed: scope.run(
      (BuildContext _) => cancelFriendRequestTo(scope.ref, scope.state.userId),
    ),
  );
}

Widget buildRemoveFriendItem(UserMenuScope scope, {required bool danger}) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuRemoveFriend,
    icon: PhosphorIconsFill.userMinus,
    isDanger: danger,
    onSelect: scope.runWithModifiers(
      (BuildContext host, FluxerKeyModifiers modifiers) => confirmRemoveFriend(
        host,
        scope.ref,
        userId: scope.state.userId,
        displayName: scope.state.displayName,
        skipConfirm: modifiers.shift,
      ),
    ),
  );
}
