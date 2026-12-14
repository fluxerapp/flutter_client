import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart' show SchedulerBinding, SchedulerPhase;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_window.dart';
import 'package:fluxer_app/features/chat/domain/pagination_pump_policy.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_pin.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_scroll_metrics.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_scroll_position.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_unread_review.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/message_pagination_coordinator.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/features/chat/services/message_list/unread_open.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:visibility_detector/visibility_detector.dart';

class MessageListScrollDriver {
  MessageListScrollDriver(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  void onScroll() {
    _syncCoastingDefer();
    if (!_ctx.anchorResolved) {
      return;
    }
    if (_ctx.scrollController.hasClients) {
      _ctx.lastViewportDimension ??=
          _ctx.scrollController.listPosition!.viewportDimension;
    }
    if (_tailFollowOwnsScroll()) {
      return;
    }
    publishDemandGeometry();
    _signalFillerEntry();
    syncReadViewport();
  }

  bool _tailFollowOwnsScroll() {
    final ScrollPosition? position = _ctx.scrollController.listPosition;
    return position is MessageListScrollPosition && position.isFollowingTail;
  }

  List<String> tailAppendedMessageIds(
    List<Message>? previous,
    List<Message> next,
  ) {
    if (previous == null || next.isEmpty || next.length <= previous.length) {
      return const <String>[];
    }
    for (int index = 0; index < previous.length; index++) {
      if (previous[index].id != next[index].id) {
        return const <String>[];
      }
    }
    return next
        .sublist(previous.length)
        .map((Message message) => message.id)
        .toList();
  }

  bool _shouldFollowPinnedTailAppend(List<Message> messages, String newestId) {
    final String? anchor = _ctx.anchorId;
    if (!_ctx.anchorResolved ||
        !_parkedAtLiveTail ||
        anchor == null ||
        anchor == newestId) {
      return false;
    }
    final int anchorIndex = messages.indexWhere(
      (Message message) => message.id == anchor,
    );
    return anchorIndex >= 0 && anchorIndex + 1 == messages.length - 1;
  }

  void scheduleLiveTailFollow() {
    _ctx.refreshLiveTailFollowAnimated(context);
    final List<Message> messages = ref.read(chatViewModelProvider).messages;
    if (messages.isNotEmpty) {
      _ctx.tailGlueRowId = messages.last.id;
    }
    schedulePinnedTailGlue();
  }

  void setDeferHorizontalWhileCoasting(bool value) {
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      _ctx.deferHorizontalWhileCoastingAfterFrame = null;
      if (_ctx.deferHorizontalWhileCoasting.value != value) {
        _ctx.deferHorizontalWhileCoasting.value = value;
      }
      return;
    }
    final bool schedule = _ctx.deferHorizontalWhileCoastingAfterFrame == null;
    _ctx.deferHorizontalWhileCoastingAfterFrame = value;
    if (!schedule) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bool? pending = _ctx.deferHorizontalWhileCoastingAfterFrame;
      _ctx.deferHorizontalWhileCoastingAfterFrame = null;
      if (!mounted || pending == null) {
        return;
      }
      if (_ctx.deferHorizontalWhileCoasting.value != pending) {
        _ctx.deferHorizontalWhileCoasting.value = pending;
      }
    });
  }

  void _syncCoastingDefer() {
    if (!_ctx.scrollController.hasClients) {
      return;
    }
    if (_ctx.scrollController.listPosition!.isScrollingNotifier.value) {
      setDeferHorizontalWhileCoasting(true);
    }
  }

  bool get isUserDrivenScroll =>
      _ctx.userDragActive ||
      (_ctx.scrollController.hasClients &&
          _ctx.scrollController.listPosition!.userScrollDirection !=
              ScrollDirection.idle);

  void publishDemandGeometry() {
    if (!_ctx.anchorResolved || !_ctx.scrollController.hasClients) {
      return;
    }
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    final ChatViewState state = ref.read(chatViewModelProvider);
    _ctx.demandSource.updateGeometry(
      distanceToOlderEdge: _centerLeadingDistance(position),
      distanceToNewerEdge: _centerTrailingDistance(position),
      viewportHeight: position.viewportDimension,
      hasMoreOlder: state.hasMoreMessages,
      olderInstallPending: _ctx.pendingOlderReveal.value > 0,
      hasMoreNewer: state.hasMoreNewerMessages,
      context: ContextToken(
        channelId: state.channelId,
        windowEpoch: state.windowEpoch,
      ),
    );
  }

  double _centerLeadingDistance(ScrollPosition position) =>
      position.pixels - position.minScrollExtent - _ctx.leadingFillerExtent;

  double get statusOverlayInset => isMobileLayout(context)
      ? _kMessageListStatusOverlayInsetMobile
      : _kMessageListStatusOverlayInsetWide;

  double _centerTrailingDistance(ScrollPosition position) =>
      _rawTrailingDistance(position).clamp(0, double.infinity);

  double _rawTrailingDistance(ScrollPosition position) =>
      _rawTrailingDistanceAt(
        maxScrollExtent: position.maxScrollExtent,
        pixels: position.pixels,
      );

  double _rawTrailingDistanceAt({
    required double maxScrollExtent,
    required double pixels,
  }) =>
      maxScrollExtent - pixels - statusOverlayInset - _ctx.trailingFillerExtent;

  double _loadedTailExtent(ScrollPosition position) =>
      position.maxScrollExtent - _ctx.trailingFillerExtent;

  double _distanceFromLoadedTail(ScrollPosition position) =>
      (_loadedTailExtent(position) - position.pixels).clamp(0, double.infinity);

  void _reconcileScrollPastLoadedTail() {
    if (!mounted || !_ctx.anchorResolved || !_ctx.scrollController.hasClients) {
      return;
    }
    if (_isJumpOwningViewport() || isUserDrivenScroll) {
      return;
    }
    if (ref.read(chatViewModelProvider).hasMoreNewerMessages) {
      return;
    }
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    final double tail = _loadedTailExtent(position);
    if (position.pixels <= tail + kMessageListMetricsEpsilon) {
      return;
    }
    _ctx.anchoring.traceScrollWrite('past loaded tail', to: tail);
    position.jumpTo(tail);
    publishDemandGeometry();
  }

  void _reconcilePinnedLiveTailScroll() {
    if (!mounted || !_ctx.anchorResolved || !_ctx.scrollController.hasClients) {
      return;
    }
    _ctx.refreshLiveTailFollowAnimated(context);
    if (_ctx.followDisarmed ||
        isUserDrivenScroll ||
        !_parkedAtLiveTail ||
        _isJumpOwningViewport()) {
      return;
    }
    if (ref.read(chatViewModelProvider).hasMoreNewerMessages) {
      return;
    }
    if (!_ctx.pin.pinned && !_tailFollowOwnsScroll()) {
      return;
    }
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    final double tail = _loadedTailExtent(position);
    if (position.pixels > tail + kMessageListMetricsEpsilon) {
      if (_ctx.liveTailFollowAnimated &&
          _tailFollowOwnsScroll() &&
          position is MessageListScrollPosition) {
        position.followTailTo(
          tail,
          resolveTarget: () => _loadedTailExtent(position),
        );
        return;
      }
      _ctx.anchoring.traceScrollWrite('pinned reconcile above tail', to: tail);
      position.jumpTo(tail);
      return;
    }
    if (position.pixels >= tail - kMessageListMetricsEpsilon) {
      return;
    }
    if (_ctx.liveTailFollowAnimated &&
        _tailFollowOwnsScroll() &&
        position is MessageListScrollPosition) {
      position.followTailTo(
        tail,
        resolveTarget: () => _loadedTailExtent(position),
      );
      return;
    }
    _ctx.anchoring.traceScrollWrite('pinned reconcile below tail', to: tail);
    position.jumpTo(tail);
  }

  void _signalFillerEntry() {
    if (!isUserDrivenScroll || !_ctx.scrollController.hasClients) {
      return;
    }
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    if (_ctx.leadingFillerExtent > 0 && _centerLeadingDistance(position) < 0) {
      _ctx.demandSource.onOverscrollTowardEdge(PaginationEdge.older);
    }
    if (_ctx.trailingFillerExtent > 0 && _rawTrailingDistance(position) < 0) {
      _ctx.demandSource.onOverscrollTowardEdge(PaginationEdge.newer);
    }
  }

  double _towardOlderDelta(double scrollDelta) => -scrollDelta;

  PaginationEdge? _overscrollEdge(double overscroll) {
    if (overscroll == 0) {
      return null;
    }
    return overscroll > 0 ? PaginationEdge.newer : PaginationEdge.older;
  }

  void resetOpenModeIfReloading({
    required String channelId,
    required bool isLoading,
    required bool hasMessages,
  }) {
    final bool isFreshInitialLoad = isLoading && !hasMessages;
    if (channelId == _ctx.lastChannelId && !isFreshInitialLoad) {
      return;
    }
    _ctx.lastChannelId = channelId;
    _ctx.trim.cancelDetachedTrim();
    _ctx.activePointers = 0;
    _ctx.settleDeferredForHold = false;
    _ctx.unreadOpen.underfillReanchorDeferred = false;
    _ctx.anchoring.noteScrollableRemounted();
    if (ref.read(focusedMessageProvider).hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        ref.read(focusedMessageProvider.notifier).clear();
      });
    }
    _ctx.uiEpoch++;
    _ctx.anchorId = null;
    _ctx.anchorFraction = 1;
    _ctx.anchorEdge = MessageListAnchorEdge.after;
    _ctx.anchorEpoch++;
    _ctx.anchoring.exposeOlderRowsNow();
    _ctx.anchorResolved = false;
    _ctx.unreadOpen.unreadOpenLayout = false;
    _ctx.anchoring.setUnreadLeadingPad(0);
    _ctx.pin.pinned = false;
    _ctx.followDisarmed = false;
    _ctx.landAtLatestTailPending = false;
    _ctx.jumpToLatestTicket++;
    _ctx.jumpToLatestInFlight = false;
    _ctx.motion.collapsingMessageSnapshots.clear();
    _ctx.motion.collapsingMessageIndex.clear();
    _ctx.motion.collapsingMessageIds.clear();
    _ctx.motion.rowResizeMessageIds.clear();
    _ctx.motion.rowResizeClearTimer?.cancel();
    _ctx.motion.rowResizeClearTimer = null;
    if (_ctx.pendingScrollTargetChannelId != null &&
        _ctx.pendingScrollTargetChannelId != channelId) {
      clearPendingScrollTarget();
    }
    _ctx.lastViewportDimension = null;
    _ctx.lastMinScrollExtent = null;
    _ctx.lastMaxScrollExtent = null;
    _ctx.scrollCache.useCompactScrollCache = true;
    _ctx.scrollCache.lastMessageCount = 0;
    _ctx.scrollCache.scrollCacheExpansionPending = false;
    _ctx.messagesWereLoading = false;
  }

  bool onScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    if (notification is ScrollStartNotification &&
        notification.dragDetails != null) {
      _ctx.userDragActive = true;
    } else if (notification is ScrollEndNotification) {
      _ctx.userDragActive = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        if (!isUserDrivenScroll) {
          _ctx.scrollCache.maybeExpandScrollCache();
        } else {
          _ctx.scrollCache.scheduleScrollCacheExpansionWhenIdle();
        }
      });
    }
    if (_tailFollowOwnsScroll()) {
      return false;
    }
    if (notification is ScrollStartNotification) {
      _ctx.settleDeferredForHold = false;
      _ctx.trim.cancelDetachedTrim();
      if (notification.dragDetails == null) {
        setDeferHorizontalWhileCoasting(true);
      }
      _syncCoastingDefer();
      _ctx.chatViewModel.setUserScrollActive(
        channelId: _ctx.viewportChannelId,
        active: true,
      );
      if (notification.dragDetails != null) {
        _ctx.demandSource.onDragStart();
      }
    } else if (notification is ScrollUpdateNotification) {
      if (notification.dragDetails == null) {
        setDeferHorizontalWhileCoasting(true);
      }
      final double? delta = notification.scrollDelta;
      if (delta != null && delta != 0) {
        _ctx.demandSource.onScrollDelta(_towardOlderDelta(delta));
        if (isUserDrivenScroll &&
            _ctx.scrollController.hasClients &&
            _distanceFromLoadedTail(_ctx.scrollController.listPosition!) >
                kMessageListPinEngageDistance) {
          _ctx.pin.pinned = false;
          _ctx.followDisarmed = true;
        }
      }
    } else if (notification is OverscrollNotification) {
      final PaginationEdge? edge = _overscrollEdge(notification.overscroll);
      if (edge != null) {
        _ctx.demandSource.onOverscrollTowardEdge(edge);
      }
    } else if (notification is ScrollEndNotification) {
      scheduleMicrotask(_settleUnlessHeld);
    }
    return false;
  }

  // Settling under a finger remounts the list and drops the next drag: https://feedback.fluxer.com/p/2094

  void _settleUnlessHeld() {
    if (!mounted) {
      return;
    }
    if (_ctx.activePointers > 0) {
      _ctx.settleDeferredForHold = true;
      return;
    }
    _ctx.settleDeferredForHold = false;
    _onUserScrollSettled();
  }

  void onViewportPointerDown(PointerDownEvent event) {
    _ctx.activePointers++;
    _ctx.trim.detachedTrimTimer?.cancel();
    _ctx.trim.detachedTrimTimer = null;
  }

  void onViewportPointerUp(PointerEvent event) {
    if (_ctx.activePointers > 0) {
      _ctx.activePointers--;
    }
    if (_ctx.activePointers == 0 && _ctx.settleDeferredForHold) {
      scheduleMicrotask(_settleUnlessHeld);
    } else if (_ctx.activePointers == 0 && _ctx.trim.detachedTrimPending) {
      _ctx.trim.armDetachedTrim();
    }
    if (_ctx.activePointers == 0 && _ctx.unreadOpen.underfillReanchorDeferred) {
      _ctx.unreadOpen.underfillReanchorDeferred = false;
      if (!screenReaderActive) {
        _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
      }
      SchedulerBinding.instance.ensureVisualUpdate();
    }
  }

  void _onUserScrollSettled() {
    setDeferHorizontalWhileCoasting(false);
    if (!_ctx.anchorResolved ||
        !_ctx.scrollController.hasClients ||
        _tailFollowOwnsScroll()) {
      _ctx.chatViewModel.setUserScrollActive(
        channelId: _ctx.viewportChannelId,
        active: false,
      );
      return;
    }
    final ChatViewState state = ref.read(chatViewModelProvider);
    final ScrollPosition settledPosition = _ctx.scrollController.listPosition!;
    final double distanceFromLiveTail = _distanceFromLoadedTail(
      settledPosition,
    );
    if (_ctx.followDisarmed) {
      _ctx.pin.pinned =
          !state.hasMoreNewerMessages &&
          distanceFromLiveTail <= kMessageListPinEngageDistance;
      if (_ctx.pin.pinned) {
        _ctx.followDisarmed = false;
      }
    } else {
      _ctx.pin.onUserScrollEnd(
        distanceFromLiveTail: distanceFromLiveTail,
        hasMoreNewer: state.hasMoreNewerMessages,
      );
    }
    syncReadViewport();
    if (_ctx.pin.pinned) {
      if (isNearTrailingEdge(
        distanceFromTrailingEdge: _centerTrailingDistance(settledPosition),
      )) {
        _ctx.chatViewModel.trimToNewestWindow();
      }
      _maybeRecenterPinnedTail(state.messages);
    } else if (state.messages.length >= kMaxLoadedMessagesHard) {
      _ctx.trim.maybeTrimDetachedWindow(state);
    } else if (state.messages.length > kMaxLoadedMessages) {
      _ctx.chatViewModel.setPendingTrimAround(
        channelId: _ctx.viewportChannelId,
        messageId: _ctx.trim.measureAttachedRows(state)?.id,
      );
      _ctx.trim.armDetachedTrim();
    }
    _ctx.unreadOpen.underfillReanchorDeferred = false;
    if (_ctx.anchorId != null &&
        _ctx.anchorFraction < 1.0 &&
        !screenReaderActive) {
      _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
    }
    _reconcileScrollPastLoadedTail();
    _ctx.chatViewModel.setUserScrollActive(
      channelId: _ctx.viewportChannelId,
      active: false,
    );
  }

  ChannelScrollAnchor? captureScrollAnchor() {
    if (isNearLiveTail()) {
      return null;
    }
    final ({String id, double fraction, double correction})? row = _ctx.trim
        .measureReadingRow();
    return row == null
        ? null
        : (messageId: row.id, fraction: row.fraction, offset: row.correction);
  }

  bool get screenReaderActive => ref.read(screenReaderActiveProvider);

  void announceOlderMessagesLoaded(
    List<Message>? previous,
    List<Message> next,
  ) {
    if (!screenReaderActive ||
        previous == null ||
        previous.isEmpty ||
        next.length <= previous.length ||
        next.first.id == previous.first.id) {
      return;
    }
    final String oldestBefore = previous.first.id;
    final int added = next.indexWhere((Message m) => m.id == oldestBefore);
    if (added <= 0 || !mounted) {
      return;
    }
    final FlutterView? view = View.maybeOf(context);
    if (view == null) {
      return;
    }
    unawaited(
      SemanticsService.sendAnnouncement(
        view,
        FluxerLocalizations.of(context).messageA11yNewMessagesLoaded(added),
        Directionality.of(context),
      ),
    );
  }

  void _maybeRecenterPinnedTail(List<Message> messages) {
    if (screenReaderActive) {
      return;
    }
    final String? anchor = _ctx.anchorId;
    if (messages.isEmpty) {
      return;
    }
    final String newestId = messages.last.id;
    if (anchor == null || anchor == newestId) {
      if (anchor != null) {
        return;
      }
    }
    if (anchor == null) {
      return;
    }
    int trailing = 0;
    for (int i = messages.length - 1; i >= 0; i -= 1) {
      if (compareSnowflakeIds(messages[i].id, anchor) <= 0) {
        break;
      }
      trailing += 1;
    }
    if (trailing > _kPinnedRecenterTrailingThreshold) {
      _ctx.anchoring.reanchor(newestId, 1, edge: MessageListAnchorEdge.after);
    }
  }

  void repairDeletedAnchor(List<Message> next) {
    final String? anchor = _ctx.anchorId;
    if (anchor == null) {
      return;
    }
    if (next.any((Message m) => m.id == anchor)) {
      return;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (currentUserId != null && currentUserId.isNotEmpty) {
      for (final Message message in next.reversed) {
        if (message.clientNonce == anchor &&
            message.authorId == currentUserId) {
          setState(() {
            _ctx.anchorId = message.id;
          });
          return;
        }
      }
    }
    String? nearestOlder;
    for (final Message message in next.reversed) {
      if (compareSnowflakeIds(message.id, anchor) < 0) {
        nearestOlder = message.id;
        break;
      }
    }
    String? nearestNewer;
    for (final Message message in next) {
      if (compareSnowflakeIds(message.id, anchor) > 0) {
        nearestNewer = message.id;
        break;
      }
    }
    final String? replacement = _ctx.anchorEdge == MessageListAnchorEdge.before
        ? (nearestNewer ?? nearestOlder)
        : (nearestOlder ?? nearestNewer);
    setState(() {
      _ctx.anchorId = replacement;
    });
  }

  bool onScrollMetricsNotification(ScrollMetricsNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    final ScrollMetrics metrics = notification.metrics;
    final double viewport = metrics.viewportDimension;
    final double minExtent = metrics.minScrollExtent;
    final double extent = metrics.maxScrollExtent;
    final double? previousViewport = _ctx.lastViewportDimension;
    final double? previousMinExtent = _ctx.lastMinScrollExtent;
    final double? previousExtent = _ctx.lastMaxScrollExtent;
    final bool pixelOnly = isPixelOnlyScrollMetricsChange(
      viewportDimension: viewport,
      minScrollExtent: minExtent,
      maxScrollExtent: extent,
      lastViewportDimension: previousViewport,
      lastMinScrollExtent: previousMinExtent,
      lastMaxScrollExtent: previousExtent,
    );
    _ctx.lastViewportDimension = viewport;
    _ctx.lastMinScrollExtent = minExtent;
    _ctx.lastMaxScrollExtent = extent;
    if (previousExtent != null) {
      final bool extentGrew =
          extent > previousExtent + kMessageListMetricsEpsilon;
      final bool extentShrank =
          extent < previousExtent - kMessageListMetricsEpsilon;
      if (extentShrank) {
        _reconcileScrollPastLoadedTail();
      }
      if ((_ctx.pin.pinned || _tailFollowOwnsScroll()) &&
          (extentGrew || extentShrank)) {
        if (_ctx.suppressPinnedTailReconcileExtentChanges > 0) {
          _ctx.suppressPinnedTailReconcileExtentChanges -= 1;
        } else {
          _reconcilePinnedLiveTailScroll();
        }
      }
    }
    if (!pixelOnly) {
      _ctx.demandSource.resetApproachVelocity();
      publishDemandGeometry();
      syncReadViewport();
      if (previousViewport != null &&
          viewport < previousViewport - kMessageListMetricsEpsilon &&
          !_isJumpOwningViewport() &&
          _shouldGluePinnedTailOnViewportShrink(
            previousMaxScrollExtent: previousExtent,
            pixels: metrics.pixels,
          )) {
        schedulePinnedTailGlue(ignorePin: true);
      }
    }
    if (_ctx.anchorId != null &&
        _ctx.anchorFraction < 1.0 &&
        !screenReaderActive &&
        metrics.maxScrollExtent <= 0 &&
        metrics.pixels >=
            metrics.maxScrollExtent - kMessageListMetricsEpsilon) {
      _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
    }
    return false;
  }

  bool _shouldGluePinnedTailOnViewportShrink({
    required double? previousMaxScrollExtent,
    required double pixels,
  }) {
    if (previousMaxScrollExtent == null) {
      return false;
    }
    final double preShrinkDistance = _rawTrailingDistanceAt(
      maxScrollExtent: previousMaxScrollExtent,
      pixels: pixels,
    ).clamp(0, double.infinity);
    return isNearTrailingEdge(
      distanceFromTrailingEdge: preShrinkDistance,
      threshold: _ctx.pin.pinned
          ? kMessageListPinHoldDistance
          : kMessageListReadBottomThreshold,
    );
  }

  bool isNearLiveTail() {
    if (!_ctx.scrollController.hasClients) {
      return false;
    }
    return isNearTrailingEdge(
      distanceFromTrailingEdge: _centerTrailingDistance(
        _ctx.scrollController.listPosition!,
      ),
    );
  }

  bool _hasPendingScrollTarget() => _ctx.pendingScrollTarget != null;

  bool _isJumpOwningViewport() => _hasPendingScrollTarget();

  void setPendingScrollTarget(String? messageId) {
    _ctx.pendingScrollTargetTimer?.cancel();
    _ctx.pendingScrollTargetTimer = null;
    _ctx.pendingScrollTarget = messageId;
    if (messageId == null) {
      _ctx.pendingScrollTargetChannelId = null;
      _ctx.pendingScrollTargetWindowEpoch = null;
      return;
    }
    _ctx.pendingScrollTargetChannelId = _ctx.viewportChannelId;
    _ctx.pendingScrollTargetWindowEpoch = ref
        .read(chatViewModelProvider)
        .windowEpoch;
    _ctx.pendingScrollTargetTimer = Timer(_kPendingScrollTargetTimeout, () {
      _ctx.pendingScrollTargetTimer = null;
      if (!mounted || _ctx.pendingScrollTarget != messageId) {
        return;
      }
      talker.debug('[MessageList] pending target $messageId expired');
      clearPendingScrollTarget();
      scheduleJumpHighlightConfirm(messageId);
      onScroll();
    });
  }

  void clearPendingScrollTarget() {
    _ctx.pendingScrollTargetTimer?.cancel();
    _ctx.pendingScrollTargetTimer = null;
    _ctx.pendingScrollTarget = null;
    _ctx.pendingScrollTargetChannelId = null;
    _ctx.pendingScrollTargetWindowEpoch = null;
  }

  void syncReadViewport({bool ignoreJumpTarget = false}) {
    if (_tailFollowOwnsScroll()) {
      return;
    }
    if (!_ctx.anchorResolved) {
      return;
    }
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    if (chatState.messages.isEmpty) {
      if (chatState.isLoading || chatState.hasMoreNewerMessages) {
        return;
      }
      _ctx.readViewport.updateViewport(
        channelId: _ctx.viewportChannelId,
        nearLoadedTail: true,
        distanceFromBottom: 0,
        sampledTailId: null,
        followsLiveTail: true,
      );
      return;
    }
    if (!_ctx.scrollController.hasClients) {
      return;
    }
    final bool jumpOwnsViewport = !ignoreJumpTarget && _isJumpOwningViewport();
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    final double distanceFromTrailingEdge = _centerTrailingDistance(position);
    if (!jumpOwnsViewport) {
      _ctx.unreadOpen.pinWhenRestingAtLiveTail(
        distanceFromLiveTail: _distanceFromLoadedTail(position),
        hasMoreNewerMessages: chatState.hasMoreNewerMessages,
      );
    }
    _ctx.readViewport.updateViewport(
      channelId: _ctx.viewportChannelId,
      nearLoadedTail:
          !jumpOwnsViewport &&
          isNearTrailingEdge(
            distanceFromTrailingEdge: distanceFromTrailingEdge,
          ),
      distanceFromBottom: distanceFromTrailingEdge,
      sampledTailId: newestServerBackedMessageId(chatState.messages),
      followsLiveTail:
          !jumpOwnsViewport && _ctx.pin.pinned && !_ctx.followDisarmed,
    );
  }

  void onScrollToBottom({bool explicitIntent = false}) {
    if (!explicitIntent && _isSoftReconcileWhileDisarmed()) {
      return;
    }
    clearPendingScrollTarget();
    if (!_ctx.anchorResolved) {
      return;
    }
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    if (chatState.hasMoreNewerMessages) {
      _ctx.followDisarmed = false;
      _requestJumpToLatest();
      return;
    }
    final List<Message> messages = chatState.messages;
    final String? newestId = messages.isEmpty ? null : messages.last.id;
    if (_parkedAtLiveTail && _ctx.anchorId == newestId) {
      _ctx.followDisarmed = false;
      _ctx.pin.onJumpToPresentLanded();
      _ctx.refreshLiveTailFollowAnimated(context);
      if (!_ctx.liveTailFollowAnimated || !_ctx.scrollController.hasClients) {
        schedulePinnedTailGlue(ignorePin: true);
        return;
      }
      final ScrollPosition position = _ctx.scrollController.listPosition!;
      final double approachStart =
          _loadedTailExtent(position) -
          position.viewportDimension * _kJumpToPresentApproachFraction;
      if (position.pixels < approachStart) {
        _ctx.anchoring.traceScrollWrite(
          'jump to present approach',
          to: approachStart,
        );
        position.jumpTo(approachStart);
      }
      _followToLoadedTail();
      return;
    }
    if (newestId != null && _shouldFollowPinnedTailAppend(messages, newestId)) {
      _ctx.followDisarmed = false;
      _ctx.pin.onJumpToPresentLanded();
      scheduleLiveTailFollow();
      return;
    }
    landAtLatestTail(messages, animate: true);
  }

  bool _isSoftReconcileWhileDisarmed() {
    if (!_ctx.followDisarmed || !_ctx.scrollController.hasClients) {
      return false;
    }
    if (ref.read(chatViewModelProvider).hasMoreNewerMessages) {
      return false;
    }
    return !isBeyondJumpToBottomThreshold(
      distanceFromBottom: _centerTrailingDistance(
        _ctx.scrollController.listPosition!,
      ),
    );
  }

  void _requestJumpToLatest() {
    if (_ctx.jumpToLatestInFlight) {
      return;
    }
    final int ticket = ++_ctx.jumpToLatestTicket;
    _ctx.jumpToLatestInFlight = true;
    _ctx.landAtLatestTailPending = true;
    unawaited(
      _ctx.chatViewModel
          .jumpToLatestMessages()
          .then<bool>((bool started) {
            if (ticket == _ctx.jumpToLatestTicket && !started && mounted) {
              _ctx.landAtLatestTailPending = false;
            }
            return started;
          })
          .onError<Object>((Object error, StackTrace stackTrace) {
            talker.handle(error, stackTrace, '[MessageList] jump to latest');
            if (ticket == _ctx.jumpToLatestTicket && mounted) {
              _ctx.landAtLatestTailPending = false;
            }
            return false;
          })
          .whenComplete(() {
            if (ticket == _ctx.jumpToLatestTicket) {
              _ctx.jumpToLatestInFlight = false;
            }
          }),
    );
  }

  void scheduleBottomViewportSync() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _ctx.anchorResolved) {
        syncReadViewport();
      }
    });
  }

  void schedulePinnedTailGlue({bool ignorePin = false}) {
    if (_ctx.pinnedTailGlueScheduled) {
      _ctx.pinnedTailGlueIgnorePin = _ctx.pinnedTailGlueIgnorePin || ignorePin;
      return;
    }
    final List<Message> messages = ref.read(chatViewModelProvider).messages;
    if (messages.isNotEmpty) {
      _ctx.tailGlueRowId = messages.last.id;
    }
    _ctx.pinnedTailGlueScheduled = true;
    _ctx.pinnedTailGlueIgnorePin = ignorePin;
    final int glueEpoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bool scheduledIgnorePin = _ctx.pinnedTailGlueIgnorePin;
      _ctx.pinnedTailGlueScheduled = false;
      _ctx.pinnedTailGlueIgnorePin = false;
      _ctx.anchoring.runIfSameEpoch(glueEpoch, () {
        if (!_ctx.scrollController.hasClients ||
            (!_ctx.pin.pinned && !scheduledIgnorePin)) {
          return;
        }
        if (ref.read(chatViewModelProvider).hasMoreNewerMessages) {
          return;
        }
        if (!scheduledIgnorePin &&
            (_ctx.followDisarmed || isUserDrivenScroll)) {
          return;
        }
        final List<Message> messages = ref.read(chatViewModelProvider).messages;
        _ctx.tailGlueRowId = messages.isEmpty ? null : messages.last.id;
        _jumpToLiveTailExtent(
          _ctx.scrollController.listPosition!,
          instantGlue: scheduledIgnorePin,
        );
        if (!_tailFollowOwnsScroll()) {
          _finishTailGlueSideEffects();
        }
      });
    });
  }

  void _jumpToLiveTailExtent(
    ScrollPosition position, {
    required bool instantGlue,
  }) {
    final double tail = _loadedTailExtent(position);
    if (position.pixels >= tail - kMessageListMetricsEpsilon) {
      return;
    }
    final double delta = tail - position.pixels;
    _ctx.anchoring.traceScrollWrite(
      'live tail glue instant=$instantGlue',
      to: tail,
    );
    final bool tallSnap = delta > position.viewportDimension;
    final bool snap =
        instantGlue ||
        tallSnap ||
        !_ctx.liveTailFollowAnimated ||
        !(_ctx.viewportVisible ?? true);
    if (snap) {
      position.jumpTo(tail);
      return;
    }
    final MessageListScrollPosition? tailPosition =
        position is MessageListScrollPosition ? position : null;
    if (tailPosition == null) {
      position.jumpTo(tail);
      return;
    }
    tailPosition.followTailTo(
      tail,
      resolveTarget: () => _loadedTailExtent(position),
      onComplete: () {
        if (mounted) {
          _finishTailGlueSideEffects();
        }
      },
    );
  }

  void _finishTailGlueSideEffects() {
    _reconcilePinnedLiveTailScroll();
    publishDemandGeometry();
    syncReadViewport();
    _ctx.tailSettleGeneration++;
    _runPinnedTailSettle(_ctx.tailSettleGeneration, framesLeft: 2);
  }

  void _runPinnedTailSettle(int generation, {required int framesLeft}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || generation != _ctx.tailSettleGeneration) {
        return;
      }
      _reconcilePinnedLiveTailScroll();
      if (framesLeft <= 1) {
        VisibilityDetectorController.instance.notifyNow();
        return;
      }
      _runPinnedTailSettle(generation, framesLeft: framesLeft - 1);
    });
  }

  bool advancesNewestRow(List<Message>? previous, List<Message> next) =>
      previous != null &&
      previous.isNotEmpty &&
      next.isNotEmpty &&
      compareSnowflakeIds(next.last.id, previous.last.id) > 0;

  void suspendTailEdgeHoldForFrame() {
    if (_ctx.tailEdgeHoldSuspended) {
      return;
    }
    _ctx.tailEdgeHoldSuspended = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctx.tailEdgeHoldSuspended = false;
    });
  }

  bool holdsLiveTailEdge() =>
      mounted &&
      _ctx.anchorResolved &&
      _ctx.pin.pinned &&
      _parkedAtLiveTail &&
      !_ctx.followDisarmed &&
      !_ctx.userDragActive &&
      !_ctx.tailEdgeHoldSuspended &&
      !_isJumpOwningViewport() &&
      !ref.read(chatViewModelProvider).hasMoreNewerMessages;

  bool get _parkedAtLiveTail =>
      !_ctx.unreadOpen.unreadOpenLayout &&
      _ctx.anchorFraction >= 1.0 &&
      _ctx.anchorEdge == MessageListAnchorEdge.after;

  bool shouldRelandLiveTail(List<Message> next) {
    return _ctx.pin.pinned &&
        _ctx.anchorResolved &&
        (_parkedAtLiveTail || isNearLiveTail()) &&
        next.isNotEmpty &&
        _ctx.anchorId != next.last.id;
  }

  void landAtLatestTail(List<Message> next, {bool animate = false}) {
    _ctx.pin.onJumpToPresentLanded();
    _ctx.followDisarmed = false;
    _ctx.refreshLiveTailFollowAnimated(context);
    final bool approach =
        animate &&
        _ctx.liveTailFollowAnimated &&
        _ctx.scrollController.hasClients;
    if (approach &&
        _centerTrailingDistance(_ctx.scrollController.listPosition!) <=
            _ctx.scrollController.listPosition!.viewportDimension) {
      schedulePinnedTailGlue();
      return;
    }
    final double approachLead = approach
        ? _ctx.scrollController.listPosition!.viewportDimension *
              _kJumpToPresentApproachFraction
        : 0;
    _ctx.anchoring.reanchor(
      next.isEmpty ? null : next.last.id,
      1,
      edge: MessageListAnchorEdge.after,
    );
    if (approach) {
      _ctx.scrollController.armedInitialOffset =
          statusOverlayInset - approachLead;
      _scheduleJumpToPresentApproach();
    }
    scheduleBottomViewportSync();
  }

  void _scheduleJumpToPresentApproach() {
    final int epoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctx.anchoring.runIfSameEpoch(epoch, _followToLoadedTail);
    });
  }

  void _followToLoadedTail() {
    if (!_ctx.scrollController.hasClients) {
      return;
    }
    final ScrollPosition position = _ctx.scrollController.listPosition!;
    if (position is! MessageListScrollPosition) {
      position.jumpTo(_loadedTailExtent(position));
      _finishTailGlueSideEffects();
      return;
    }
    position.followTailTo(
      _loadedTailExtent(position),
      curve: Curves.easeOutCubic,
      resolveTarget: () => _loadedTailExtent(position),
      onComplete: () {
        if (mounted) {
          _finishTailGlueSideEffects();
        }
      },
    );
  }

  void onUnreadBarMarkRead() {
    onScrollToBottom(explicitIntent: true);
    unawaited(_ctx.chatViewModel.markCurrentChannelRead());
  }

  void onUnreadBarJump() {
    unawaited(_ctx.chatViewModel.jumpToFirstUnread());
  }

  void _confirmJumpHighlightScroll(String messageId) {
    final String? highlightedMessageId = ref
        .read(chatViewModelProvider)
        .highlightedMessageId;
    talker.debug(
      '[MessageList] confirm highlight target=$messageId '
      'highlighted=$highlightedMessageId',
    );
    if (highlightedMessageId == messageId) {
      _ctx.chatViewModel.extendJumpHighlight(messageId);
    }
  }

  void scheduleJumpHighlightConfirm(String messageId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _confirmJumpHighlightScroll(messageId);
    });
  }

  void onScrollToMessage(String messageId) {
    talker.debug(
      '[MessageList] onScrollToMessage $messageId '
      'anchorResolved=${_ctx.anchorResolved} '
      'hasClients=${_ctx.scrollController.hasClients}',
    );
    if (!_ctx.anchorResolved || !_ctx.scrollController.hasClients) {
      setPendingScrollTarget(messageId);
      talker.debug('[MessageList] pending target parked $messageId');
      return;
    }
    final ChatViewState jumpState = ref.read(chatViewModelProvider);
    final Iterable<String> messageIds = jumpState.messages.map(
      (Message m) => m.id,
    );
    final bool targetLoaded = jumpState.messages.any(
      (Message message) => message.id == messageId,
    );
    final String? scrollId = targetLoaded
        ? messageId
        : jumpTargetWindowSettled(
            jumpTargetId: messageId,
            messageIds: messageIds,
            hasMoreOlder: jumpState.hasMoreMessages,
            hasMoreNewer: jumpState.hasMoreNewerMessages,
          )
        ? resolveJumpScrollTargetId(
            jumpTargetId: messageId,
            messageIds: messageIds,
          )
        : null;
    if (scrollId == null) {
      setPendingScrollTarget(messageId);
      talker.debug('[MessageList] pending target parked $messageId');
      return;
    }
    _ctx.pin.pinned = false;
    if (scrollId != messageId) {
      talker.debug(
        '[MessageList] jump target $messageId missing; '
        'scroll neighbour $scrollId',
      );
    }
    clearPendingScrollTarget();
    _ctx.anchoring.reanchor(
      scrollId,
      kUnreadOpenAnchor,
      edge: MessageListAnchorEdge.before,
    );
    scheduleJumpHighlightConfirm(messageId);
  }
}

const double _kMessageListStatusOverlayInsetMobile =
    WideComposerLayout.mobileMessageListTrailingInset;

const double _kMessageListStatusOverlayInsetWide =
    WideComposerLayout.messageListTrailingInset;

const int _kPinnedRecenterTrailingThreshold = 60;

const Duration _kPendingScrollTargetTimeout = Duration(seconds: 6);

const double _kJumpToPresentApproachFraction = 0.75;
