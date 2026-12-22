import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/message_author_line.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/message_author_name.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/item/author_tags.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_row_layout.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MessageClientSystemRow extends ConsumerWidget {
  const MessageClientSystemRow({
    super.key,
    required this.msg,
    required this.isGrouped,
    required this.onDismiss,
  });

  static const Color kJumpHighlightBg = Color.fromRGBO(59, 130, 246, 0.1);
  static const double kJumpHighlightBarWidth = 2;

  final Message msg;
  final bool isGrouped;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle footerTextStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textTertiary,
    );
    final TextStyle dismissTextStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textLink,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: kJumpHighlightBg,
        border: BorderDirectional(
          start: BorderSide(
            color: context.colors.brandPrimaryLight,
            width: kJumpHighlightBarWidth,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: kMessageRowPaddingHorizontal + kJumpHighlightBarWidth,
          end: kMessageRowPaddingHorizontal,
          top: isGrouped ? 2 : 8,
          bottom: isGrouped ? 2 : 8,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isGrouped)
              Padding(
                padding: const EdgeInsets.only(top: kMessageAvatarTopPadding),
                child: FluxerAvatar.user(
                  fallbackText: msg.authorName,
                  userId: msg.authorId,
                  showStatus: false,
                ),
              ),
            if (!isGrouped) const SizedBox(width: kMessageAvatarTextGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isGrouped)
                    MessageAuthorLine(
                      name: MessageAuthorName(
                        name: msg.authorName,
                        underlineOnHover: false,
                      ),
                      tags: watchMessageAuthorTagKinds(ref, msg),
                      timestamp: MessageAuthorTimestamp(
                        timestamp: msg.timestamp,
                      ),
                    ),
                  if (!isGrouped) const SizedBox(height: 2),
                  MessageMarkdown(
                    data: msg.displayedContent,
                    messageId: msg.id,
                    selectable: !isMobileLayout(context),
                    channelId: msg.channelId,
                    mentionChannels: msg.mentionChannels,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text.rich(
                      TextSpan(
                        style: footerTextStyle,
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(end: 6),
                              child: PhosphorIcon(
                                PhosphorIconsBold.eye,
                                size: 14,
                                color: footerTextStyle.color,
                              ),
                            ),
                          ),
                          TextSpan(text: l10n.chatClientSystemOnlyYouCanSee),
                          const TextSpan(text: ' '),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: MediaQuery.withNoTextScaling(
                              child: FluxerGestureDetector(
                                onTap: onDismiss,
                                child: Text(
                                  l10n.chatClientSystemDismiss,
                                  style: dismissTextStyle,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
