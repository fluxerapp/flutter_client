import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_image_kind.dart';
import 'package:fluxer_app/features/profile/presentation/menus/image_menu.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/developer.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/relationship.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/safety.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_direct_actions.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

Future<void> showUserProfileMoreMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required UserMenuState state,
  required bool canCall,
  bool hasGuildProfile = false,
  bool isShowingGlobalProfile = false,
  VoidCallback? onToggleGlobalProfile,
  String? bannerUrl,
}) {
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      final UserMenuScope scope = UserMenuScope(
        hostContext: context,
        ref: ref,
        close: close,
        l10n: l10n,
        state: state,
      );
      void runOnHost(Future<void> Function(BuildContext host) task) {
        close();
        if (context.mounted) {
          unawaited(task(context));
        }
      }

      final bool isFriend = state.friendStatus == FriendStatus.accepted;
      final String? avatarUrl = state.avatarUrl;
      return fluxerMenuGroups(<List<Widget>>[
        <Widget>[
          if (hasGuildProfile && onToggleGlobalProfile != null)
            FluxerMenuItem(
              label: isShowingGlobalProfile
                  ? l10n.userProfileViewCommunityProfile
                  : l10n.userProfileViewMainProfile,
              icon: PhosphorIconsFill.globe,
              onPressed: () {
                close();
                onToggleGlobalProfile();
              },
            ),
        ],
        <Widget>[
          if (!state.isSelf && !state.target.isBot && isFriend && canCall)
            for (final bool video in <bool>[false, true])
              FluxerMenuItem(
                label: video
                    ? l10n.uiStartVideoCall
                    : l10n.userMenuStartVoiceCall,
                icon: video
                    ? PhosphorIconsFill.videoCamera
                    : PhosphorIconsFill.phone,
                onPressed: scope.run(
                  (BuildContext host) => startDirectCallWithUser(
                    host,
                    ref,
                    state.userId,
                    startWithVideo: video,
                  ),
                ),
              ),
        ],
        <Widget>[
          FluxerMenuItem(
            label: l10n.userProfileCopyUsername,
            icon: PhosphorIconsFill.copy,
            onPressed: scope.run(
              (BuildContext host) =>
                  copyToClipboard(context: host, value: state.tag),
            ),
          ),
          buildCopyUserIdItem(scope),
        ],
        <Widget>[
          if (!state.isSelf && isFriend)
            buildRemoveFriendItem(scope, danger: true),
        ],
        buildUserSafetyItems(scope),
        if (avatarUrl != null)
          buildUserProfileImageItems(
            ref: ref,
            l10n: l10n,
            url: avatarUrl,
            kind: UserProfileImageKind.avatar,
            runOnHost: runOnHost,
          ),
        if (bannerUrl != null)
          buildUserProfileImageItems(
            ref: ref,
            l10n: l10n,
            url: bannerUrl,
            kind: UserProfileImageKind.banner,
            runOnHost: runOnHost,
          ),
      ]);
    },
  );
}
