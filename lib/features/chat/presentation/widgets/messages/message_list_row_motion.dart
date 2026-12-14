import 'package:flutter/rendering.dart';
import 'package:fluxer_app/features/chat/services/message_list/motion_tracker.dart';
import 'package:fluxer_app/material_ui.dart';

const Duration kMessageListLiveTailMotionDuration = Duration(milliseconds: 200);

class MessageListRowResize extends StatefulWidget {
  const MessageListRowResize({
    required this.child,
    this.enabled = true,
    super.key,
  });

  final Widget child;
  final bool enabled;

  @override
  State<MessageListRowResize> createState() => _MessageListRowResizeState();
}

class _MessageListRowResizeState extends State<MessageListRowResize>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled =
        widget.enabled && !MediaQuery.disableAnimationsOf(context);
    final AnimationController? controller = enabled
        ? _controller ??= AnimationController(
            vsync: this,
            duration: kMessageListLiveTailMotionDuration,
          )
        : _controller;
    return _RowResize(
      controller: controller,
      enabled: enabled,
      child: widget.child,
    );
  }
}

class _RowResize extends SingleChildRenderObjectWidget {
  const _RowResize({
    required this.controller,
    required this.enabled,
    required super.child,
  });

  final AnimationController? controller;
  final bool enabled;

  @override
  _RenderRowResize createRenderObject(BuildContext context) =>
      _RenderRowResize(controller, enabled);

  @override
  void updateRenderObject(BuildContext context, _RenderRowResize renderObject) {
    renderObject
      ..controller = controller
      ..enabled = enabled;
  }
}

class _RenderRowResize extends RenderProxyBox {
  _RenderRowResize(this._controller, this._enabled);

  static const Curve _kCurve = Curves.easeOutCubic;

  final LayerHandle<ClipRectLayer> _clip = LayerHandle<ClipRectLayer>();
  AnimationController? _controller;
  bool _enabled;
  Size? _from;
  Size? _to;
  bool _unsettled = false;
  double _lastValue = 1;

  AnimationController? get controller => _controller;

  set controller(AnimationController? value) {
    if (value == _controller) {
      return;
    }
    if (attached) {
      _controller?.removeListener(_onTick);
      value?.addListener(_onTick);
    }
    _controller = value;
  }

  bool get enabled => _enabled;

  set enabled(bool value) {
    if (value == _enabled) {
      return;
    }
    _enabled = value;
    markNeedsLayout();
  }

  void _onTick() {
    if (_controller?.value != _lastValue) {
      markNeedsLayout();
    }
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _controller?.addListener(_onTick);
  }

  @override
  void detach() {
    _controller?.removeListener(_onTick);
    super.detach();
  }

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }

  @override
  void performLayout() {
    final RenderBox? child = this.child;
    if (child == null) {
      _from = _to = null;
      size = constraints.smallest;
      return;
    }
    child.layout(constraints, parentUsesSize: true);
    final Size target = child.size;
    final AnimationController? controller = _controller;
    if (controller == null ||
        _to == null ||
        !hasSize ||
        (!_enabled && !controller.isAnimating)) {
      controller?.stop();
      _from = _to = target;
      _unsettled = false;
      size = target;
      return;
    }
    final bool changed = target != _to;
    if (changed && (_unsettled || !_enabled)) {
      controller.stop();
      _from = _to = target;
    } else if (changed) {
      _from = size;
      _to = target;
      _lastValue = 0;
      controller.forward(from: 0);
    }
    _unsettled = changed;
    _lastValue = controller.value;
    size = constraints.constrain(
      Size.lerp(_from, _to, _kCurve.transform(_lastValue))!,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final RenderBox? child = this.child;
    if (child == null) {
      return;
    }
    if (child.size.width <= size.width && child.size.height <= size.height) {
      _clip.layer = null;
      context.paintChild(child, offset);
      return;
    }
    _clip.layer = context.pushClipRect(
      needsCompositing,
      offset,
      Offset.zero & size,
      super.paint,
      oldLayer: _clip.layer,
    );
  }
}

class MessageListLiveRemoval extends StatefulWidget {
  const MessageListLiveRemoval({
    required this.child,
    this.onComplete,
    super.key,
  });

  final Widget child;
  final VoidCallback? onComplete;

  @override
  State<MessageListLiveRemoval> createState() => _MessageListLiveRemovalState();
}

class _MessageListLiveRemovalState extends State<MessageListLiveRemoval>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _sizeCurve;
  late final CurvedAnimation _fadeCurve;
  late final Animation<double> _sizeFactor;
  late final Animation<double> _opacity;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: kMessageListLiveTailMotionDuration,
    );
    _sizeCurve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInCubic,
    );
    _fadeCurve = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _sizeFactor = Tween<double>(begin: 1, end: 0).animate(_sizeCurve);
    _opacity = Tween<double>(begin: 1, end: 0).animate(_fadeCurve);
    _controller.addStatusListener(_onStatus);
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _completeAfterFrame();
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) {
      return;
    }
    _complete();
  }

  void _complete() {
    if (_completed) {
      return;
    }
    _completed = true;
    widget.onComplete?.call();
  }

  void _completeAfterFrame() {
    if (_completed) {
      return;
    }
    _completed = true;
    final VoidCallback? onComplete = widget.onComplete;
    if (onComplete == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => onComplete());
  }

  @override
  void dispose() {
    _completeAfterFrame();
    _controller.removeStatusListener(_onStatus);
    _sizeCurve.dispose();
    _fadeCurve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return const SizedBox.shrink();
    }
    return RepaintBoundary(
      child: ClipRect(
        child: FadeTransition(
          opacity: _opacity,
          child: SizeTransition(
            sizeFactor: _sizeFactor,
            alignment: Alignment.topCenter,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class MessageListRowMotion extends StatelessWidget {
  const MessageListRowMotion({
    required this.tracker,
    required this.messageId,
    required this.child,
    super.key,
  });

  final MessageListMotionTracker tracker;
  final String? messageId;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final String? messageId = this.messageId;
    if (messageId == null) {
      return child;
    }
    final bool collapsing = tracker.collapsingMessageIds.contains(messageId);
    Widget row = MessageListRowResize(
      enabled: !collapsing && tracker.rowResizeMessageIds.contains(messageId),
      child: child,
    );
    if (collapsing) {
      row = MessageListLiveRemoval(
        onComplete: () => tracker.finishMessageCollapse(messageId),
        child: row,
      );
    }
    return row;
  }
}
