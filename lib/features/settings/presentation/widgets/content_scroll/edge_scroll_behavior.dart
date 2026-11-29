import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/edge_scroll_claims.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/edge_scrollbar_slot.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsEdgeScrollBehavior extends ScrollBehavior {
  const SettingsEdgeScrollBehavior({
    required this.parent,
    required this.claims,
    required this.minEdgeWidth,
  });

  final ScrollBehavior parent;
  final SettingsEdgeScrollClaims claims;
  final double minEdgeWidth;

  @override
  Set<PointerDeviceKind> get dragDevices => parent.dragDevices;

  @override
  Set<LogicalKeyboardKey> get pointerAxisModifiers =>
      parent.pointerAxisModifiers;

  @override
  MultitouchDragStrategy getMultitouchDragStrategy(BuildContext context) =>
      parent.getMultitouchDragStrategy(context);

  @override
  TargetPlatform getPlatform(BuildContext context) =>
      parent.getPlatform(context);

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      parent.getScrollPhysics(context);

  @override
  ScrollViewKeyboardDismissBehavior getKeyboardDismissBehavior(
    BuildContext context,
  ) => parent.getKeyboardDismissBehavior(context);

  @override
  GestureVelocityTrackerBuilder velocityTrackerBuilder(BuildContext context) =>
      parent.velocityTrackerBuilder(context);

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => parent.buildOverscrollIndicator(context, child, details);

  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    final Widget restored = ScrollConfiguration(behavior: parent, child: child);
    if (axisDirectionToAxis(details.direction) != Axis.vertical ||
        details.controller == null) {
      return parent.buildScrollbar(context, restored, details);
    }
    return SettingsEdgeScrollbarSlot(
      claims: claims,
      minEdgeWidth: minEdgeWidth,
      parent: parent,
      details: details,
      child: restored,
    );
  }

  @override
  bool shouldNotify(covariant ScrollBehavior oldDelegate) {
    if (oldDelegate is! SettingsEdgeScrollBehavior) {
      return true;
    }
    return oldDelegate.claims != claims ||
        oldDelegate.minEdgeWidth != minEdgeWidth ||
        oldDelegate.parent.runtimeType != parent.runtimeType ||
        parent.shouldNotify(oldDelegate.parent);
  }
}
