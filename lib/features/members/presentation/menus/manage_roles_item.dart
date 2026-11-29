import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/members/presentation/widgets/manage_member_roles_picker.dart';
import 'package:fluxer_app/features/members/utils/guild_member_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget buildManageRolesMenuItem({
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
