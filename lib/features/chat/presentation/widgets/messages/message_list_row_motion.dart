import 'package:fluxer_app/features/chat/services/message_list/motion_tracker.dart';
import 'package:fluxer_app/material_ui.dart';

const Duration kMessageListLiveTailMotionDuration = Duration(milliseconds: 200);

class MessageListRowResize extends StatelessWidget {
  const MessageListRowResize({
    required this.child,
    this.enabled = true,
    super.key,
  });

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled || MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    return AnimatedSize(
      duration: kMessageListLiveTailMotionDuration,
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: child,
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
    final bool resizing =
        !collapsing && tracker.rowResizeMessageIds.contains(messageId);
    Widget row = resizing ? MessageListRowResize(child: child) : child;
    if (collapsing) {
      row = MessageListLiveRemoval(
        onComplete: () => tracker.finishMessageCollapse(messageId),
        child: row,
      );
    }
    return row;
  }
}
