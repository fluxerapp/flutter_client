import 'package:flutter/semantics.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileImageMenuTarget extends StatelessWidget {
  const UserProfileImageMenuTarget({
    required this.onMenu,
    required this.child,
    super.key,
  });

  final ValueChanged<Offset>? onMenu;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ValueChanged<Offset>? onMenu = this.onMenu;
    if (onMenu == null) {
      return child;
    }
    void openAtCenter() => onMenu(contextMenuPositionAtCenter(context));
    return Semantics(
      container: true,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        CustomSemanticsAction(
          label: FluxerLocalizations.of(context).a11yMoreOptions,
        ): openAtCenter,
      },
      child: FluxerGestureDetector(
        cursor: MouseCursor.defer,
        excludeFromSemantics: true,
        onSecondaryTapUp: (TapUpDetails details) =>
            onMenu(details.globalPosition),
        child: child,
      ),
    );
  }
}
