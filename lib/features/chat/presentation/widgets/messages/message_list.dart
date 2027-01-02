import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/accessibility/domain/message_group_spacing.dart';
import 'package:fluxer_app/features/accessibility/providers/effective_motion_preferences_provider.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/data/unread_summary.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_tile_scope.dart';
import 'package:fluxer_app/features/chat/domain/pagination_pump_policy.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/animated_image_playback_controller.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/channel_welcome_section.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_body.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_demand_source.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_overlay.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_skeleton.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_tile.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_unread_review.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/selection/message_list_selection_area.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/message_list_read_state_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/message_pagination_coordinator.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_spoiler_sync_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/spoiler_reveal_provider.dart';
import 'package:fluxer_app/features/chat/services/message_list/anchoring.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/services/message_list/unread_open.dart';
import 'package:fluxer_app/features/chat/utils/messages/action_permissions.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_welcome_section.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/personal_notes_welcome_section.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/moderation/providers/local_user_spam_override_provider.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_smooth_scrollbar.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/gestures/defer_horizontal_drag_while_coasting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

part 'message_list_settings_layer.dart';

const _kMessageListScrollCacheExtent = 1200.0;

const _kMessageListCompactScrollCacheExtent = 400.0;

// Riverpod does not export the concrete auto-dispose family type.
// ignore: specify_nonobvious_property_types
final _cachedUnreadCountProvider = StreamProvider.autoDispose
    .family<int, ({String channelId, String ackId})>((ref, key) {
      final db = ref.watch(fluxerDatabaseProvider);
      return db.messageDao.watchServerMessageCountAfter(
        key.channelId,
        key.ackId,
      );
    });

class MessageList extends ConsumerStatefulWidget {
  const MessageList({
    this.expectedChannelId,
    this.targetMessageId,
    this.visible = true,
    super.key,
  });

  final String? expectedChannelId;

  final String? targetMessageId;

  final bool visible;

  @override
  ConsumerState<MessageList> createState() => _MessageListState();
}

class _MessageListState extends ConsumerState<MessageList> {
  late final MessageListContext _ctx = MessageListContext(
    context: () => context,
    ref: () => ref,
    widget: () => widget,
    mounted: () => mounted,
    setState: setState,
  );

  @override
  void initState() {
    super.initState();
    _ctx.messageKeyboardNavigation = ref.read(
      messageKeyboardNavigationProvider,
    );
    _ctx.keyboard.focusNextMessage = () =>
        _ctx.keyboard.focusAdjacentMessage(previous: false);
    _ctx.keyboard.focusPreviousMessage = () =>
        _ctx.keyboard.focusAdjacentMessage(previous: true);
    _ctx.messageKeyboardNavigation.register(
      focusNext: _ctx.keyboard.focusNextMessage,
      focusPrevious: _ctx.keyboard.focusPreviousMessage,
    );
    _ctx.chatKeybindEffectsSubscription = listenChatKeybindEffects(
      ref,
      _ctx.keyboard.handleChatKeybindEffect,
      where: (ChatKeybindEffect effect) =>
          effect != ChatKeybindEffect.triggerUpload &&
          effect != ChatKeybindEffect.sendVoiceMessage,
    );
    _ctx.chatViewModel = ref.read(chatViewModelProvider.notifier);
    _ctx.readViewport = ref.read(chatReadViewportProvider.notifier);
    _ctx.viewportChannelId =
        widget.expectedChannelId ?? ref.read(chatViewModelProvider).channelId;
    _ctx.demandSource = MessageListDemandSource(
      port: ref.read(messagePaginationCoordinatorProvider),
    );
    _ctx.chatViewModel.registerScrollAnchorSource(
      channelId: _ctx.viewportChannelId,
      read: _ctx.scroll.captureScrollAnchor,
    );
    _ctx.scrollController.addListener(_ctx.scroll.onScroll);
    _ctx.scroll.setPendingScrollTarget(widget.targetMessageId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _ctx.readViewport.setViewportActive(
        channelId: _ctx.viewportChannelId,
        isActive: _ctx.viewportVisible ?? false,
      );
      _ctx.scroll.onScroll();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool? previousVisible = _ctx.viewportVisible;
    final bool nextVisible = _ctx.isViewportVisible();
    _ctx.viewportVisible = nextVisible;
    if (previousVisible != null && previousVisible != nextVisible) {
      _ctx.readViewport.setViewportActive(
        channelId: _ctx.viewportChannelId,
        isActive: nextVisible,
      );
      if (!nextVisible) {
        _ctx.chatViewModel.clearCurrentManualUnread();
      }
    }
  }

  @override
  void didUpdateWidget(MessageList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.targetMessageId != oldWidget.targetMessageId &&
        widget.targetMessageId != null) {
      _ctx.scroll.setPendingScrollTarget(widget.targetMessageId);
    }
    final String nextViewportChannelId =
        widget.expectedChannelId ?? ref.read(chatViewModelProvider).channelId;
    final bool previousVisible = _ctx.viewportVisible ?? false;
    final bool nextVisible = _ctx.isViewportVisible();
    _ctx.viewportVisible = nextVisible;
    if (nextViewportChannelId != _ctx.viewportChannelId) {
      final String previousViewportChannelId = _ctx.viewportChannelId;
      _ctx.viewportChannelId = nextViewportChannelId;
      _ctx.trim.cancelDetachedTrim();
      if (previousVisible) {
        _ctx.readViewport.setViewportActive(
          channelId: previousViewportChannelId,
          isActive: false,
        );
      }
      if (nextVisible) {
        _ctx.readViewport.setViewportActive(
          channelId: _ctx.viewportChannelId,
          isActive: true,
        );
      }
    } else if (nextVisible != previousVisible) {
      _ctx.readViewport.setViewportActive(
        channelId: _ctx.viewportChannelId,
        isActive: nextVisible,
      );
      if (!nextVisible) {
        _ctx.chatViewModel.clearCurrentManualUnread();
      }
    }
  }

