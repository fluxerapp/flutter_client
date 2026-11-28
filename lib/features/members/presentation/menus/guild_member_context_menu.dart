import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/members/presentation/widgets/manage_member_roles_picker.dart';
import 'package:fluxer_app/features/members/utils/guild_member_menu_state.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/profile/presentation/menus/guild_member_moderation_menu_items.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/developer.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/identity.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/relationship.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/safety.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/sheet_header.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/thread.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class GuildMemberContextMenu {
  GuildMemberContextMenu._();

  static Future<void> show(
    BuildContext context,
    WidgetRef ref, {
    required Offset position,
    required String guildId,
    required GuildMemberResponse member,
    String? channelId,
    Message? message,
  }) async {
    final (GuildMemberMenuState? menuState, UserMenuState state) = await (
      resolveGuildMemberMenuState(ref: ref, guildId: guildId, member: member),
      resolveUserMenuState(
        ref,
        UserMenuTarget(
          user: member.user,
          guildId: guildId,
          channelId: channelId,
          message: message,
          member: member,
        ),
      ),
    ).wait;
    if (!context.mounted || menuState == null) {
      return;
    }

    await FluxerActionMenu.show(
      context,
      position: position,
      sheetTitle: state.displayName,
      sheetLeading: UserMenuSheetAvatar(state: state),
      sheetSubtitle: UserMenuSheetSubtitle(state: state),
      builder: (BuildContext menuContext, VoidCallback close) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
        final UserMenuScope scope = UserMenuScope(
          hostContext: context,
          ref: ref,
          close: close,
          l10n: l10n,
          state: state,
        );
        final UserPartialResponse user = member.user;
        final bool canBefriend = !state.isSelf && !state.target.isBot;

        final List<Widget> nicknameItems = <Widget>[];
        appendGuildMemberModerationMenuItems(
          items: nicknameItems,
          context: context,
          ref: ref,
          close: close,
          l10n: l10n,
          guildId: guildId,
          userId: user.id,
          username: user.username,
          capabilities: menuState.capabilities,
          currentNick: menuState.currentNick,
          isCurrentUser: state.isSelf,
          includeNickname: true,
          includeModerationActions: false,
        );

        final List<Widget> moderationItems = <Widget>[];
        appendGuildMemberModerationMenuItems(
          items: moderationItems,
          context: context,
          ref: ref,
          close: close,
          l10n: l10n,
          guildId: guildId,
          userId: user.id,
          username: user.username,
          capabilities: menuState.capabilities,
          currentNick: menuState.currentNick,
          isCurrentUser: state.isSelf,
        );

        final Widget? removeFromThread = channelId == null
            ? null
            : buildRemoveFromThreadItem(
                scope,
                threadId: channelId,
                guildId: guildId,
              );

        return fluxerMenuGroups(<List<Widget>>[
          buildUserIdentityItems(scope),
          <Widget>[
            ...nicknameItems,
            if (canBefriend) ?buildInviteToCommunityItem(scope),
            if (canBefriend) ...buildRelationshipActionItems(scope),
          ],
          buildUserSafetyItems(scope),
          <Widget>[?removeFromThread],
          moderationItems,
          <Widget>[
            if (menuState.shouldShowRolesSubmenu)
              _rolesItem(
                hostContext: context,
                ref: ref,
                l10n: l10n,
                close: close,
                position: position,
                guildId: guildId,
                userId: user.id,
                menuState: menuState,
              ),
          ],
          buildUserDeveloperItems(scope),
        ]);
      },
    );
  }

  static Widget _rolesItem({
    required BuildContext hostContext,
    required WidgetRef ref,
    required FluxerLocalizations l10n,
    required VoidCallback close,
    required Offset position,
    required String guildId,
    required String userId,
    required GuildMemberMenuState menuState,
  }) {
    return FluxerMenuSubmenuItem(
      label: l10n.userProfileRoles,
      submenuBuilder: (BuildContext _) => <Widget>[
        ManageMemberRolesMenuContent(
          guildId: guildId,
          userId: userId,
          allGuildRoles: menuState.allGuildRoles,
          memberRoleIds: menuState.memberRoleIds,
          canManageRoles: menuState.canManageRoles,
          isGuildOwner: menuState.isGuildOwner,
          viewerHighestRole: menuState.viewerHighestRole,
        ),
      ],
      onPressed: () {
        close();
        if (!hostContext.mounted) {
          return;
        }
        unawaited(
          ManageMemberRolesPicker.show(
            hostContext,
            ref,
            position: position,
            guildId: guildId,
            userId: userId,
            allGuildRoles: menuState.allGuildRoles,
            memberRoleIds: menuState.memberRoleIds,
            canManageRoles: menuState.canManageRoles,
            isGuildOwner: menuState.isGuildOwner,
            viewerHighestRole: menuState.viewerHighestRole,
          ),
        );
      },
    );
  }
}
