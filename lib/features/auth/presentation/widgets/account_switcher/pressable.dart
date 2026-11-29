import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';

typedef AccountSwitcherPressableBuilder =
    Widget Function(BuildContext context, bool hovered);

class AccountSwitcherPressable extends StatefulWidget {
  const AccountSwitcherPressable({
    required this.width,
    required this.onTap,
    required this.builder,
    super.key,
  });

  final double width;
  final ValueChanged<Rect> onTap;
  final AccountSwitcherPressableBuilder builder;

  @override
  State<AccountSwitcherPressable> createState() =>
      _AccountSwitcherPressableState();
}

class _AccountSwitcherPressableState extends State<AccountSwitcherPressable> {
  bool _hovered = false;

  void _handleTap() {
    final RenderObject? box = context.findRenderObject();
    widget.onTap(
      box is RenderBox && box.hasSize
          ? box.localToGlobal(Offset.zero) & box.size
          : Rect.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _handleTap,
        child: SizedBox(
          width: widget.width,
          child: widget.builder(context, _hovered),
        ),
      ),
    );
  }
}
