import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/export.dart';

class MessageReactorRow extends ConsumerWidget {
  const MessageReactorRow({
    required this.user,
    required this.guildId,
    super.key,
  });

  static const double _kAvatarSize = 36;

  final UserPartialResponse user;
  final String? guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasGlobalName = user.globalName?.isNotEmpty ?? false;
    final String? resolvedGuildId = guildId;
    final GuildUserDisplay? resolved =
        resolvedGuildId == null || resolvedGuildId.isEmpty
        ? null
        : ref
              .watch(guildUserDisplayFromDbProvider((user.id, resolvedGuildId)))
              .value;
    final displayName =
        resolved?.displayName ??
        resolveDisplayName(
          friendNickname: ref.watch(friendNicknameProvider(user.id)).value,
          globalName: user.globalName,
          username: user.username,
        );

    return FluxerGestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => unawaited(
        FluxerUserProfileSheet.show(context, userId: user.id, guildId: guildId),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            FluxerAvatar.user(
              userId: user.id,
              fallbackText: displayName,
              imageUrl: FluxerMediaUrl.userAvatar(
                userId: user.id,
                hash: user.avatar,
              ),
              avatarColor: user.avatarColor,
              showStatus: false,
              size: _kAvatarSize,
            ),
            SizedBox(width: context.layout.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    displayName,
                    style: context.textStyles.label.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (hasGlobalName)
                    Text(
                      user.username,
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textTertiary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
