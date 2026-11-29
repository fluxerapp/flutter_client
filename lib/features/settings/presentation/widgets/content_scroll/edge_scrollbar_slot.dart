import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/edge_scroll_claims.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsEdgeScrollbarSlot extends StatefulWidget {
  const SettingsEdgeScrollbarSlot({
    required this.claims,
    required this.minEdgeWidth,
    required this.parent,
    required this.details,
    required this.child,
    super.key,
  });

  final SettingsEdgeScrollClaims claims;
  final double minEdgeWidth;
  final ScrollBehavior parent;
  final ScrollableDetails details;
  final Widget child;

  @override
  State<SettingsEdgeScrollbarSlot> createState() =>
      _SettingsEdgeScrollbarSlotState();
}

class _SettingsEdgeScrollbarSlotState extends State<SettingsEdgeScrollbarSlot> {
  final GlobalKey _childKey = GlobalKey();

  @override
  void didUpdateWidget(SettingsEdgeScrollbarSlot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.claims != widget.claims) {
      oldWidget.claims.claim(this, null);
    }
  }

  @override
  void dispose() {
    widget.claims.claim(this, null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool atEdge = constraints.maxWidth >= widget.minEdgeWidth;
        widget.claims.claim(this, atEdge ? widget.details.controller : null);
        final Widget child = KeyedSubtree(key: _childKey, child: widget.child);
        if (atEdge) {
          return child;
        }
        return widget.parent.buildScrollbar(context, child, widget.details);
      },
    );
  }
}
