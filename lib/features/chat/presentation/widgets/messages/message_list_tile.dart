import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_tile_scope.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'sheets/attachment_alt_text_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'sheets/delete_message_confirm_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'sheets/forward_message_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'sheets/remove_all_reactions_confirm_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'sheets/system_message_actions_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/blocked_message_groups.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/date_separator.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_row_motion.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/system/desktop_frame.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/system_message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/unread_dividers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/utils/messages/action_permissions.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/chat/utils/messages/grouping_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/pinned_system_message_navigation.dart';
import 'package:fluxer_app/features/moderation/domain/iar_context.dart';
import 'package:fluxer_app/features/moderation/presentation/report_flow/open_report_flow.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/threads/presentation/browser_sheet.dart';
import 'package:fluxer_app/features/threads/presentation/thread_messages.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class MessageListTile extends StatelessWidget {
  factory MessageListTile({
    required MessageListContext listContext,
    required List<ChannelStreamItem> stream,
    required int dataIndex,
    required MessageTileScope scope,
  }) {
    return MessageListTile._(
      key: ValueKey<String>(keyFor(stream, dataIndex)),
      listContext: listContext,
      stream: stream,
      dataIndex: dataIndex,
      scope: scope,
    );
  }

  const MessageListTile._({
    super.key,
    required this.listContext,
    required this.stream,
    required this.dataIndex,
    required this.scope,
  });

  final MessageListContext listContext;
  final List<ChannelStreamItem> stream;
  final int dataIndex;
  final MessageTileScope scope;

  static String keyFor(List<ChannelStreamItem> stream, int dataIndex) {
    final ChannelStreamItem item = stream[dataIndex];
    return switch (item.type) {
      ChannelStreamType.divider when dataIndex + 1 < stream.length =>
        channelStreamDividerKey(stream[dataIndex + 1].messages.first.id),
      _ when item.type.isCollapsedGroup => 'group-${item.groupKey}',
      _ => 'msg-${item.singleMessage?.id ?? dataIndex}',
    };
  }

  @override
  Widget build(BuildContext context) {
    final ChannelStreamItem item = stream[dataIndex];
    final String? messageId = item.singleMessage?.id;
    return MessageListRowMotion(
      tracker: listContext.motion,
      messageId: item.type == ChannelStreamType.message ? messageId : null,
      child: _streamItem(item),
    );
  }

  Widget _streamItem(ChannelStreamItem item) {
    final MessageListContext ctx = listContext;
    switch (item.type) {
      case ChannelStreamType.divider:
        if (item.dividerDate == null) {
          return const SizedBox.shrink();
        }
        if (item.dividerHasUnread) {
          return UnreadDateSeparator(date: item.dividerDate!);
        }
        return MessageDateSeparator(date: item.dividerDate!);
      case ChannelStreamType.messageGroupBlocked:
      case ChannelStreamType.messageGroupSpammer:
        if (ctx.hideBlockedMessages &&
            item.type == ChannelStreamType.messageGroupBlocked) {
          return const SizedBox.shrink();
        }
        final String? groupKey = item.groupKey;
        final bool isRevealed =
            groupKey != null && scope.revealedCollapsedGroupKey == groupKey;
        final double leadingSpacing = leadingGroupSpacingBeforeStreamItem(
          stream,
          dataIndex,
          spacing: scope.renderSettings.messageGroupSpacing,
        );
        Widget buildGroup() {
          return UnreadSeparatorOverlay(
            show:
                item.showUnreadDividerBefore &&
                (!isRevealed || item.unreadMessageId == item.messages.first.id),
            lineCenter: leadingSpacing / 2,
            child: BlockedMessageGroups(
              item: item,
              isRevealed: isRevealed,
              leadingGroupSpacing: leadingSpacing,
              leadingPreviousMessage: resolvePreviousMessageForStreamItem(
                stream,
                dataIndex,
              ),
              onToggle: () {
                if (groupKey == null) {
                  return;
                }
                ctx.chatViewModel.setCollapsedGroupRevealed(groupKey);
                if (ctx.scroll.isNearLiveTail()) {
                  ctx.chatViewModel.scrollToBottom();
                }
              },
              messageBuilder: (Message message, Message? previousMessage) {
                return MessageListRowMotion(
                  tracker: ctx.motion,
                  messageId: message.id,
                  child: _messageTile(
                    message: message,
                    previousMessage: previousMessage,
                    showUnreadOverlay:
                        isRevealed &&
                        message.id == item.unreadMessageId &&
                        message.id != item.messages.first.id,
                  ),
                );
              },
            ),
          );
        }

        if (isRevealed) {
          return buildGroup();
        }
        final Object signature = (
          item.type,
          item.messages.length,
          item.showUnreadDividerBefore,
          item.unreadMessageId,
          scope.highlightedMessageId,
          scope.replyingToMessageId,
          leadingSpacing,
        );
        return ctx.tileCache.resolve('group-$groupKey', signature, buildGroup);
      case ChannelStreamType.message:
        final Message? message = item.singleMessage;
        if (message == null) {
          return const SizedBox.shrink();
        }
        return _messageTile(
          message: message,
          previousMessage: resolvePreviousMessageForStreamItem(
            stream,
            dataIndex,
          ),
          showUnreadOverlay: item.showUnreadDividerBefore,
          forceLeadingSpacing: followsCollapsedGroup(stream, dataIndex),
        );
    }
  }

  Widget _messageTile({
    required Message message,
    required Message? previousMessage,
    bool showUnreadOverlay = false,
    bool forceLeadingSpacing = false,
  }) {
    final bool startsNewDay =
        previousMessage == null ||
        !isSameLocalDay(message.timestamp, previousMessage.timestamp);
    final bool isGrouped = shouldGroupMessages(message, previousMessage);
    final bool isJumpHighlighted =
        message.id == scope.highlightedMessageId ||
        message.id == scope.replyingToMessageId;
    final bool isAuthorBlocked = scope.blockedUserIds.contains(
      message.authorId,
    );
    final bool canAddReactions = scope.canAddReactions && !isAuthorBlocked;
    final double groupLeading = leadingGroupSpacing(
      isGroupStart: !isGrouped,
      isNewDay: startsNewDay,
      hasPrevious: previousMessage != null || forceLeadingSpacing,
      bothSystem:
          message.isSystemMessage &&
          (previousMessage?.isSystemMessage ?? false),
      spacing: scope.renderSettings.messageGroupSpacing,
    );
    final double leading = showUnreadOverlay
        ? math.max(
            groupLeading > 0
                ? groupLeading
                : scope.renderSettings.messageGroupSpacing,
            kUnreadDividerHeight,
          )
        : groupLeading;
    final Object layoutSignature = (
      isGrouped,
      showUnreadOverlay,
      isJumpHighlighted,
      scope.currentUserId,
      scope.isDmChannel,
      scope.guildId,
      scope.channelPermissionBits,
      scope.canSendMessages,
      canAddReactions,
      scope.canPinMessage,
      scope.canManageMessages,
      scope.renderSettings,
      leading,
      scope.isGuildSendDisabled,
      scope.renderSettings.messageDisplayCompact,
    );
    return listContext.tileCache.resolve(
      message.id,
      layoutSignature,
      () => _MessageTile(
        listContext: listContext,
        scope: scope,
        message: message,
        isGrouped: isGrouped,
        isJumpHighlighted: isJumpHighlighted,
        canAddReactions: canAddReactions,
        leadingGroupSpacing: leading,
        showUnreadOverlay: showUnreadOverlay,
      ),
      message: message,
    );
  }
}

