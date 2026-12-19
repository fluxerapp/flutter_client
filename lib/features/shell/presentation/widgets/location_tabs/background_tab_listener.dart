import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/material_ui.dart';

class BackgroundTabListener extends ConsumerWidget {
  const BackgroundTabListener({
    required this.child,
    required this.route,
    super.key,
  });

  final Widget child;
  final String? route;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Listener(
    onPointerDown: (PointerDownEvent event) {
      final String? target = route;
      if (target != null && event.buttons == kMiddleMouseButton) {
        openRouteInBackgroundTab(ref, target);
      }
    },
    child: child,
  );
}
