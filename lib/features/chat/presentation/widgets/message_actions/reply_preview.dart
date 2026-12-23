import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_icon.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_pill.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_tooltip.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/reply_target.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/author_context_menu.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/author_tap_target.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/plain_text.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/references_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_reply_preference_utils.dart';
import 'package:fluxer_app/features/chat/utils/composer/reply_mention_hint.dart';
import 'package:fluxer_app/features/chat/utils/composer/typing_indicator_text.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart'
    show GuildUserDisplay, messagePrefersPersistedAuthorDisplay;
import 'package:fluxer_markdown/fluxer_markdown.dart';

const double _kReplyPreviewFontSize = 14;
const double _kReplyPreviewLineHeight = 18 / _kReplyPreviewFontSize;
const double _kReplyPreviewAuthorMaxWidthRatio = 0.3;
const double _kReplyPreviewAuthorTextGap = 5.2;

class InlineReplyPreview extends ConsumerWidget {
  final Message message;
  final String? guildId;
  final String? currentUserId;
  final bool messageDisplayCompact;

  const InlineReplyPreview({
    required this.message,
    this.guildId,
    this.currentUserId,
    this.messageDisplayCompact = false,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final parentMessageId = message.replyParentMessageId;
    if (parentMessageId == null) {
      return const SizedBox.shrink();
    }
    final parentChannelId = message.replyParentChannelId;
    final Message? windowParent = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState state) => state.channelId == parentChannelId
            ? _findMessage(state.messages, parentMessageId)
            : null,
      ),
    );
    final String referenceKey = MessageReferencesState.key(
      parentChannelId,
      parentMessageId,
    );
    ref.watch(
      messageReferencesProvider.select(
        (MessageReferencesState state) => (
          deleted: state.deletedKeys.contains(referenceKey),
          cached: state.cachedMessages[referenceKey],
        ),
      ),
    );
    final resolution = ref
        .read(messageReferencesProvider.notifier)
        .resolveSync(
          channelId: parentChannelId,
          messageId: parentMessageId,
          channelMessages: windowParent == null
              ? const <Message>[]
              : <Message>[windowParent],
        );
    final replyMsg = resolution.message;
    final String? resolvedGuildId =
        guildId ?? ref.watch(contextualGuildIdProvider);
    final String? resolvedCurrentUserId =
        currentUserId ?? ref.watch(currentUserIdProvider);
    final ChannelCollapseContext collapseContext = ref.watch(
      channelCollapseContextProvider,
    );
    final ChannelStreamType? replyCollapsedType = replyMsg == null
        ? null
        : collapseContext.collapsedTypeFor(replyMsg);
    final bool isReplyRevealed =
        replyMsg != null &&
        replyCollapsedType != null &&
        ref.watch(
          chatViewModelProvider.select(
            (ChatViewState state) =>
                state.channelId == parentChannelId &&
                isMessageInRevealedCollapsedGroup(
                  messages: state.messages,
                  messageId: replyMsg.id,
                  revealedCollapsedGroupKey: state.revealedCollapsedGroupKey,
                  context: collapseContext,
                ),
          ),
        );
    final ChannelStreamType? hiddenReplyType = isReplyRevealed
        ? null
        : replyCollapsedType;
    final String? hiddenReplyLabel = switch (hiddenReplyType) {
      ChannelStreamType.messageGroupBlocked =>
        l10n.chatReplyHiddenBlockedAuthor,
      ChannelStreamType.messageGroupSpammer =>
        l10n.chatReplyHiddenSpammerAuthor,
      _ => null,
    };
    final bool mentionsReplyAuthor =
        replyMsg != null &&
        message.mentionedUserIds.contains(replyMsg.authorId);
    final GuildUserDisplay? replyAuthorDisplay = replyMsg == null
        ? null
        : watchMessageAuthorDisplay(
            ref: ref,
            message: replyMsg,
            guildId: resolvedGuildId,
            currentUserId: resolvedCurrentUserId,
          );
    final bool prefersPersistedAuthor =
        replyMsg != null && messagePrefersPersistedAuthorDisplay(replyMsg);
    Color? roleColor;
    if (replyMsg != null &&
        resolvedGuildId != null &&
        !prefersPersistedAuthor) {
      roleColor = ref.watch(
        memberRoleColorProvider((replyMsg.authorId, resolvedGuildId)),
      );
    }
    final nameColor = (roleColor ?? context.colors.textChat).withValues(
      alpha: 0.64,
    );
    final bool authorInteractive =
        replyMsg != null &&
        !replyMsg.isSystemMessage &&
        replyMsg.authorId.isNotEmpty &&
        hiddenReplyLabel == null;
    final MessageAuthorMenuTarget? authorTarget = authorInteractive
        ? MessageAuthorMenuTarget(
            userId: replyMsg.authorId,
            channelId: replyMsg.channelId,
            guildId: resolvedGuildId,
            webhookId: replyMsg.isWebhookMessage ? replyMsg.webhookId : null,
            message: replyMsg,
          )
        : null;
    Widget authorTapTarget(Widget child) {
      if (authorTarget == null) {
        return child;
      }
      return MessageAuthorTapTarget(
        target: authorTarget,
        onOpenProfile: (BuildContext anchor) => unawaited(
          FluxerUserProfileSheet.show(
            anchor,
            userId: replyMsg!.authorId,
            guildId: resolvedGuildId,
            isWebhook: replyMsg.isWebhookMessage,
            message: replyMsg.isWebhookMessage ? replyMsg : null,
          ),
        ),
        child: child,
      );
    }

    return FluxerGestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap:
          resolution.state == MessageReferenceState.deleted ||
              hiddenReplyLabel != null
          ? null
          : () => unawaited(
              ref
                  .read(chatViewModelProvider.notifier)
                  .goToRepliedMessage(
                    channelId: parentChannelId,
                    messageId: parentMessageId,
                  ),
            ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxAuthorWidth =
              constraints.maxWidth * _kReplyPreviewAuthorMaxWidthRatio;
          return Row(
            children: [
              if (hiddenReplyLabel != null) ...[
                PhosphorIcon(
                  PhosphorIconsFill.arrowBendUpLeft,
                  size: 12,
                  color: context.colors.textPrimaryMuted,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    hiddenReplyLabel,
                    style: context.textStyles.bodySmall.copyWith(
                      color: context.colors.textPrimaryMuted,
                      fontSize: _kReplyPreviewFontSize,
                      height: _kReplyPreviewLineHeight,
                      fontStyle: FontStyle.italic,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ] else if (resolution.state == MessageReferenceState.loaded &&
                  replyMsg != null &&
                  replyAuthorDisplay != null) ...[
                if (messageDisplayCompact)
                  PhosphorIcon(
                    PhosphorIconsFill.arrowBendUpLeft,
                    size: 12,
                    color: context.colors.textPrimaryMuted,
                  )
                else
                  ExcludeSemantics(
                    child: authorTapTarget(
                      FluxerAvatar.user(
                        fallbackText: replyAuthorDisplay.displayName,
                        userId: replyMsg.authorId,
                        imageUrl: replyAuthorDisplay.avatarUrl,
                        avatarColor: replyAuthorDisplay.avatarColor,
                        size: 16,
                        showStatus: false,
                      ),
                    ),
                  ),
                const SizedBox(width: 4),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxAuthorWidth),
                  child: authorTapTarget(
                    Text(
                      '${mentionsReplyAuthor ? '@' : ''}'
                      '${replyAuthorDisplay.displayName}',
                      style: context.textStyles.label.copyWith(
                        color: nameColor,
                        fontSize: _kReplyPreviewFontSize,
                        height: _kReplyPreviewLineHeight,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
                const SizedBox(width: _kReplyPreviewAuthorTextGap),
                Expanded(
                  child: _ReplyPreviewContent(
                    message: replyMsg,
                    emptyLabel: l10n.chatReplyAttachedMedia,
                  ),
                ),
              ] else ...[
                PhosphorIcon(
                  PhosphorIconsFill.arrowBendUpLeft,
                  size: 12,
                  color: context.colors.textPrimaryMuted,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    resolution.state == MessageReferenceState.deleted
                        ? l10n.chatReplyOriginalDeleted
                        : l10n.chatReplyOriginalFailedToLoad,
                    style: context.textStyles.bodySmall.copyWith(
                      color: context.colors.textPrimaryMuted,
                      fontSize: _kReplyPreviewFontSize,
                      height: _kReplyPreviewLineHeight,
                      fontStyle: FontStyle.italic,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

final Expando<Map<String, Message>> _messagesById =
    Expando<Map<String, Message>>();

Message? _findMessage(List<Message> messages, String messageId) =>
    (_messagesById[messages] ??= <String, Message>{
      for (final Message message in messages) message.id: message,
    })[messageId];

class _ReplyPreviewContent extends ConsumerWidget {
  const _ReplyPreviewContent({required this.message, required this.emptyLabel});

  final Message message;
  final String emptyLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
      fontSize: _kReplyPreviewFontSize,
      height: _kReplyPreviewLineHeight,
    );
    final content = message.content.trim();
    if (content.isEmpty) {
      final String? pollQuestion = message.isForwarded
          ? null
          : message.poll?.question;
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      return Text(
        pollQuestion == null
            ? emptyLabel
            : l10n.notificationPollPreview(
                watchPollPlainText(
                  ref,
                  l10n,
                  pollQuestion,
                  channelId: message.channelId,
                ),
              ),
        style: style.copyWith(fontStyle: FontStyle.italic),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      );
    }
    final MessageMarkdownSettings settings =
        MessageMarkdownSettingsScope.maybeOf(context) ??
        MessageMarkdownSettings.watch(ref, context);
    return IgnorePointer(
      child: SizedBox(
        width: double.infinity,
        child: MessageMarkdownSettingsScope(
          settings: MessageMarkdownSettings(
            use12Hour: settings.use12Hour,
            alwaysUnderlineLinks: settings.alwaysUnderlineLinks,
            dimStrikethroughText: settings.dimStrikethroughText,
            animateCustomEmoji: false,
            enableTextSelection: settings.enableTextSelection,
            searchEngines: settings.searchEngines,
            selectionContextMenuBuilder: settings.selectionContextMenuBuilder,
          ),
          child: MessageMarkdown(
            data: content,
            channelId: message.channelId,
            messageId: message.id,
            mentionChannels: message.mentionChannels,
            markdownContext: FluxerMarkdownContext.restrictedInlineReply,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            baseStyle: style,
          ),
        ),
      ),
    );
  }
}

const double _kReplySpineRadius = 10;

double _replySpineRadius({
  required double start,
  required double lineTop,
  required double lineBottom,
  required double horizontalEnd,
}) => math.max(
  0,
  math.min(
    _kReplySpineRadius,
    math.min(lineBottom - lineTop, horizontalEnd - start),
  ),
);

class ReplyConnectorPainter extends CustomPainter {
  final double avatarCenterX;
  final double lineTop;
  final double lineBottom;
  final double horizontalEnd;
  final Color color;
  final TextDirection textDirection;

  ReplyConnectorPainter({
    required this.avatarCenterX,
    required this.lineTop,
    required this.lineBottom,
    required this.horizontalEnd,
    required this.color,
    this.textDirection = TextDirection.ltr,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt;

    if (textDirection == TextDirection.rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }

    final double radius = _replySpineRadius(
      start: avatarCenterX,
      lineTop: lineTop,
      lineBottom: lineBottom,
      horizontalEnd: horizontalEnd,
    );
    final path = Path()
      ..moveTo(avatarCenterX, lineBottom)
      ..lineTo(avatarCenterX, lineTop + radius)
      ..arcToPoint(
        Offset(avatarCenterX + radius, lineTop),
        radius: Radius.circular(radius),
      )
      ..lineTo(horizontalEnd, lineTop);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ReplyConnectorPainter oldDelegate) =>
      avatarCenterX != oldDelegate.avatarCenterX ||
      lineTop != oldDelegate.lineTop ||
      lineBottom != oldDelegate.lineBottom ||
      horizontalEnd != oldDelegate.horizontalEnd ||
      color != oldDelegate.color ||
      textDirection != oldDelegate.textDirection;
}

class CompactReplyConnectorPainter extends CustomPainter {
  final double spineCenterX;
  final double lineTop;
  final double lineBottom;
  final double horizontalEnd;
  final Color color;
  final TextDirection textDirection;

  CompactReplyConnectorPainter({
    required this.spineCenterX,
    required this.lineTop,
    required this.lineBottom,
    required this.horizontalEnd,
    required this.color,
    this.textDirection = TextDirection.ltr,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (horizontalEnd <= spineCenterX) {
      return;
    }
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt;

    if (textDirection == TextDirection.rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }

    final double radius = _replySpineRadius(
      start: spineCenterX,
      lineTop: lineTop,
      lineBottom: lineBottom,
      horizontalEnd: horizontalEnd,
    );
    final path = Path()
      ..moveTo(spineCenterX, lineBottom)
      ..lineTo(spineCenterX, lineTop + radius)
      ..arcToPoint(
        Offset(spineCenterX + radius, lineTop),
        radius: Radius.circular(radius),
      )
      ..lineTo(horizontalEnd, lineTop);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CompactReplyConnectorPainter oldDelegate) =>
      spineCenterX != oldDelegate.spineCenterX ||
      lineTop != oldDelegate.lineTop ||
      lineBottom != oldDelegate.lineBottom ||
      horizontalEnd != oldDelegate.horizontalEnd ||
      color != oldDelegate.color ||
      textDirection != oldDelegate.textDirection;
}

class ReplyInputBar extends ConsumerWidget {
  final Message replyTo;
  final String guildId;
  final bool shouldReplyMention;
  final ValueChanged<bool> onToggleMention;
  final VoidCallback onCancel;
  final bool wideComposerAction;

  const ReplyInputBar({
    required this.replyTo,
    required this.guildId,
    required this.shouldReplyMention,
    required this.onToggleMention,
    required this.onCancel,
    this.wideComposerAction = false,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final GuildUserDisplay replyAuthorDisplay = watchMessageAuthorDisplay(
      ref: ref,
      message: replyTo,
      guildId: guildId.isEmpty ? null : guildId,
      currentUserId: currentUserId,
    );
    final bool isOwnMessage =
        currentUserId != null && replyTo.authorId == currentUserId;
    final bool isWebhook =
        replyTo.webhookId != null && replyTo.webhookId!.isNotEmpty;
    final bool canMention = guildId.isNotEmpty && !isOwnMessage && !isWebhook;
    final bool shouldMention = shouldReplyMention && canMention;
    final Color activeMentionColor = context.colors.markupMentionText;
    final TextStyle replyingToStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    );
    final List<String> replyingToParts = l10n
        .chatReplyingTo(kTypingIndicatorNamePlaceholder)
        .split(kTypingIndicatorNamePlaceholder);
    final Widget title = Text.rich(
      TextSpan(
        style: context.textStyles.bodySmall,
        children: [
          TextSpan(text: replyingToParts.first, style: replyingToStyle),
          TextSpan(
            text: replyAuthorDisplay.displayName,
            style: context.textStyles.categoryName.copyWith(
              color: context.colors.textChat,
            ),
          ),
          if (replyingToParts.length > 1)
            TextSpan(text: replyingToParts[1], style: replyingToStyle),
        ],
      ),
      overflow: TextOverflow.ellipsis,
    );
    final Color inactiveMentionColor = wideComposerAction
        ? context.colors.textPrimaryMuted
        : context.colors.textTertiaryMuted;
    final Color mentionColor = shouldMention
        ? activeMentionColor
        : inactiveMentionColor;
    final ReplyMentionHint hint = ReplyMentionHint.resolve(
      l10n: l10n,
      rule: MentionReplyRule.fromFlags(
        canMention ? _watchMentionReplyFlags(ref) : 0,
      ),
      shouldMention: shouldMention,
      authorNickname: replyAuthorDisplay.displayName,
    );
    final Color lockBackground = wideComposerAction
        ? context.colors.backgroundSecondaryLighter
        : context.colors.backgroundTextarea;
    void toggleMention() => unawaited(
      _toggleMention(
        context: context,
        rule: hint.rule,
        shouldMention: shouldMention,
        authorNickname: replyAuthorDisplay.displayName,
        onToggleMention: onToggleMention,
      ),
    );
    final Widget? mentionToggle = canMention
        ? FluxerTooltip(
            richMessage: ReplyMentionTooltipContent(lines: hint.tooltipLines),
            child: Semantics(
              container: true,
              button: true,
              toggled: shouldMention,
              label: l10n.chatReplyMentionAccessibilityLabel,
              hint: hint.semanticHint,
              onTap: toggleMention,
              excludeSemantics: true,
              child: InkWell(
                onTap: toggleMention,
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: wideComposerAction ? 6 : 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ReplyMentionIcon(
                        size: wideComposerAction ? 20 : 14,
                        color: mentionColor,
                        lock: hint.lock,
                        lockBackground: lockBackground,
                      ),
                      SizedBox(width: wideComposerAction ? 4 : 3),
                      Text(
                        shouldMention
                            ? l10n.chatReplyMentionOn
                            : l10n.chatReplyMentionOff,
                        style: context.textStyles.categoryName.copyWith(
                          color: mentionColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        : null;
    return _ComposerModeAnnouncement(
      messageId: replyTo.id,
      message: l10n.composerA11yReplyingTo(replyAuthorDisplay.displayName),
      child: _buildBar(
        context: context,
        ref: ref,
        l10n: l10n,
        title: title,
        mentionToggle: mentionToggle,
        replyingToParts: replyingToParts,
        authorName: replyAuthorDisplay.displayName,
        canMention: canMention,
        shouldMention: shouldMention,
        hint: hint,
        lockBackground: lockBackground,
      ),
    );
  }

  int _watchMentionReplyFlags(WidgetRef ref) {
    final int? memberFlags = ref.watch(
      memberRowByGuildProvider((
        replyTo.authorId,
        guildId,
      )).select((AsyncValue<db.Member?> member) => member.value?.mentionFlags),
    );
    final int? userFlags = ref.watch(
      userRowProvider(
        replyTo.authorId,
      ).select((AsyncValue<db.User?> user) => user.value?.mentionFlags),
    );
    return resolveMentionReplyFlags(
      memberMentionFlags: memberFlags,
      userMentionFlags: userFlags,
    );
  }

  Widget _buildBar({
    required BuildContext context,
    required WidgetRef ref,
    required FluxerLocalizations l10n,
    required Widget title,
    required Widget? mentionToggle,
    required List<String> replyingToParts,
    required String authorName,
    required bool canMention,
    required bool shouldMention,
    required ReplyMentionHint hint,
    required Color lockBackground,
  }) {
    if (wideComposerAction && usesDesktopPointerUi(context)) {
      return _buildDesktopBar(
        context: context,
        ref: ref,
        l10n: l10n,
        replyingToParts: replyingToParts,
        authorName: authorName,
        canMention: canMention,
        shouldMention: shouldMention,
        hint: hint,
        lockBackground: lockBackground,
      );
    }
    if (!wideComposerAction) {
      return MobileComposerHeader(
        title: title,
        trailing: mentionToggle,
        closeLabel: l10n.chatReplyCancel,
        onClose: onCancel,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Expanded(child: title),
          ?mentionToggle,
          Semantics(
            label: l10n.chatReplyCancel,
            child: IconButton(
              icon: const PhosphorIcon(PhosphorIconsFill.xCircle, size: 16),
              color: context.colors.textPrimaryMuted,
              onPressed: onCancel,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopBar({
    required BuildContext context,
    required WidgetRef ref,
    required FluxerLocalizations l10n,
    required List<String> replyingToParts,
    required String authorName,
    required bool canMention,
    required bool shouldMention,
    required ReplyMentionHint hint,
    required Color lockBackground,
  }) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
      child: Row(
        spacing: 2,
        children: <Widget>[
          Expanded(
            child: ReplyBarTarget(
              prefix: replyingToParts.first,
              authorName: authorName,
              suffix: replyingToParts.length > 1 ? replyingToParts[1] : '',
              semanticLabel: l10n.chatReplyJumpToMessage(authorName),
              onPressed: () => ref
                  .read(chatViewModelProvider.notifier)
                  .scrollToMessage(replyTo.id),
            ),
          ),
          if (canMention)
            ReplyMentionPill(
              mentioning: shouldMention,
              label: shouldMention
                  ? l10n.chatReplyMentionOn
                  : l10n.chatReplyMentionOff,
              tooltipLines: hint.tooltipLines,
              semanticLabel: l10n.chatReplyMentionAccessibilityLabel,
              semanticHint: hint.semanticHint,
              lock: hint.lock,
              lockBackground: lockBackground,
              onPressed: () => unawaited(
                _toggleMention(
                  context: context,
                  rule: hint.rule,
                  shouldMention: shouldMention,
                  authorNickname: authorName,
                  onToggleMention: onToggleMention,
                ),
              ),
            ),
          FluxerButton.desktop(
            icon: PhosphorIconsRegular.xCircle,
            semanticLabel: l10n.chatReplyCancel,
            showTooltip: true,
            extent: 32,
            borderRadius: 6,
            hoverBackground: Colors.transparent,
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }

  Future<void> _toggleMention({
    required BuildContext context,
    required MentionReplyRule rule,
    required bool shouldMention,
    required String authorNickname,
    required ValueChanged<bool> onToggleMention,
  }) async {
    final bool next = !shouldMention;
    if (rule.conflictsWith(mentioning: next)) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      await FluxerConfirmModal.show(
        context,
        title: l10n.chatReplyMentionOverrideTitle,
        description: rule.defaultMention ?? false
            ? l10n.chatReplyMentionPrefersMentionBody(authorNickname)
            : l10n.chatReplyMentionPrefersNoMentionBody(authorNickname),
        confirmLabel: l10n.chatReplyMentionIgnorePreference,
        onConfirm: () => onToggleMention(next),
      );
      return;
    }
    onToggleMention(next);
  }
}

class EditingInputBar extends ConsumerWidget {
  final VoidCallback onCancel;
  final bool wideComposerAction;

  const EditingInputBar({
    required this.onCancel,
    this.wideComposerAction = false,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? editingMessageId = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState state) => state.editingMessage?.id,
      ),
    );
    final Widget icon = PhosphorIcon(
      PhosphorIconsFill.pencilSimple,
      size: wideComposerAction ? 16 : 14,
      color: context.colors.textPrimaryMuted,
    );
    final Widget title = Text(
      l10n.chatEditingMessage,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textPrimaryMuted,
      ),
      overflow: TextOverflow.ellipsis,
    );
    return _ComposerModeAnnouncement(
      messageId: editingMessageId,
      message: l10n.composerA11yEditingMessage,
      child: _buildBar(l10n: l10n, icon: icon, title: title, context: context),
    );
  }

  Widget _buildBar({
    required BuildContext context,
    required FluxerLocalizations l10n,
    required Widget icon,
    required Widget title,
  }) {
    if (!wideComposerAction) {
      return MobileComposerHeader(
        leading: icon,
        title: title,
        closeLabel: l10n.cancel,
        onClose: onCancel,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 8),
          Expanded(child: title),
          Semantics(
            label: l10n.cancel,
            child: IconButton(
              icon: const PhosphorIcon(PhosphorIconsFill.xCircle, size: 16),
              color: context.colors.textPrimaryMuted,
              onPressed: onCancel,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
            ),
          ),
        ],
      ),
    );
  }
}

class _ComposerModeAnnouncement extends ConsumerStatefulWidget {
  const _ComposerModeAnnouncement({
    required this.messageId,
    required this.message,
    required this.child,
  });

  final String? messageId;
  final String message;
  final Widget child;

  @override
  ConsumerState<_ComposerModeAnnouncement> createState() =>
      _ComposerModeAnnouncementState();
}

class _ComposerModeAnnouncementState
    extends ConsumerState<_ComposerModeAnnouncement> {
  @override
  void initState() {
    super.initState();
    _scheduleAnnouncement();
  }

  @override
  void didUpdateWidget(_ComposerModeAnnouncement oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.messageId != widget.messageId) {
      _scheduleAnnouncement();
    }
  }

  void _scheduleAnnouncement() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final String? messageId = widget.messageId;
      if (!mounted ||
          messageId == null ||
          !ref
              .read(chatViewModelProvider.notifier)
              .takeUserComposerModeChange(messageId)) {
        return;
      }
      announceForScreenReader(context, widget.message);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
