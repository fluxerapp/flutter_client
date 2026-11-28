import 'dart:async';

import 'package:fluxer_app/features/members/presentation/menus/role_context_menu.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class RoleMenuRegion extends StatelessWidget {
  const RoleMenuRegion({
    required this.roleId,
    required this.child,
    this.roleName,
    this.actions = const RoleMenuActions(),
    super.key,
  });

  final String? roleId;
  final String? roleName;
  final Widget child;
  final RoleMenuActions actions;

  void _open(BuildContext context, Offset position) {
    final String? id = roleId;
    if (id == null) {
      return;
    }
    unawaited(
      showRoleContextMenu(
        context,
        position: position,
        roleId: id,
        roleName: roleName,
        actions: actions,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (roleId == null) {
      return child;
    }
    final bool desktop = usesDesktopPointerUi(context);
    return FluxerGestureDetector(
      behavior: HitTestBehavior.opaque,
      cursor: MouseCursor.defer,
      onSecondaryTapUp: desktop
          ? (TapUpDetails details) => _open(context, details.globalPosition)
          : null,
      onLongPressStart: desktop
          ? null
          : (LongPressStartDetails details) =>
                _open(context, details.globalPosition),
      child: child,
    );
  }
}
