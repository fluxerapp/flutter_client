import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_pin.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListUnreadOpen {
  MessageListUnreadOpen(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  bool unreadOpenLayout = false;

  bool unreadOpenSettling = false;

  int unreadOpenSettlePasses = 0;

  bool underfillReanchorDeferred = false;

  bool _unreadOpenHasBottomGap() {
    final List<Message> messages = ref.read(chatViewModelProvider).messages;
    if (messages.isEmpty) {
      return false;
    }
    final String newestId = messages.last.id;
    final RenderBox? newest = _ctx.anchoring.streamTileBoxes(<String>[
      newestId,
    ])[newestId];
    if (newest == null) {
      return false;
    }
    final RenderAbstractViewport? abstractViewport =
        RenderAbstractViewport.maybeOf(newest);
    if (abstractViewport is! RenderViewport || !abstractViewport.hasSize) {
      return false;
    }
    final double viewportBottom =
        abstractViewport.localToGlobal(Offset.zero).dy +
        abstractViewport.size.height;
    final double newestBottom = newest
        .localToGlobal(Offset(0, newest.size.height))
        .dy;
    return viewportBottom - newestBottom >
        _ctx.scroll.statusOverlayInset + _kUnreadOpenBottomGapTolerance;
  }

  void scheduleUnderfillBottomReanchor() {
    final int epoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctx.anchoring.runIfSameEpoch(epoch, () {
        if ((unreadOpenLayout &&
                (unreadOpenSettling || !_unreadOpenHasBottomGap())) ||
            !_ctx.scrollController.hasClients ||
            _ctx.anchorId == null ||
            _ctx.anchorFraction >= 1.0) {
          return;
        }
        final ChatViewState state = ref.read(chatViewModelProvider);
        if (state.hasMoreNewerMessages) {
          return;
        }
        final ScrollPosition position = _ctx.scrollController.listPosition!;
        if (position.maxScrollExtent > 0 ||
            position.pixels < position.maxScrollExtent - 0.5) {
          return;
        }
        if (_ctx.activePointers > 0 ||
            _ctx.scroll.isUserDrivenScroll ||
            position.isScrollingNotifier.value) {
          underfillReanchorDeferred = true;
          return;
        }
        final List<Message> messages = state.messages;
        _ctx.followDisarmed = false;
        _ctx.pin.onJumpToPresentLanded();
        _ctx.anchoring.reanchor(
          messages.isEmpty ? null : messages.last.id,
          1,
          edge: MessageListAnchorEdge.after,
        );
      });
    });
  }

  void scheduleUnreadOpenLayoutPass() {
    final int epoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final bool rescheduled =
          epoch == _ctx.uiEpoch && _applyUnreadOpenLayout();
      unreadOpenSettlePasses++;
      if (!rescheduled ||
          unreadOpenSettlePasses >= _kUnreadOpenSettleMaxPasses) {
        _finishUnreadOpenSettle();
      }
    });
  }

  void _finishUnreadOpenSettle() {
    if (unreadOpenSettling) {
      setState(() => unreadOpenSettling = false);
    }
    _ctx.scroll.syncReadViewport();
  }

  void pinWhenRestingAtLiveTail({
    required double distanceFromLiveTail,
    required bool hasMoreNewerMessages,
  }) {
    if (hasMoreNewerMessages ||
        unreadOpenSettling ||
        _ctx.scroll.isUserDrivenScroll ||
        distanceFromLiveTail > kMessageListPinEngageDistance) {
      return;
    }
    _ctx.followDisarmed = false;
    _ctx.pin.onJumpToPresentLanded();
  }

  bool _applyUnreadOpenLayout() {
    if (!unreadOpenLayout ||
        _ctx.anchorId == null ||
        !_ctx.scrollController.hasClients) {
      return false;
    }
    final ChatViewState state = ref.read(chatViewModelProvider);
    final String firstUnreadId = _ctx.anchorId!;
    final String? newestId = state.messages.isEmpty
        ? null
        : state.messages.last.id;
    final Map<String, RenderBox> tiles = _ctx.anchoring.streamTileBoxes(
      <String>[
        firstUnreadId,
        if (newestId != null && newestId != firstUnreadId) newestId,
      ],
    );
    final RenderBox? firstUnread = tiles[firstUnreadId];
    if (firstUnread == null) {
      return false;
    }
    final RenderAbstractViewport? abstractViewport =
        RenderAbstractViewport.maybeOf(firstUnread);
    if (abstractViewport is! RenderViewport || !abstractViewport.hasSize) {
      return false;
    }
    final RenderViewport viewport = abstractViewport;
    final RenderBox? newest = newestId == null || newestId == firstUnreadId
        ? firstUnread
        : tiles[newestId];
    final double firstUnreadTop = firstUnread.localToGlobal(Offset.zero).dy;
    final double viewportTop = viewport.localToGlobal(Offset.zero).dy;
    final double viewportHeight = viewport.size.height;
    final double trailingBottom = newest == null
        ? firstUnreadTop + firstUnread.size.height
        : newest.localToGlobal(Offset(0, newest.size.height)).dy;
    final double filledBelow =
        (trailingBottom - firstUnreadTop).clamp(0, viewportHeight) +
        _ctx.scroll.statusOverlayInset;
    final double nextFraction = _unreadOpenFraction(
      newestLaidOut: newest != null,
      hasMoreNewer: state.hasMoreNewerMessages,
      filledBelow: filledBelow,
      viewportHeight: viewportHeight,
      currentFraction: _ctx.anchorFraction,
    );
    if ((nextFraction - _ctx.anchorFraction).abs() * viewportHeight > 1) {
      _ctx.anchorFraction = nextFraction;
      viewport.anchor = nextFraction;
      scheduleUnreadOpenLayoutPass();
      return true;
    }
    final double currentPad = _ctx.openPad.value;
    final double nextLeadingPad = _unreadOpenLeadingPad(
      currentPad: currentPad,
      fraction: _ctx.anchorFraction,
      firstUnreadTop: firstUnreadTop,
      viewportTop: viewportTop,
      viewportHeight: viewportHeight,
    );
    if ((nextLeadingPad - currentPad).abs() <= 0.5) {
      return false;
    }
    _ctx.anchoring.setUnreadLeadingPad(nextLeadingPad, notify: true);
    scheduleUnreadOpenLayoutPass();
    return true;
  }

  double _unreadOpenFraction({
    required bool newestLaidOut,
    required bool hasMoreNewer,
    required double filledBelow,
    required double viewportHeight,
    required double currentFraction,
  }) {
    if (hasMoreNewer) {
      return kUnreadOpenAnchor;
    }
    if (!newestLaidOut) {
      return currentFraction;
    }
    final double lowerHalf = viewportHeight * (1 - kUnreadOpenAnchor);
    if (filledBelow >= lowerHalf - _kUnreadOpenFillSlop) {
      return currentFraction > kUnreadOpenAnchor + 0.02
          ? currentFraction
          : kUnreadOpenAnchor;
    }
    return (1.0 - filledBelow / viewportHeight).clamp(kUnreadOpenAnchor, 1.0);
  }

  double _unreadOpenLeadingPad({
    required double currentPad,
    required double fraction,
    required double firstUnreadTop,
    required double viewportTop,
    required double viewportHeight,
  }) {
    final double maxPad = viewportHeight * kUnreadOpenAnchor;
    var pad = 0.0;
    if (fraction <= kUnreadOpenAnchor + 0.02) {
      pad = currentPad;
      final double delta =
          firstUnreadTop - (viewportTop + viewportHeight * fraction);
      if (delta.abs() > 24) {
        pad = (pad - delta).clamp(0, maxPad);
      }
    }
    final double minTop = viewportTop + _kUnreadOpenTopInset;
    if (firstUnreadTop < minTop - 0.5) {
      pad = (pad + (minTop - firstUnreadTop)).clamp(0, maxPad);
    }
    return pad;
  }
}

const double kUnreadOpenAnchor = 0.5;

const double _kUnreadOpenTopInset = 32;

const double _kUnreadOpenFillSlop = 32;

const double _kUnreadOpenBottomGapTolerance = 64;

const int _kUnreadOpenSettleMaxPasses = 4;
