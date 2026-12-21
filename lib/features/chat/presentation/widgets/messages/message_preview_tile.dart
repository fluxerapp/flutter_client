import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/blocked_author_preview.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/material_ui.dart';

class MessagePreviewTile extends ConsumerWidget {
  const MessagePreviewTile({
    required this.message,
    required this.onTap,
    this.label,
    this.onLongPress,
    this.guildId,
    this.flat = false,
    this.revealBlockedAuthor = false,
    super.key,
  });

  final Message message;
  final String? label;
  final String? guildId;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool flat;
  final bool revealBlockedAuthor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool authorBlocked =
        !revealBlockedAuthor &&
        message.isUserMessage &&
        ref.watch(
          blockedUserIdsProvider.select(
            (Set<String> ids) => ids.contains(message.authorId),
          ),
        );
    final hasLabel = label != null && label!.isNotEmpty && !authorBlocked;
    final BorderRadius radius = BorderRadius.circular(flat ? 0 : 14);
    return NewTabClickArea.resolved(
      resolve: () => messageTabRoute(ref.container, message, guildId: guildId),
      child: Padding(
        padding: EdgeInsets.only(bottom: flat ? 0 : 12),
        child: Material(
          color: flat
              ? Colors.transparent
              : context.colors.backgroundModifierHover,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            onLongPress: onLongPress,
            borderRadius: radius,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hasLabel)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                      child: Text(
                        label!,
                        style: context.textStyles.timestamp.copyWith(
                          color: context.colors.textTertiary,
                        ),
                      ),
                    ),
                  if (revealBlockedAuthor)
                    MessageItem(
                      message: message,
                      inboxPreviewMode: true,
                      hideMentionHighlight: true,
                      previewRoleGuildId: guildId,
                    )
                  else
                    BlockedAuthorPreview(
                      message: message,
                      child: MessageItem(
                        message: message,
                        inboxPreviewMode: true,
                        hideMentionHighlight: true,
                        previewRoleGuildId: guildId,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