  @override
  void dispose() {
    _ctx.chatViewModel.unregisterScrollAnchorSource(
      _ctx.scroll.captureScrollAnchor,
    );
    _ctx.chatKeybindEffectsSubscription?.close();
    _ctx.messageKeyboardNavigation.unregister(
      focusNext: _ctx.keyboard.focusNextMessage,
      focusPrevious: _ctx.keyboard.focusPreviousMessage,
    );
    _ctx.trim.detachedTrimTimer?.cancel();
    _ctx.motion.rowResizeClearTimer?.cancel();
    _ctx.pendingScrollTargetTimer?.cancel();
    _ctx.pendingScrollTargetTimer = null;
    _ctx.readViewport.setViewportActive(
      channelId: _ctx.viewportChannelId,
      isActive: false,
    );
    _ctx.chatViewModel.setUserScrollActive(
      channelId: _ctx.viewportChannelId,
      active: false,
    );
    _ctx.leaveChannelReadSession();
    _ctx.scrollController
      ..removeListener(_ctx.scroll.onScroll)
      ..dispose();
    _ctx.deferHorizontalWhileCoasting.dispose();
    _ctx.openPad.dispose();
    _ctx.pendingOlderReveal.dispose();
    _ctx.animatedImagePlaybackController.dispose();
    _ctx.pinnedTailGlueScheduled = false;
    _ctx.pinnedTailGlueIgnorePin = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _ctx.refreshLiveTailFollowAnimated(context);
    final bool screenReaderActive = ref.watch(screenReaderActiveProvider);
    ref
      ..listen<List<Message>>(
        chatViewModelProvider.select((ChatViewState s) => s.messages),
        (List<Message>? previous, List<Message> next) {
          final MessagesOrigin? origin = ref
              .read(chatViewModelProvider)
              .writeOriginFor(previous: previous, next: next);
          _ctx.motion.armSuppressPinnedTailReconcile(origin);
          if (_ctx.scroll.advancesNewestRow(previous, next)) {
            _ctx.scroll.suspendTailEdgeHoldForFrame();
          }
          _ctx.scroll.announceOlderMessagesLoaded(previous, next);
          if (previous != null) {
            final bool motionStateChanged = _ctx.motion
                .applyMessageMotionTransitions(
                  previous: previous,
                  next: next,
                  origin: origin,
                );
            if (motionStateChanged && mounted) {
              setState(() {});
            }
          }
          if (next.isEmpty || next.last.id != _ctx.tailGlueRowId) {
            _ctx.tailGlueRowId = null;
          }
          if (origin == MessagesOrigin.windowSwap) {
            _ctx.uiEpoch++;
            _ctx.anchoring.exposeOlderRowsNow();
          }
          if (origin == MessagesOrigin.olderPage) {
            _ctx.anchoring.beginOlderReveal(previous);
          }
          if (origin == MessagesOrigin.olderPage ||
              origin == MessagesOrigin.newerPage) {
            final PaginationEdge installedEdge =
                origin == MessagesOrigin.olderPage
                ? PaginationEdge.older
                : PaginationEdge.newer;
            final int installEpoch = _ctx.uiEpoch;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _ctx.anchoring.runIfSameEpoch(installEpoch, () {
                _ctx.scroll.publishDemandGeometry();
                _ctx.demandSource.forceGeometryRevision(installedEdge);
              });
            });
          }
          final ChatViewState postWrite = ref.read(chatViewModelProvider);
          if (postWrite.hasMoreNewerMessages) {
            _ctx.pin.onDetached();
          }
          if (origin == MessagesOrigin.windowSwap &&
              !postWrite.hasMoreNewerMessages &&
              (_ctx.landAtLatestTailPending ||
                  _ctx.scroll.shouldRelandLiveTail(next))) {
            final bool animate = _ctx.landAtLatestTailPending;
            _ctx.landAtLatestTailPending = false;
            _ctx.scroll.landAtLatestTail(next, animate: animate);
            return;
          }
          if (_ctx.anchorResolved) {
            _ctx.scroll.repairDeletedAnchor(next);
          }
          if (origin == MessagesOrigin.ownSend) {
            _ctx.pin.onOwnSend();
            _ctx.followDisarmed = false;
          }
          if (_ctx.pin.pinned &&
              (origin == MessagesOrigin.liveCreate ||
                  origin == MessagesOrigin.ownSend ||
                  origin == MessagesOrigin.realtimeEvent)) {
            _ctx.scroll.scheduleLiveTailFollow();
          } else if (_ctx.pin.pinned &&
              (origin == MessagesOrigin.localMutation ||
                  origin == MessagesOrigin.realtimeEvent) &&
              _ctx.scroll.tailAppendedMessageIds(previous, next).isEmpty &&
              previous != null &&
              next.length >= previous.length &&
              _ctx.scroll.isNearLiveTail()) {
            _ctx.scroll.schedulePinnedTailGlue();
          }
        },
      )
      ..listen<int>(
        chatViewModelProvider.select(
          (ChatViewState state) => state.scrollToBottomSignal,
        ),
        (int? previous, int next) {
          if (next != previous) {
            _ctx.scroll.onScrollToBottom();
          }
        },
      )
      ..listen<Set<String>>(blockedUserIdsProvider, (
        Set<String>? previous,
        Set<String> next,
      ) {
        if (previous != null && !setEquals(previous, next)) {
          _ctx.trim.holdReadingRowAcrossRegroup();
        }
      })
      ..listen<(String, int)?>(
        chatViewModelProvider.select(
          (ChatViewState s) => s.scrollToMessageSignal,
        ),
        ((String, int)? previous, (String, int)? next) {
          if (next != null && next != previous) {
            _ctx.scroll.onScrollToMessage(next.$1);
          }
        },
      );

    final String? currentUserId = ref.watch(currentUserIdProvider);
    final List<Message> messages = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.messages),
    );
    final String channelId = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.channelId),
    );
    final String? expectedChannelId = widget.expectedChannelId;
    final String spoilerChannelId = expectedChannelId ?? channelId;
    if (spoilerChannelId.isNotEmpty) {
      ref.watch(channelSpoilerSyncProvider(spoilerChannelId));
    }
    if (expectedChannelId != null &&
        chatWindowMismatchesChannel(
          expectedChannelId: expectedChannelId,
          channelId: channelId,
          messages: messages,
        )) {
      return MessageListMismatchPlaceholder(channelId: expectedChannelId);
    }
    final String? stickyUnreadId = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState s) => s.stickyUnreadMessageId,
      ),
    );
    final String? pendingAutoAckId = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState s) => s.pendingAutoAckMessageId,
      ),
    );
    final String? highlightedMessageId = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.highlightedMessageId),
    );
    final String? replyingToMessageId = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.replyingTo?.id),
    );
    final String? revealedCollapsedGroupKey = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState s) => s.revealedCollapsedGroupKey,
      ),
    );
    final Set<String> blockedUserIds = ref.watch(blockedUserIdsProvider);
    _ctx.hideBlockedMessages = ref.watch(
      interfaceExtrasPreferencesProvider.select(
        (InterfaceExtrasState state) =>
            state[InterfaceExtraFlag.hideBlockedMessages],
      ),
    );
    ref.watch(localUserSpamOverrideProvider.select((state) => state.version));
    final bool hasMoreNewerMessages = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.hasMoreNewerMessages),
    );
    final bool isLoading = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.isLoading),
    );
    final bool isSyncingMessages = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.isSyncingMessages),
    );
    final bool messageLoadFailed = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.messageLoadFailed),
    );
    final bool isLoadingMore = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.isLoadingMore),
    );
    final bool isLoadingNewer = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.isLoadingNewer),
    );
    final bool hasMoreMessages = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.hasMoreMessages),
    );
    _ctx.scroll.resetOpenModeIfReloading(
      channelId: channelId,
      isLoading: isLoading,
      hasMessages: messages.isNotEmpty,
    );
    _ctx.scrollCache.scheduleScrollCacheExpansion(messages.length);
    final bool isDmChannel =
        channelId.isNotEmpty &&
        ref.watch(
          dmViewModelProvider.select(
            (DmViewState dmState) =>
                findDmById(dmState.conversations, channelId) != null,
          ),
        );
    final bool isPersonalNotesChannel =
        isPersonalNotesChannelRoute(
          channelId: channelId,
          currentUserId: currentUserId,
        ) ||
        ref.watch(
          dmViewModelProvider.select((DmViewState dmState) {
            final dm = findDmById(dmState.conversations, channelId);
            return dm?.isPersonalNotes ?? false;
          }),
        );
    final DmConversation? groupDmConversation = ref.watch(
      dmViewModelProvider.select((DmViewState dmState) {
        final DmConversation? dm = findDmById(dmState.conversations, channelId);
        return dm != null && dm.isGroup ? dm : null;
      }),
    );
    final channelRow = isDmChannel || channelId.isEmpty
        ? null
        : resolveGuildChannel(ref, channelId);
    final int? channelPermissionBits = channelId.isEmpty
        ? null
        : ref.watch(
            channelPermissionCacheProvider(watchAccountUserId(ref)).select(
              (ChannelPermissionCaches caches) => caches.effective[channelId],
            ),
          );
    final AsyncValue<MessageListUnreadAckFields> readStateAsync =
        channelId.isEmpty
        ? const AsyncValue<MessageListUnreadAckFields>.data((
            manual: false,
            lastMessageId: null,
            mentionCount: 0,
          ))
        : ref.watch(messageListEffectiveReadStateProvider(channelId));
    final MessageListUnreadAckFields readState =
        readStateAsync.asData?.value ??
        (manual: false, lastMessageId: null, mentionCount: 0);
    final bool autoAckImminent =
        channelId.isNotEmpty &&
        !hasMoreNewerMessages &&
        !readState.manual &&
        ref.watch(
          chatReadViewportProvider.select(
            (ChatReadViewportState viewport) =>
                viewport.channelId == channelId &&
                viewport.nearLoadedTail &&
                viewport.canAutoAck,
          ),
        );
    final String? effectiveAckId = readState.manual
        ? readState.lastMessageId
        : compareSnowflakeIds(pendingAutoAckId, readState.lastMessageId) > 0
        ? pendingAutoAckId
        : readState.lastMessageId;
    final int cachedUnreadCount =
        hasMoreNewerMessages &&
            effectiveAckId != null &&
            effectiveAckId.isNotEmpty
        ? ref
                  .watch(
                    _cachedUnreadCountProvider((
                      channelId: channelId,
                      ackId: effectiveAckId,
                    )),
                  )
                  .asData
                  ?.value ??
              0
        : 0;
    final ChatUnreadSummary unreadSummary = _ctx.streams.unreadSummaryFor(
      messages: messages,
      ackLastMessageId: effectiveAckId,
      mentionCount: readState.mentionCount,
      channelLastMessageId: _ctx.streams.channelLastMessageIdFor(channelId),
      hasMoreNewerMessages: hasMoreNewerMessages,
      hasMoreOlderMessages: hasMoreMessages,
      cachedUnreadCount: cachedUnreadCount,
      currentUserId: currentUserId,
    );
    final String? oldestUnreadId = unreadSummary.oldestUnreadMessageId;
    final String? visualUnreadId = resolveVisualUnreadId(
      stickyUnreadId: stickyUnreadId,
      oldestUnreadId: oldestUnreadId,
    );
    final List<Message> displayMessages = _ctx.motion
        .messagesIncludingCollapsing(messages);
    final ({List<ChannelStreamItem> items, ChannelStreamIndex index}) built =
        _ctx.streams.channelStreamFor(
          messages: displayMessages,
          oldestUnreadMessageId: visualUnreadId,
        );
    final List<ChannelStreamItem> channelStream = built.items;
    final ChannelStreamIndex streamIndex = built.index;
    final String? revealBoundaryId = _ctx.olderRevealBoundaryId;
    if (revealBoundaryId != null) {
      _ctx.olderRevealBoundaryId = null;
      final int? before = _ctx.builtStreamIndex.itemOfMessage(revealBoundaryId);
      final int? after = streamIndex.itemOfMessage(revealBoundaryId);
      final int addedItems = before == null || after == null
          ? 0
          : after - before;
      if (addedItems > kOlderRevealRowsPerFrame && !screenReaderActive) {
        _ctx.pendingOlderReveal.update(addedItems, notify: false);
        _ctx.anchoring.scheduleOlderReveal();
      }
    }
    _ctx.builtStreamIndex = streamIndex;
    final bool hasJumpTarget =
        widget.targetMessageId != null || _ctx.pendingScrollTarget != null;
    if (!_ctx.anchorResolved && (!isLoading || messages.isNotEmpty)) {
      if (hasJumpTarget && messages.isEmpty) {
      } else if (readStateAsync.hasValue ||
          readStateAsync.hasError ||
          (hasJumpTarget && messages.isNotEmpty)) {
        final String? unreadAnchorId = hasJumpTarget ? null : visualUnreadId;
        final bool canAnchorUnread =
            unreadAnchorId != null &&
            streamIndex.itemOfMessage(unreadAnchorId) != null;
        final String? jumpRequestId =
            _ctx.pendingScrollTarget ?? widget.targetMessageId;
        final String? jumpAnchorId =
            jumpRequestId != null &&
                jumpTargetWindowSettled(
                  jumpTargetId: jumpRequestId,
                  messageIds: messages.map((Message m) => m.id),
                  hasMoreOlder: hasMoreMessages,
                  hasMoreNewer: hasMoreNewerMessages,
                )
            ? resolveJumpScrollTargetId(
                jumpTargetId: jumpRequestId,
                messageIds: messages.map((Message m) => m.id),
              )
            : null;
        final ChannelScrollAnchor? restoredAnchor = _ctx.chatViewModel
            .takeRestoredScrollAnchor(channelId);
        _ctx.anchorResolved = true;
        _ctx.anchorEpoch++;
        _ctx.anchoring.noteScrollableRemounted();
        _ctx.pin.pinned = false;
        _ctx.anchoring.exposeOlderRowsNow();
        _ctx.followDisarmed = false;
        if (canAnchorUnread) {
          _ctx.unreadOpen.unreadOpenLayout = true;
          _ctx.unreadOpen.unreadOpenSettling = true;
          _ctx.unreadOpen.unreadOpenSettlePasses = 0;
          _ctx.anchoring.setUnreadLeadingPad(0);
          _ctx.anchorId = unreadAnchorId;
          _ctx.anchorFraction = kUnreadOpenAnchor;
          _ctx.anchorEdge = MessageListAnchorEdge.before;
          _ctx.unreadOpen.scheduleUnreadOpenLayoutPass();
        } else if (jumpAnchorId != null) {
          _ctx.anchorId = jumpAnchorId;
          _ctx.anchorFraction = kUnreadOpenAnchor;
          _ctx.anchorEdge = MessageListAnchorEdge.before;
          _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
          _ctx.scroll.scheduleJumpHighlightConfirm(jumpRequestId!);
        } else if (restoredAnchor != null &&
            streamIndex.itemOfMessage(restoredAnchor.messageId) != null) {
          _ctx.anchorId = restoredAnchor.messageId;
          _ctx.anchorFraction = restoredAnchor.fraction;
          _ctx.anchorEdge = MessageListAnchorEdge.before;
          _ctx.scrollController.armedInitialOffset = restoredAnchor.offset;
          _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
        } else {
          _ctx.anchorId = messages.isEmpty ? null : messages.last.id;
          _ctx.anchorFraction = 1;
          _ctx.anchorEdge = MessageListAnchorEdge.after;
          if (!hasMoreNewerMessages) {
            _ctx.pin.onJumpToPresentLanded();
            _ctx.scrollController.armedInitialOffset =
                _ctx.scroll.statusOverlayInset;
          }
        }
        _ctx.scrollCache.expandScrollCacheAfterFrame();
        _ctx.scroll.scheduleBottomViewportSync();
      }
    }
    if (!isLoading && _ctx.messagesWereLoading && _ctx.anchorResolved) {
      _ctx.scroll.scheduleBottomViewportSync();
    }
    _ctx.messagesWereLoading = isLoading;
    if (_ctx.anchorResolved) {
      final int scheduledEpoch = _ctx.uiEpoch;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _ctx.uiEpoch == scheduledEpoch) {
          _ctx.scroll.publishDemandGeometry();
          if (messages.isEmpty) {
            _ctx.scroll.syncReadViewport();
          }
        }
      });
    }
    MediaQuery.sizeOf(context);
    final int unreadCount = unreadSummary.displayUnreadCount;
    final DateTime? unreadSince =
        _ctx.messageTimestamp(messages, visualUnreadId) ??
        (effectiveAckId == null
            ? null
            : dateTimeFromUserSnowflakeOrNull(effectiveAckId));
    final int chatFontSize = ref.watch(
      themePreferenceProvider.select(
        (ThemePreferenceState s) => s.chatFontSize,
      ),
    );

    if (messages.isEmpty) {
      _ctx.tileCache.clear();
      _ctx.tileCacheRetainedFor = null;
    }

    if (!isLoading && _ctx.anchorResolved && _ctx.pendingScrollTarget != null) {
      final String target = _ctx.pendingScrollTarget!;
      final int windowEpoch = ref.read(chatViewModelProvider).windowEpoch;
      final bool windowUpdatedSincePark =
          _ctx.pendingScrollTargetWindowEpoch != null &&
          windowEpoch != _ctx.pendingScrollTargetWindowEpoch;
      final bool targetLoaded = messages.any(
        (Message message) => message.id == target,
      );
      final String? scrollId = targetLoaded
          ? target
          : windowUpdatedSincePark
          ? resolveJumpScrollTargetId(
              jumpTargetId: target,
              messageIds: messages.map((Message m) => m.id),
            )
          : null;
      if (scrollId != null) {
        _ctx.scroll.clearPendingScrollTarget();
        talker.debug(
          '[MessageList] consume pending target $target'
          '${scrollId == target ? '' : ' via neighbour $scrollId'}',
        );
        _ctx.pin.pinned = false;
        _ctx.unreadOpen.unreadOpenLayout = false;
        _ctx.anchoring.setUnreadLeadingPad(0);
        _ctx.anchorId = scrollId;
        _ctx.anchorFraction = kUnreadOpenAnchor;
        _ctx.anchorEdge = MessageListAnchorEdge.before;
        _ctx.anchorEpoch++;
        _ctx.anchoring.noteScrollableRemounted();
        _ctx.uiEpoch++;
        _ctx.anchoring.exposeOlderRowsNow();
        _ctx.demandSource.resetApproachVelocity();
        _ctx.anchoring.scheduleAnchorCenterCorrection(scrollId);
        _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
        _ctx.scroll.scheduleJumpHighlightConfirm(target);
      } else if (messageLoadFailed) {
        talker.debug(
          '[MessageList] pending target $target dropped: load failed',
        );
        _ctx.scroll.clearPendingScrollTarget();
      } else if (windowUpdatedSincePark && messages.isNotEmpty) {
        talker.debug(
          '[MessageList] pending target $target not in ${messages.length} '
          'messages',
        );
      }
    }

    final bool showChannelWelcome = shouldShowChannelWelcome(
      hasMoreOlderMessages: hasMoreMessages,
      messageLoadFailed: messageLoadFailed,
    );
    final Widget? startOfChannelHeader = showChannelWelcome
        ? switch ((channelRow, groupDmConversation)) {
            (final channel?, null) => ChannelWelcomeSection(
              key: const ValueKey<String>('channel-welcome-section'),
              channel: channel,
            ),
            (null, final dm?) => GroupDmWelcomeSection(
              key: const ValueKey<String>('group-dm-welcome-section'),
              dm: dm,
            ),
            _ => null,
          }
        : null;

    return _MessageListSettingsLayer(
      channelId: channelId,
      isDmChannel: isDmChannel,
      channelPermissionBits: channelPermissionBits,
      builder:
          (
            BuildContext context,
            MessageRenderSettings messageRenderSettings,
            String? guildId, {
            required bool isGuildSendDisabled,
            required ({
              bool canSendMessages,
              bool canAddReactions,
              bool canPinMessage,
              bool canManageMessages,
            })
            channelActions,
          }) {
            final bool unreadOpenSettling =
                _ctx.unreadOpen.unreadOpenSettling &&
                _ctx.unreadOpen.unreadOpenLayout;
            final MessageTileScope tileScope = MessageTileScope(
              highlightedMessageId: highlightedMessageId,
              replyingToMessageId: replyingToMessageId,
              currentUserId: currentUserId,
              isDmChannel: isDmChannel,
              guildId: guildId,
              channelPermissionBits: channelPermissionBits,
              canSendMessages: channelActions.canSendMessages,
              canAddReactions: channelActions.canAddReactions,
              canPinMessage: channelActions.canPinMessage,
              canManageMessages: channelActions.canManageMessages,
              renderSettings: messageRenderSettings,
              blockedUserIds: blockedUserIds,
              revealedCollapsedGroupKey: revealedCollapsedGroupKey,
              isGuildSendDisabled: isGuildSendDisabled,
            );
            final Widget body;
            if (messages.isEmpty &&
                !messageLoadFailed &&
                (isLoading || (!_ctx.anchorResolved && hasJumpTarget))) {
              body = MessageListSkeleton(channelId: channelId);
            } else if (!_ctx.anchorResolved && messages.isNotEmpty) {
              body = MessageListSkeleton(channelId: channelId);
            } else if (messageLoadFailed && messages.isEmpty) {
              final FluxerLocalizations l10n = FluxerLocalizations.of(context);
              body = Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      PhosphorIcon(
                        PhosphorIconsFill.warningCircle,
                        size: 48,
                        color: context.colors.textPrimaryMuted,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.chatMessagesLoadError,
                        style: context.textStyles.bodySmall.copyWith(
                          color: context.colors.textPrimaryMuted,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      FluxerButton.primary(
                        label: l10n.retry,
                        onPressed: () => unawaited(
                          ref
                              .read(chatViewModelProvider.notifier)
                              .retryLoadMessages(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else if (messages.isEmpty) {
              if (isPersonalNotesChannel) {
                body = const PersonalNotesWelcomeSection();
              } else if (groupDmConversation != null) {
                body = Align(
                  alignment: Alignment.bottomCenter,
                  child: GroupDmWelcomeSection(dm: groupDmConversation),
                );
              } else if (channelRow != null) {
                body = Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: ChannelWelcomeSection(channel: channelRow),
                );
              } else {
                final FluxerLocalizations l10n = FluxerLocalizations.of(
                  context,
                );
                body = Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PhosphorIcon(
                        PhosphorIconsFill.chatCircleDots,
                        size: 48,
                        color: context.colors.textPrimaryMuted,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.dmEmptyStateTitle,
                        style: context.textStyles.bodyMedium.copyWith(
                          color: context.colors.textPrimaryMuted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.dmEmptyStateBody,
                        style: context.textStyles.bodySmall.copyWith(
                          color: context.colors.textTertiaryMuted,
                        ),
                      ),
                    ],
                  ),
                );
              }
            } else {
              if (!identical(_ctx.tileCacheRetainedFor, channelStream)) {
                _ctx.tileCacheRetainedFor = channelStream;
                _ctx.tileCache.retainKeys(<String>{
                  ...messages.map((Message m) => m.id),
                  ...channelStream
                      .where(
                        (ChannelStreamItem item) => item.type.isCollapsedGroup,
                      )
                      .map(
                        (ChannelStreamItem item) => 'group-${item.groupKey}',
                      ),
                });
              }
              _ctx.anchoring.refreshFillers(
                channelId: channelId,
                compact: messageRenderSettings.messageDisplayCompact,
                groupSpacing: messageRenderSettings.messageGroupSpacing,
                fontSize: chatFontSize.toDouble(),
              );
              final MessageListEdgeFiller? leadingFiller = hasMoreMessages
                  ? _ctx.leadingFiller
                  : null;
              final MessageListEdgeFiller? trailingFiller = hasMoreNewerMessages
                  ? _ctx.trailingFiller
                  : null;
              _ctx.leadingFillerExtent = leadingFiller?.specs.totalHeight ?? 0;
              _ctx.trailingFillerExtent =
                  trailingFiller?.specs.totalHeight ?? 0;
              final Widget list = MessageListSelectionArea(
                enabled: usesDesktopPointerUi(context),
                child: AnimatedImagePlaybackScope(
                  controller: _ctx.animatedImagePlaybackController,
                  child: ListenableBuilder(
                    listenable: _ctx.deferHorizontalWhileCoasting,
                    builder: (BuildContext context, Widget? child) {
                      return DeferHorizontalDragWhileCoasting(
                        defer: _ctx.deferHorizontalWhileCoasting.value,
                        child: child!,
                      );
                    },
                    child: _ctx.builtViewport = MessageListViewport(
                      anchorEpoch: _ctx.anchorEpoch,
                      withheldLeading: _ctx.pendingOlderReveal,
                      stream: channelStream,
                      anchorId: _ctx.anchorId,
                      anchorFraction: _ctx.anchorFraction,
                      anchorEdge: _ctx.anchorEdge,
                      controller: _ctx.scrollController,
                      leadingFiller: leadingFiller,
                      trailingFiller: trailingFiller,
                      centerKey: _ctx.unreadCenterKey,
                      itemBuilder: (BuildContext context, int dataIndex) =>
                          MessageListTile(
                            listContext: _ctx,
                            stream: channelStream,
                            dataIndex: dataIndex,
                            scope: tileScope,
                          ),
                      childIndexForKey:
                          (
                            Key key,
                            int startInclusive,
                            int endExclusive, {
                            required bool reverse,
                          }) => _ctx.streams.centerChildIndexForStream(
                            key,
                            channelStream,
                            streamIndex,
                            startInclusive,
                            endExclusive,
                            reverse: reverse,
                          ),
                      scrollCacheExtentPixels:
                          _ctx.scrollCache.useCompactScrollCache &&
                              !screenReaderActive
                          ? _kMessageListCompactScrollCacheExtent
                          : _kMessageListScrollCacheExtent,
                      onScrollNotification: _ctx.scroll.onScrollNotification,
                      onScrollMetricsNotification:
                          _ctx.scroll.onScrollMetricsNotification,
                      isLoadingMore: isLoadingMore,
                      isLoadingNewer: isLoadingNewer,
                      onPointerDown: _ctx.scroll.onViewportPointerDown,
                      onPointerUp: _ctx.scroll.onViewportPointerUp,
                      trailingInset: _ctx.scroll.statusOverlayInset,
                      liveLeadingPad: _ctx.unreadOpen.unreadOpenLayout
                          ? _ctx.openPad
                          : null,
                      startOfChannelHeader: startOfChannelHeader,
                    ),
                  ),
                ),
              );
              body = Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Opacity(opacity: unreadOpenSettling ? 0 : 1, child: list),
                  if (unreadOpenSettling)
                    MessageListSkeleton(channelId: channelId),
                ],
              );
            }

            final double scaleRatio = chatFontSize / 16.0;
            final bool showUnreadBar =
                !isLoading &&
                messages.isNotEmpty &&
                unreadCount > 0 &&
                !unreadOpenSettling &&
                !autoAckImminent;
            final bool showLoadErrorBar =
                messageLoadFailed && messages.isNotEmpty;
            final bool loadErrorRetryInFlight =
                isLoadingMore || isLoadingNewer || isSyncingMessages;
            return MessageMarkdownSettingsScope(
              settings: messageRenderSettings.markdown,
              child: MessageListOverlay(
                body: FluxerSmoothScrollbar(
                  controller: _ctx.scrollController,
                  scrollPosition: _ctx.scrollController.listPosition,
                  pinTrailingEdge: _ctx.scroll.holdsLiveTailEdge(),
                  bottomInset: _ctx.scroll.statusOverlayInset,
                  child: MessageListBody(child: body),
                ),
                showUnreadBar: showUnreadBar,
                unreadCount: unreadCount,
                isEstimated: unreadSummary.isEstimated,
                unreadSince: unreadSince,
                onJumpToUnread: _ctx.scroll.onUnreadBarJump,
                onMarkRead: _ctx.scroll.onUnreadBarMarkRead,
                showLoadErrorBar: showLoadErrorBar,
                loadErrorRetryInFlight: loadErrorRetryInFlight,
                onRetryLoadMessages: () => unawaited(
                  ref
                      .read(chatViewModelProvider.notifier)
                      .retryFailedMessages(),
                ),
                scaleRatio: scaleRatio,
              ),
            );
          },
    );
  }
}
