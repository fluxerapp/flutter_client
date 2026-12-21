import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/presentation/change_friend_nickname.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/profile/utils/user_direct_actions.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

List<Widget> buildUserIdentityItems(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  final bool restricted = state.isRestricted;
  final bool voiceEnabled = scope.ref
      .read(instanceRuntimeConfigProvider)
      .voiceEnabled;
  return <Widget>[
    buildViewProfileItem(scope),
    if (!restricted && state.canMention)
      FluxerMenuItem(
        label: scope.l10n.userMenuMention,
        icon: PhosphorIconsBold.at,
        onPressed: () {
          scope.close();
          scope.ref
              .read(chatPanesProvider.notifier)
              .focused
              .read(composerFocusCoordinatorProvider)
              .insertUserMention(state.userId);
        },
      ),
    if (!restricted && !state.isSelf && !state.directMessagesDisabled)
      FluxerMenuItem(
        label: state.isBlocked
            ? scope.l10n.userProfileOpenDm
            : scope.l10n.userMenuMessage,
        icon: PhosphorIconsFill.chatCircle,
        onPressed: scope.run(
          (BuildContext host) => openDirectMessageWithUser(
            host,
            scope.ref,
            state.userId,
            blockedDisplayName: state.isBlocked ? state.displayName : null,
          ),
        ),
      ),
    if (!restricted &&
        !state.isSelf &&
        !state.directMessagesDisabled &&
        ShellTabStrip.showsTabs(scope.hostContext))
      FluxerMenuItem(
        label: scope.l10n.tabsOpenInNew,
        icon: PhosphorIconsFill.browsers,
        onPressed: scope.run(
          (BuildContext host) => openDirectMessageInNewTab(
            host,
            scope.ref,
            state.userId,
            blockedDisplayName: state.isBlocked ? state.displayName : null,
          ),
        ),
      ),
    if (!restricted &&
        !state.isSelf &&
        !state.target.isBot &&
        !state.directMessagesDisabled &&
        voiceEnabled)
      FluxerMenuItem(
        label: scope.l10n.userMenuStartVoiceCall,
        icon: PhosphorIconsFill.phone,
        onPressed: scope.run(
          (BuildContext host) =>
              startDirectCallWithUser(host, scope.ref, state.userId),
        ),
      ),
    if (!restricted && !state.isSelf)
      FluxerMenuItem(
        label: scope.l10n.userMenuAddNote,
        icon: PhosphorIconsFill.notePencil,
        onPressed: scope.run(
          (BuildContext host) => FluxerUserProfileSheet.showFull(
            host,
            userId: state.userId,
            guildId: state.target.guildId,
            autoFocusNote: true,
          ),
        ),
      ),
    if (!restricted && state.friendStatus == FriendStatus.accepted)
      FluxerMenuItem(
        label: scope.l10n.userMenuChangeFriendNickname,
        icon: PhosphorIconsFill.pencilSimple,
        onPressed: scope.run(
          (BuildContext host) => showChangeFriendNicknameSheet(
            host,
            scope.ref,
            userId: state.userId,
            username: state.user.username,
            currentNick: state.relationship?.nickname,
          ),
        ),
      ),
  ];
}

Widget buildViewProfileItem(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuViewProfile,
    icon: PhosphorIconsFill.user,
    onPressed: scope.run(
      (BuildContext host) => FluxerUserProfileSheet.show(
        host,
        userId: scope.state.userId,
        guildId: scope.state.target.guildId,
      ),
    ),
  );
}