class _MessageTile extends StatelessWidget {
  const _MessageTile({
    required this.listContext,
    required this.scope,
    required this.message,
    required this.isGrouped,
    required this.isJumpHighlighted,
    required this.canAddReactions,
    required this.leadingGroupSpacing,
    required this.showUnreadOverlay,
  });

  final MessageListContext listContext;
  final MessageTileScope scope;
  final Message message;
  final bool isGrouped;
  final bool isJumpHighlighted;
  final bool canAddReactions;
  final double leadingGroupSpacing;
  final bool showUnreadOverlay;

  @override
  Widget build(BuildContext context) {
    final BuildContext listBuildContext = listContext.context;
    final WidgetRef ref = listContext.ref;
    final String? guildId = scope.guildId;
    final bool canDelete = canDeleteMessage(
      message: message,
      currentUserId: scope.currentUserId,
      isDmChannel: scope.isDmChannel,
      channelPermissionBits: scope.channelPermissionBits,
    );
    if (message.type == messageTypeThreadStarterMessage) {
      return _GroupSpacing(
        leadingGroupSpacing: leadingGroupSpacing,
        showUnreadOverlay: showUnreadOverlay,
        child: ThreadStarterMessage(
          key: ValueKey<String>(message.id),
          message: message,
          guildId: guildId,
        ),
      );
    }
    if (message.isSystemMessage) {
      final bool isMobile = isMobileLayout(context);
      final bool touchPrimary = isTouchPrimaryInput(ref);
      final bool useTouchMessageActions = isMobile || touchPrimary;
      final bool isPinSystemMessage =
          message.type == messageTypeChannelPinnedMessage;
      final bool isPollResult = message.type == messageTypePollResult;
      final bool isThreadCreated = message.type == messageTypeThreadCreated;
      final String? createdThreadId = isThreadCreated
          ? message.messageReference?.channelId
          : null;
      final Widget systemMessage = SystemMessage(
        key: ValueKey(message.id),
        message: message,
        guildId: guildId,
        onJumpToPinnedMessage: isPinSystemMessage || isPollResult
            ? () => unawaited(jumpToPinnedSystemMessage(ref, message: message))
            : createdThreadId != null && guildId != null
            ? () => _openCreatedThread(
                listBuildContext,
                ref,
                guildId: guildId,
                threadId: createdThreadId,
              )
            : null,
        onViewAllPins: isPinSystemMessage
            ? () => requestOpenChannelPins(ref)
            : isThreadCreated
            ? () => unawaited(
                showThreadBrowserForChannel(
                  listBuildContext,
                  ref,
                  message.channelId,
                ),
              )
            : null,
        onLongPress: useTouchMessageActions
            ? () => showSystemMessageActionsSheet(
                listBuildContext,
                ref,
                message: message,
                guildId: guildId,
                isDmChannel: scope.isDmChannel,
                canDelete: canDelete,
                canAddReactions: canAddReactions,
                canManageMessages: scope.canManageMessages,
                currentUserId: scope.currentUserId,
              )
            : null,
        canAddReactions: canAddReactions,
        onReaction: (String emoji, {String? emojiId, bool animated = false}) =>
            ref
                .read(chatViewModelProvider.notifier)
                .toggleReaction(
                  message.id,
                  emoji,
                  emojiId: emojiId,
                  animated: animated,
                ),
      );
      return _GroupSpacing(
        leadingGroupSpacing: leadingGroupSpacing,
        showUnreadOverlay: showUnreadOverlay,
        child: useTouchMessageActions
            ? systemMessage
            : SystemMessageDesktopFrame(
                message: message,
                guildId: guildId,
                currentUserId: scope.currentUserId,
                isDmChannel: scope.isDmChannel,
                canDelete: canDelete,
                canAddReactions: canAddReactions,
                canManageMessages: scope.canManageMessages,
                child: systemMessage,
              ),
      );
    }
    void confirmDelete() => unawaited(
      showDeleteMessageConfirmSheet(
        listBuildContext,
        ref,
        message: message,
        guildId: guildId,
      ),
    );
    return _GroupSpacing(
      leadingGroupSpacing: leadingGroupSpacing,
      showUnreadOverlay: showUnreadOverlay,
      child: MessageItem(
        key: ValueKey<String>(message.id),
        message: message,
        isGrouped: isGrouped,
        renderSettings: scope.renderSettings,
        isJumpHighlighted: isJumpHighlighted,
        currentUserId: scope.currentUserId,
        canDelete: canDelete,
        canAddReactions: canAddReactions,
        canPinMessage: scope.canPinMessage,
        canManageMessages: scope.canManageMessages,
        canSendMessages: scope.canSendMessages,
        isDmChannel: scope.isDmChannel,
        isSendDisabled: scope.isGuildSendDisabled,
        onReply: () =>
            ref.read(chatViewModelProvider.notifier).startReply(message),
        onForward: () => unawaited(
          showForwardMessageSheet(listBuildContext, message: message),
        ),
        onEdit: () =>
            ref.read(chatViewModelProvider.notifier).startEdit(message),
        onRemoveAllReactions: () => unawaited(
          showRemoveAllReactionsConfirmSheet(
            listBuildContext,
            ref,
            messageId: message.id,
          ),
        ),
        onDelete: confirmDelete,
        onDeleteSelect: (FluxerKeyModifiers modifiers) => modifiers.shift
            ? unawaited(
                ref
                    .read(chatViewModelProvider.notifier)
                    .deleteMessage(message.id),
              )
            : confirmDelete(),
        onRetry: () => ref
            .read(chatViewModelProvider.notifier)
            .retryMessageSend(message.id),
        onDeleteFailed: () => ref
            .read(chatViewModelProvider.notifier)
            .deleteFailedMessage(message.id),
        onDismissClientSystem: () => ref
            .read(chatViewModelProvider.notifier)
            .dismissClientSystemMessage(message.id),
        onMarkAsUnread: () => ref
            .read(chatViewModelProvider.notifier)
            .markMessageUnread(message.id),
        onReport: () => unawaited(
          openReportFlow(
            listBuildContext,
            iarContext: IarMessageContext(message: message, guildId: guildId),
          ),
        ),
        onDeleteAttachment: (Attachment attachment) => unawaited(
          showDeleteAttachmentConfirmSheet(
            listBuildContext,
            ref,
            messageId: message.id,
            attachment: attachment,
          ),
        ),
        onEditAttachmentAltText: (Attachment attachment) => unawaited(
          editMessageAttachmentAltText(
            listBuildContext,
            ref,
            messageId: message.id,
            attachment: attachment,
          ),
        ),
        onReaction: (String emoji, {String? emojiId, bool animated = false}) =>
            ref
                .read(chatViewModelProvider.notifier)
                .toggleReaction(
                  message.id,
                  emoji,
                  emojiId: emojiId,
                  animated: animated,
                ),
      ),
    );
  }
}

void _openCreatedThread(
  BuildContext context,
  WidgetRef ref, {
  required String guildId,
  required String threadId,
}) {
  if (FluxerKeyModifiers.current().controlOrMeta &&
      ShellTabStrip.showsTabs(context)) {
    openRouteInBackgroundTab(
      ref.container,
      RoutePaths.guildChannel(guildId, threadId),
    );
    return;
  }
  unawaited(
    openThreadById(
      context,
      ref,
      guildId: guildId,
      threadId: threadId,
      fromParent: true,
    ),
  );
}

class _GroupSpacing extends StatelessWidget {
  const _GroupSpacing({
    required this.leadingGroupSpacing,
    required this.showUnreadOverlay,
    required this.child,
  });

  final double leadingGroupSpacing;
  final bool showUnreadOverlay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UnreadSeparatorOverlay(
      show: showUnreadOverlay,
      lineCenter: leadingGroupSpacing / 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: leadingGroupSpacing),
          child,
        ],
      ),
    );
  }
}
