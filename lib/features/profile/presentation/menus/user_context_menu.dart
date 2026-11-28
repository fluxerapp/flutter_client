import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/developer.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/identity.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/relationship.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/safety.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/sheet_header.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

typedef UserMenuExtraGroupBuilder = List<Widget> Function(UserMenuScope scope);

class UserContextMenu {
  UserContextMenu._();

  static Future<void> show(
    BuildContext context,
    WidgetRef ref, {
    required Offset position,
    required String userId,
    UserPartialResponse? user,
    String? channelId,
    Message? message,
    UserMenuExtraGroupBuilder? extraGroup,
    String? fallbackName,
  }) async {
    final UserPartialResponse? storedUser =
        user ?? await resolveUserMenuUser(ref, userId);
    if (!context.mounted) {
      return;
    }
    final UserPartialResponse resolvedUser =
        storedUser ??
        UserPartialResponse(
          id: userId,
          username: fallbackName ?? userId,
          discriminator: '0',
          globalName: fallbackName,
          avatar: null,
          avatarColor: null,
          flags: 0,
        );
    final UserMenuState state = await resolveUserMenuState(
      ref,
      UserMenuTarget(
        user: resolvedUser,
        channelId: channelId,
        message: message,
      ),
    );
    if (!context.mounted) {
      return;
    }
    await FluxerActionMenu.show(
      context,
      position: position,
      sheetTitle: state.displayName,
      sheetLeading: UserMenuSheetAvatar(state: state),
      sheetSubtitle: storedUser == null
          ? null
          : UserMenuSheetSubtitle(state: state),
      builder: (BuildContext menuContext, VoidCallback close) {
        final UserMenuScope scope = UserMenuScope(
          hostContext: context,
          ref: ref,
          close: close,
          l10n: FluxerLocalizations.of(menuContext),
          state: state,
        );
        if (state.isRestricted) {
          return fluxerMenuGroups(<List<Widget>>[
            <Widget>[buildViewProfileItem(scope)],
            buildUserDeveloperItems(scope),
          ]);
        }
        final bool canBefriend = !state.isSelf && !state.target.isBot;
        return fluxerMenuGroups(<List<Widget>>[
          buildUserIdentityItems(scope),
          if (extraGroup != null) extraGroup(scope),
          <Widget>[
            if (canBefriend) ?buildInviteToCommunityItem(scope),
            if (canBefriend) ...buildRelationshipActionItems(scope),
          ],
          buildUserSafetyItems(scope),
          buildUserDeveloperItems(scope),
        ]);
      },
    );
  }
}
