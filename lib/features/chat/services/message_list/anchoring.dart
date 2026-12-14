import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_placeholder_specs.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_skeleton.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListAnchoring {
  MessageListAnchoring(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  void runIfSameEpoch(int scheduledEpoch, VoidCallback fn) {
    if (mounted && scheduledEpoch == _ctx.uiEpoch) {
      fn();
    }
  }

  void beginOlderReveal(List<Message>? previous) {
    exposeOlderRowsNow();
    if (previous == null ||
        previous.isEmpty ||
        !ref.read(chatViewModelProvider).hasMoreMessages) {
      return;
    }
    _ctx.olderRevealBoundaryId = previous.first.id;
  }

  void scheduleOlderReveal() {
    if (_ctx.olderRevealScheduled) {
      return;
    }
    _ctx.olderRevealScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctx.olderRevealScheduled = false;
      if (!mounted || _ctx.pendingOlderReveal.value == 0) {
        return;
      }
      final int remaining =
          _ctx.pendingOlderReveal.value - kOlderRevealRowsPerFrame;
      _ctx.pendingOlderReveal.update(
        remaining < 0 ? 0 : remaining,
        notify: true,
      );
      if (_ctx.pendingOlderReveal.value > 0) {
        scheduleOlderReveal();
      } else {
        _ctx.scroll.publishDemandGeometry();
      }
    });
  }

  void exposeOlderRowsNow() {
    _ctx.pendingOlderReveal.update(0, notify: false);
    _ctx.olderRevealBoundaryId = null;
  }

  void refreshFillers({
    required String channelId,
    required bool compact,
    required double groupSpacing,
    required double fontSize,
  }) {
    if (_ctx.leadingFiller != null &&
        _ctx.fillerChannelId == channelId &&
        _ctx.fillerCompact == compact &&
        _ctx.fillerGroupSpacing == groupSpacing &&
        _ctx.fillerFontSize == fontSize) {
      return;
    }
    _ctx.fillerChannelId = channelId;
    _ctx.fillerCompact = compact;
    _ctx.fillerGroupSpacing = groupSpacing;
    _ctx.fillerFontSize = fontSize;
    _ctx.leadingFiller = MessageListEdgeFiller(
      key: const ValueKey<String>('edge-filler-older'),
      specs: buildMessageListPlaceholderSpecs(
        seedKey: '$channelId|older',
        compact: compact,
        groupSpacing: groupSpacing,
        fontSize: fontSize,
      ),
      alignment: Alignment.bottomCenter,
    );
    _ctx.trailingFiller = MessageListEdgeFiller(
      key: const ValueKey<String>('edge-filler-newer'),
      specs: buildMessageListPlaceholderSpecs(
        seedKey: '$channelId|newer',
        compact: compact,
        groupSpacing: groupSpacing,
        fontSize: fontSize,
      ),
      alignment: Alignment.topCenter,
    );
  }

  void setUnreadLeadingPad(double next, {bool notify = false}) {
    _ctx.openPad.update(next, notify: notify);
  }

  void noteScrollableRemounted() {
    _ctx.userDragActive = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _ctx.scroll.isUserDrivenScroll) {
        return;
      }
      _ctx.scroll.setDeferHorizontalWhileCoasting(false);
      _ctx.chatViewModel.setUserScrollActive(
        channelId: _ctx.viewportChannelId,
        active: false,
      );
    });
  }

  void traceScrollWrite(String reason, {double? to}) {
    final ScrollPosition? position = _ctx.scrollController.listPosition;
    final String metrics = position == null || !position.hasContentDimensions
        ? 'no-metrics'
        : 'pixels=${position.pixels.toStringAsFixed(1)} '
              'min=${position.minScrollExtent.toStringAsFixed(1)} '
              'max=${position.maxScrollExtent.toStringAsFixed(1)}';
    talker.debug(
      '[MessageList] scroll write $reason'
      '${to == null ? '' : ' to=${to.toStringAsFixed(1)}'} $metrics '
      'pinned=${_ctx.pin.pinned} disarmed=${_ctx.followDisarmed} '
      'pointers=${_ctx.activePointers} drag=${_ctx.userDragActive} '
      'anchor=${_ctx.anchorId}@${_ctx.anchorFraction.toStringAsFixed(2)} '
      'epoch=${_ctx.anchorEpoch}',
    );
  }

  void reanchor(
    String? anchorId,
    double fraction, {
    required MessageListAnchorEdge edge,
    bool rebase = false,
  }) {
    traceScrollWrite('reanchor(fraction=$fraction rebase=$rebase)');
    noteScrollableRemounted();
    if (!rebase && fraction >= 1.0 && edge == MessageListAnchorEdge.after) {
      _ctx.scrollController.armedInitialOffset = _ctx.scroll.statusOverlayInset;
    }
    setState(() {
      _ctx.anchorId = anchorId;
      _ctx.anchorFraction = fraction;
      _ctx.anchorEdge = edge;
      _ctx.anchorEpoch++;
      exposeOlderRowsNow();
      _ctx.uiEpoch++;
      if (!rebase) {
        _ctx.unreadOpen.unreadOpenLayout = false;
        setUnreadLeadingPad(0);
      }
    });
    _ctx.demandSource.resetApproachVelocity();
    if (!rebase && anchorId != null && fraction < 1.0) {
      scheduleAnchorCenterCorrection(anchorId);
      _ctx.unreadOpen.scheduleUnderfillBottomReanchor();
    }
  }

  void scheduleAnchorCenterCorrection(String anchorId) {
    final int epoch = _ctx.uiEpoch;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      runIfSameEpoch(epoch, () {
        final RenderBox? box = _streamTileBox(anchorId);
        if (box == null) {
          return;
        }
        final double half = box.size.height / 2;
        if (half <= 0.5) {
          return;
        }
        final ScrollPosition position = _ctx.scrollController.listPosition!;
        final double corrected = _ctx.anchorEdge == MessageListAnchorEdge.before
            ? position.pixels + half
            : position.pixels - half;
        traceScrollWrite('anchor center correction', to: corrected);
        position.jumpTo(
          corrected.clamp(position.minScrollExtent, position.maxScrollExtent),
        );
      });
    });
  }

  String _streamTileKeyFor(String messageId) {
    final String? groupKey = _ctx.builtStreamIndex.groupOfMessage(messageId);
    return groupKey == null ? 'msg-$messageId' : 'group-$groupKey';
  }

  RenderBox? _streamTileBox(String messageId) {
    final String target = _streamTileKeyFor(messageId);
    RenderBox? found;
    _forEachStreamTile((String keyValue, Element element) {
      if (keyValue != target) {
        return false;
      }
      final RenderObject? renderObject = element.renderObject;
      if (renderObject is RenderBox && renderObject.hasSize) {
        found = renderObject;
        return true;
      }
      return false;
    });
    return found;
  }

  Map<String, RenderBox> streamTileBoxes(List<String> messageIds) {
    if (messageIds.isEmpty) {
      return const <String, RenderBox>{};
    }
    final Map<String, List<String>> remaining = <String, List<String>>{};
    for (final String id in messageIds) {
      (remaining[_streamTileKeyFor(id)] ??= <String>[]).add(id);
    }
    final Map<String, RenderBox> found = <String, RenderBox>{};
    _forEachStreamTile((String keyValue, Element element) {
      final List<String>? ids = remaining[keyValue];
      final RenderObject? renderObject = element.renderObject;
      if (ids != null && renderObject is RenderBox && renderObject.hasSize) {
        for (final String id in ids) {
          found[id] = renderObject;
        }
        remaining.remove(keyValue);
      }
      return remaining.isEmpty;
    });
    return found;
  }

  BuildContext? findStreamTileContext(String messageId) {
    final String target = _streamTileKeyFor(messageId);
    BuildContext? found;
    _forEachStreamTile((String keyValue, Element element) {
      if (keyValue == target) {
        found = element;
        return true;
      }
      return false;
    });
    return found;
  }

  bool _forEachStreamTile(
    bool Function(String keyValue, Element element) visit,
  ) {
    if (!_ctx.scrollController.hasClients) {
      return false;
    }
    final BuildContext? root =
        _ctx.scrollController.listPosition!.context.notificationContext;
    if (root == null) {
      return false;
    }
    var done = false;
    void visitor(Element element) {
      if (done) {
        return;
      }
      final Key? key = element.widget.key;
      if (key is ValueKey<String>) {
        final String value = key.value;
        if (value.startsWith('msg-') ||
            value.startsWith('group-') ||
            value.startsWith('divider-')) {
          done = visit(value, element);
          return;
        }
      }
      element.visitChildren(visitor);
    }

    root.visitChildElements(visitor);
    return done;
  }
}

const kOlderRevealRowsPerFrame = 2;
