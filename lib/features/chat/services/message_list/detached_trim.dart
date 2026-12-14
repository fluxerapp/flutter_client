import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_window.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListDetachedTrim {
  MessageListDetachedTrim(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  Timer? detachedTrimTimer;

  bool detachedTrimPending = false;

  void armDetachedTrim() {
    if (_ctx.scroll.screenReaderActive) {
      return;
    }
    detachedTrimPending = true;
    detachedTrimTimer?.cancel();
    final int epoch = _ctx.uiEpoch;
    final String channelId = _ctx.viewportChannelId;
    detachedTrimTimer = Timer(_kDetachedTrimIdleDelay, () {
      detachedTrimTimer = null;
      _runIdleDetachedTrim(epoch, channelId);
    });
  }

  void cancelDetachedTrim() {
    detachedTrimPending = false;
    detachedTrimTimer?.cancel();
    detachedTrimTimer = null;
    _ctx.chatViewModel.setPendingTrimAround(
      channelId: _ctx.viewportChannelId,
      messageId: null,
    );
  }

  void _runIdleDetachedTrim(int epoch, String channelId) {
    if (!mounted ||
        epoch != _ctx.uiEpoch ||
        channelId != _ctx.viewportChannelId) {
      detachedTrimPending = false;
      return;
    }
    if (!_ctx.anchorResolved ||
        !_ctx.scrollController.hasClients ||
        _ctx.activePointers > 0 ||
        _ctx.userDragActive ||
        _ctx.scrollController.listPosition!.isScrollingNotifier.value) {
      return;
    }
    detachedTrimPending = false;
    maybeTrimDetachedWindow(ref.read(chatViewModelProvider));
  }

  void maybeTrimDetachedWindow(ChatViewState state) {
    if (state.messages.length <= kMaxLoadedMessages) {
      return;
    }
    final AttachedRows? rows = measureAttachedRows(state);
    if (rows == null) {
      return;
    }
    final List<Message> messages = state.messages;
    int anchorIdx = messages.indexWhere((Message m) => m.id == _ctx.anchorId);
    if (anchorIdx < 0) {
      anchorIdx = messages.length - 1;
    }
    ({int start, int end})? span = _trimSpan(messages.length, anchorIdx, rows);
    if (span == null) {
      final bool anchorNewer = anchorIdx > rows.last;
      span = _trimSpan(
        messages.length,
        anchorNewer ? rows.last : rows.first,
        rows,
      );
      if (span == null) {
        return;
      }
      _moveAnchorToAttachedEdge(rows, anchorNewer: anchorNewer);
    }
    _ctx.chatViewModel.trimToSpan(
      firstId: messages[span.start].id,
      lastId: messages[span.end].id,
    );
    final int epoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctx.anchoring.runIfSameEpoch(epoch, () {
        _ctx.scroll.publishDemandGeometry();
        _ctx.demandSource.onWindowTrimmed();
      });
    });
  }

  ({int start, int end})? _trimSpan(
    int messageCount,
    int anchorIdx,
    AttachedRows rows,
  ) {
    int start = anchorIdx < rows.first ? anchorIdx : rows.first;
    int end = anchorIdx > rows.last ? anchorIdx : rows.last;
    final int shortfall = kTrimmedMessageWindowSize - (end - start + 1);
    if (shortfall > 0) {
      start = (start - shortfall ~/ 2).clamp(
        0,
        messageCount - kTrimmedMessageWindowSize,
      );
      end = start + kTrimmedMessageWindowSize - 1;
    }
    if (end - start + 1 > kMaxLoadedMessages) {
      return null;
    }
    return (start: start, end: end);
  }

  void _moveAnchorToAttachedEdge(
    AttachedRows rows, {
    required bool anchorNewer,
  }) {
    final double splitY = anchorNewer ? rows.lastBottom : rows.firstTop;
    final double fraction = ((splitY - rows.viewportTop) / rows.viewportHeight)
        .clamp(0.0, 1.0);
    _ctx.anchoring.traceScrollWrite('trim moves anchor');
    _ctx.scrollController.listPosition!.correctPixels(
      rows.viewportTop + fraction * rows.viewportHeight - splitY,
    );
    setState(() {
      _ctx.anchorId = anchorNewer ? rows.lastId : rows.firstId;
      _ctx.anchorFraction = fraction;
      _ctx.anchorEdge = anchorNewer
          ? MessageListAnchorEdge.after
          : MessageListAnchorEdge.before;
      _ctx.anchoring.exposeOlderRowsNow();
      _ctx.uiEpoch++;
    });
  }

  AttachedRows? measureAttachedRows(ChatViewState state) {
    final BuildContext? scrollableContext =
        _ctx.scrollController.listPosition!.context.notificationContext;
    final RenderObject? viewportRender = scrollableContext?.findRenderObject();
    if (viewportRender is! RenderBox || !viewportRender.hasSize) {
      return null;
    }
    final double viewportTop = viewportRender.localToGlobal(Offset.zero).dy;
    final double viewportH =
        _ctx.scrollController.listPosition!.viewportDimension;
    final int? Function(String id) windowIndexOf;
    if (identical(_ctx.builtStreamIndex.messages, state.messages)) {
      windowIndexOf = _ctx.builtStreamIndex.windowIndexOf;
    } else {
      final Map<String, int> byId = <String, int>{
        for (int i = 0; i < state.messages.length; i += 1)
          state.messages[i].id: i,
      };
      windowIndexOf = (String id) => byId[id];
    }
    final double centerY = viewportTop + viewportH / 2;
    String? visibleId;
    double bestDistance = double.infinity;
    int firstIdx = state.messages.length;
    int lastIdx = -1;
    String firstId = '';
    String lastId = '';
    double firstTop = 0;
    double lastBottom = 0;
    final BuildContext? scrollRoot =
        _ctx.scrollController.listPosition!.context.notificationContext;
    if (scrollRoot == null) {
      return null;
    }
    void visitor(Element element) {
      final Key? key = element.widget.key;
      if (key is! ValueKey<String>) {
        element.visitChildren(visitor);
        return;
      }
      final String value = key.value;
      if (value.startsWith('group-') || value.startsWith('divider-')) {
        return;
      }
      if (!value.startsWith('msg-')) {
        element.visitChildren(visitor);
        return;
      }
      final String messageId = value.substring('msg-'.length);
      final int idx = windowIndexOf(messageId) ?? -1;
      if (idx < 0) {
        return;
      }
      final RenderObject? inner = element.renderObject;
      if (inner is! RenderBox || !inner.hasSize || !inner.attached) {
        return;
      }
      RenderObject? node = inner;
      while (node != null &&
          node.parentData is! SliverMultiBoxAdaptorParentData) {
        node = node.parent;
      }
      if (node is! RenderBox || !node.hasSize) {
        return;
      }
      final RenderObject? sliver = node.parent;
      if (sliver is RenderSliver && (sliver.geometry?.cacheExtent ?? 0) <= 0) {
        return;
      }
      if ((node.parentData! as SliverMultiBoxAdaptorParentData).keptAlive) {
        return;
      }
      final double top = node.localToGlobal(Offset.zero).dy;
      if (idx < firstIdx) {
        firstIdx = idx;
        firstId = messageId;
        firstTop = top;
      }
      if (idx > lastIdx) {
        lastIdx = idx;
        lastId = messageId;
        lastBottom = top + node.size.height;
      }
      final double distance = (top - centerY).abs();
      if (distance < bestDistance) {
        bestDistance = distance;
        visibleId = messageId;
      }
    }

    scrollRoot.visitChildElements(visitor);
    final String? nearestId = visibleId;
    if (nearestId == null) {
      return null;
    }
    return (
      id: nearestId,
      first: firstIdx,
      last: lastIdx,
      firstId: firstId,
      firstTop: firstTop,
      lastId: lastId,
      lastBottom: lastBottom,
      viewportTop: viewportTop,
      viewportHeight: viewportH,
    );
  }

  ({String id, double fraction, double correction})? measureReadingRow() {
    final MessageListViewport? built = _ctx.builtViewport;
    if (built == null ||
        !_ctx.anchorResolved ||
        !_ctx.scrollController.hasClients) {
      return null;
    }
    RenderViewport? viewport;
    void findViewport(RenderObject node) {
      if (viewport != null) {
        return;
      }
      if (node is RenderViewport) {
        viewport = node;
        return;
      }
      node.visitChildren(findViewport);
    }

    final RenderObject? scrollable = _ctx
        .scrollController
        .position
        .context
        .notificationContext
        ?.findRenderObject();
    if (scrollable != null) {
      findViewport(scrollable);
    }
    final RenderViewport? laidOut = viewport;
    if (laidOut == null || !laidOut.hasSize) {
      return null;
    }
    final double viewportTop = laidOut.localToGlobal(Offset.zero).dy;
    final double viewportHeight = laidOut.size.height;
    final double viewportBottom = viewportTop + viewportHeight;
    String? rowId;
    double rowTop = double.infinity;
    String? straddlingId;
    double straddlingTop = 0;
    built.visitLaidOutRows(laidOut, (int dataIndex, RenderBox row) {
      final List<Message> rowMessages = built.stream[dataIndex].messages;
      if (rowMessages.isEmpty) {
        return;
      }
      final double top = row.localToGlobal(Offset.zero).dy;
      if (top + row.size.height <= viewportTop || top >= viewportBottom) {
        return;
      }
      if (top < viewportTop) {
        straddlingId = rowMessages.first.id;
        straddlingTop = top;
      } else if (top < rowTop) {
        rowId = rowMessages.first.id;
        rowTop = top;
      }
    });
    final String? anchorId = rowId ?? straddlingId;
    if (anchorId == null) {
      return null;
    }
    final double splitY = rowId != null ? rowTop : straddlingTop;
    final double fraction = ((splitY - viewportTop) / viewportHeight).clamp(
      0.0,
      1.0,
    );
    return (
      id: anchorId,
      fraction: fraction,
      correction: viewportTop + fraction * viewportHeight - splitY,
    );
  }

  void holdReadingRowAcrossRegroup() {
    if (_ctx.scroll.isNearLiveTail()) {
      return;
    }
    final ({String id, double fraction, double correction})? row =
        measureReadingRow();
    if (row == null) {
      return;
    }
    _ctx.anchoring.traceScrollWrite('regroup holds reading row');
    _ctx.scrollController.listPosition!.correctPixels(row.correction);
    setState(() {
      _ctx.anchorId = row.id;
      _ctx.anchorFraction = row.fraction;
      _ctx.anchorEdge = MessageListAnchorEdge.before;
      _ctx.unreadOpen.unreadOpenLayout = false;
      _ctx.anchoring.setUnreadLeadingPad(0);
      _ctx.anchoring.exposeOlderRowsNow();
      _ctx.uiEpoch++;
    });
  }
}

const Duration _kDetachedTrimIdleDelay = Duration(seconds: 2);

typedef AttachedRows = ({
  String id,
  int first,
  int last,
  String firstId,
  double firstTop,
  String lastId,
  double lastBottom,
  double viewportTop,
  double viewportHeight,
});
