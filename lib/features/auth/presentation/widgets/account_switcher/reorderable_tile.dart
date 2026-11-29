import 'package:fluxer_app/material_ui.dart';

class AccountSwitcherReorderableTile extends StatelessWidget {
  const AccountSwitcherReorderableTile({
    required this.userId,
    required this.enabled,
    required this.feedbackWidth,
    required this.onHover,
    required this.onDrop,
    required this.onCancel,
    required this.child,
    super.key,
  });

  static const double _kDraggingOpacity = 0.35;

  final String userId;
  final bool enabled;
  final double feedbackWidth;
  final ValueChanged<String> onHover;
  final ValueChanged<String> onDrop;
  final VoidCallback onCancel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) {
      return child;
    }
    return DragTarget<String>(
      onWillAcceptWithDetails: (DragTargetDetails<String> details) {
        if (details.data != userId) {
          onHover(details.data);
        }
        return true;
      },
      onAcceptWithDetails: (DragTargetDetails<String> details) =>
          onDrop(details.data),
      builder:
          (
            BuildContext context,
            List<String?> candidates,
            List<dynamic> rejected,
          ) {
            return Draggable<String>(
              data: userId,
              onDraggableCanceled: (_, _) => onCancel(),
              feedback: Material(
                type: MaterialType.transparency,
                child: SizedBox(width: feedbackWidth, child: child),
              ),
              childWhenDragging: Opacity(
                opacity: _kDraggingOpacity,
                child: child,
              ),
              child: child,
            );
          },
    );
  }
}
