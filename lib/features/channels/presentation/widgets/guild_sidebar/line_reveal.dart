import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class GuildSidebarLineReveal extends StatefulWidget {
  const GuildSidebarLineReveal({
    required this.shown,
    required this.line,
    required this.builder,
    super.key,
  });

  final bool shown;
  final Widget line;
  final Widget Function(BuildContext context, Widget? line) builder;

  static const Curve _kCurve = Cubic(0.2, 0, 0, 1);

  @override
  State<GuildSidebarLineReveal> createState() => _GuildSidebarLineRevealState();
}

class _GuildSidebarLineRevealState extends State<GuildSidebarLineReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _slide = AnimationController(
    vsync: this,
    value: 1,
  );
  late final Animation<Offset> _offset =
      Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero).animate(
        CurvedAnimation(parent: _slide, curve: GuildSidebarLineReveal._kCurve),
      );
  bool _animate = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _slide.duration = context.motion.panel;
  }

  @override
  void didUpdateWidget(GuildSidebarLineReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.shown == widget.shown) {
      return;
    }
    _animate = !MediaQuery.disableAnimationsOf(context) && _onScreen();
    if (widget.shown && _animate) {
      _slide.forward(from: 0);
    } else {
      _slide.value = 1;
    }
  }

  bool _onScreen() {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) {
      return false;
    }
    final ScrollableState? scrollable = Scrollable.maybeOf(context);
    final RenderObject? viewport = scrollable?.context.findRenderObject();
    if (viewport is! RenderBox || !viewport.attached || !viewport.hasSize) {
      return true;
    }
    final double top = box.localToGlobal(Offset.zero).dy;
    final double viewTop = viewport.localToGlobal(Offset.zero).dy;
    return top + box.size.height > viewTop &&
        top < viewTop + viewport.size.height;
  }

  @override
  void dispose() {
    _slide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget? line = widget.shown
        ? ClipRect(
            child: SlideTransition(position: _offset, child: widget.line),
          )
        : null;
    return AnimatedBuilder(
      animation: _slide,
      builder: (BuildContext context, Widget? child) =>
          IgnorePointer(ignoring: _slide.isAnimating, child: child),
      child: AnimatedSize(
        duration: _animate
            ? context.motion.panel
            : FluxerMotionTheme.suppressedDuration,
        curve: GuildSidebarLineReveal._kCurve,
        alignment: AlignmentDirectional.topStart,
        child: widget.builder(context, line),
      ),
    );
  }
}
