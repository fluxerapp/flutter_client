import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class QuickSwitcherFriendRow extends StatelessWidget {
  const QuickSwitcherFriendRow({
    required this.friend,
    required this.onTap,
    super.key,
  });

  final Friend friend;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = FluxerLocalizations.of(context);
    final String statusLabel = _statusLabel(friend.status, l10n);
    return Material(
      color: colors.backgroundSecondaryAlt,
      borderRadius: context.layout.radiusLg,
      child: InkWell(
        onTap: onTap,
        borderRadius: context.layout.radiusLg,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: <Widget>[
              FluxerAvatar.userPresence(
                fallbackText: friend.displayName,
                userId: friend.id,
                imageUrl: FluxerMediaUrl.userAvatar(
                  userId: friend.id,
                  hash: friend.avatar,
                ),
                avatarColor: friend.avatarColor,
                size: 32,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      friend.displayName,
                      style: context.textStyles.username.copyWith(
                        fontSize: 15,
                        height: 18 / 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (statusLabel.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 1),
                      Text(
                        statusLabel,
                        style: context.textStyles.bodySmall.copyWith(
                          fontSize: 13,
                          height: 16 / 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              PhosphorIcon(
                PhosphorIconsBold.caretRight,
                size: 16,
                color: colors.textPrimaryMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _statusLabel(String status, FluxerLocalizations l10n) {
    if (status.isEmpty || status == 'offline') {
      return '';
    }
    return presenceStatusLabel(status, l10n);
  }
}
