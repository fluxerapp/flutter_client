import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/constants/user_flags.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/utils/relationship_actions.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart';

class UserProfileModalActions extends ConsumerWidget {
  const UserProfileModalActions({
    required this.user,
    required this.displayName,
    required this.isSelf,
    required this.relationship,
    required this.onMessage,
    required this.onEditProfile,
    required this.onMore,
    super.key,
  });

  final UserPartialResponse user;
  final String displayName;
  final bool isSelf;
  final Friend? relationship;
  final VoidCallback onMessage;
  final VoidCallback onEditProfile;
  final ValueChanged<Offset> onMore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool dmsDisabled = ref.watch(
      instanceRuntimeConfigProvider.select(
        (config) => config.directMessagesDisabled,
      ),
    );
    final bool blocked = relationship?.friendStatus == FriendStatus.blocked;
    final Widget? relationshipButton = isSelf
        ? null
        : _relationshipButton(context, ref, l10n);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (isSelf)
          FluxerButton.primary(
            label: l10n.userProfileEditProfile,
            icon: PhosphorIconsFill.pencil,
            size: FluxerButtonSize.small,
            fitContent: true,
            onPressed: onEditProfile,
          )
        else if (!dmsDisabled)
          FluxerButton.primary(
            label: blocked ? l10n.userProfileOpenDm : l10n.userProfileMessage,
            icon: PhosphorIconsFill.chatTeardrop,
            size: FluxerButtonSize.small,
            fitContent: true,
            onPressed: onMessage,
          ),
        if (relationshipButton != null) ...<Widget>[
          SizedBox(width: context.layout.s2),
          relationshipButton,
        ],
        SizedBox(width: context.layout.s2),
        Builder(
          builder: (BuildContext anchorContext) => FluxerButton.secondary(
            icon: PhosphorIconsBold.dotsThree,
            isSquare: true,
            size: FluxerButtonSize.small,
            semanticLabel: l10n.uiMoreActions,
            onPressed: () {
              final RenderBox? box =
                  anchorContext.findRenderObject() as RenderBox?;
              if (box == null || !box.hasSize) {
                return;
              }
              onMore(box.localToGlobal(box.size.bottomRight(Offset.zero)));
            },
          ),
        ),
      ],
    );
  }

  Widget? _relationshipButton(
    BuildContext context,
    WidgetRef ref,
    FluxerLocalizations l10n,
  ) {
    final bool bot = user.bot ?? false;
    if (bot && !isFriendlyBot(user.flags)) {
      return null;
    }
    Widget square({
      required IconData icon,
      required String label,
      required VoidCallback onPressed,
    }) => FluxerTooltip(
      message: label,
      maxWidth: FluxerTooltipMaxWidth.xl,
      child: FluxerButton.secondary(
        icon: icon,
        isSquare: true,
        size: FluxerButtonSize.small,
        semanticLabel: label,
        onPressed: onPressed,
      ),
    );
    final String userId = user.id;
    return switch (relationship?.friendStatus) {
      FriendStatus.accepted => square(
        icon: PhosphorIconsFill.userMinus,
        label: l10n.userMenuRemoveFriend,
        onPressed: () => unawaited(
          confirmRemoveFriend(
            context,
            ref,
            userId: userId,
            displayName: displayName,
            skipConfirm: FluxerKeyModifiers.current().shift,
          ),
        ),
      ),
      FriendStatus.blocked => square(
        icon: PhosphorIconsFill.prohibit,
        label: l10n.userMenuUnblock,
        onPressed: () => unawaited(
          confirmUnblockUser(
            context,
            ref,
            userId: userId,
            displayName: displayName,
            skipConfirm: FluxerKeyModifiers.current().shift,
          ),
        ),
      ),
      FriendStatus.pendingIncoming => square(
        icon: PhosphorIconsFill.checkCircle,
        label: l10n.userMenuAcceptFriendRequest,
        onPressed: () => unawaited(acceptFriendRequestFrom(ref, userId)),
      ),
      FriendStatus.pendingOutgoing => square(
        icon: PhosphorIconsFill.clockCounterClockwise,
        label: l10n.userMenuCancelFriendRequest,
        onPressed: () => unawaited(cancelFriendRequestTo(ref, userId)),
      ),
      null => square(
        icon: PhosphorIconsFill.userPlus,
        label: l10n.userMenuAddFriend,
        onPressed: () => unawaited(sendFriendRequestTo(ref, l10n, userId)),
      ),
    };
  }
}
