import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';
import 'package:fluxer_app/material_ui.dart';

class NewTabClickArea extends ConsumerWidget {
  const NewTabClickArea({required this.route, required this.child, super.key})
    : resolve = null,
      onOpen = null;

  const NewTabClickArea.resolved({
    required this.resolve,
    required this.child,
    super.key,
  }) : route = null,
       onOpen = null;

  const NewTabClickArea.custom({
    required this.onOpen,
    required this.child,
    super.key,
  }) : route = null,
       resolve = null;

  final String? route;
  final Future<String?> Function()? resolve;
  final VoidCallback? onOpen;
  final Widget child;

  static bool wantsNewTab(int buttons) =>
      buttons == kMiddleMouseButton ||
      buttons == kPrimaryButton && FluxerKeyModifiers.current().controlOrMeta;

  Future<void> _open(WidgetRef ref) async {
    if (onOpen case final VoidCallback onOpen) {
      onOpen();
      return;
    }
    final String? target = route ?? await resolve?.call();
    if (target != null && ref.context.mounted) {
      openRouteInBackgroundTab(ref.container, target);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RawGestureDetector(
      excludeFromSemantics: true,
      gestures: <Type, GestureRecognizerFactory>{
        if (route != null || resolve != null || onOpen != null)
          _NewTabClickRecognizer:
              GestureRecognizerFactoryWithHandlers<_NewTabClickRecognizer>(
                () => _NewTabClickRecognizer(
                  accepts: (int buttons) =>
                      wantsNewTab(buttons) &&
                      context.mounted &&
                      ShellTabStrip.showsTabs(context),
                ),
                (_NewTabClickRecognizer recognizer) =>
                    recognizer.onClick = () => unawaited(_open(ref)),
              ),
      },
      child: child,
    );
  }
}

class _NewTabClickRecognizer extends OneSequenceGestureRecognizer {
  _NewTabClickRecognizer({required bool Function(int buttons) accepts})
    : super(
        allowedButtonsFilter: accepts,
        supportedDevices: const <PointerDeviceKind>{
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
          PointerDeviceKind.stylus,
        },
      );

  VoidCallback? onClick;
  Offset? _down;

  @override
  String get debugDescription => 'new tab click';

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    _down = event.position;
    resolve(GestureDisposition.accepted);
  }

  @override
  void handleEvent(PointerEvent event) {
    final Offset? down = _down;
    if (event is PointerUpEvent &&
        down != null &&
        (event.position - down).distance < kTouchSlop) {
      onClick?.call();
    }
    stopTrackingIfPointerNoLongerDown(event);
  }

  @override
  void rejectGesture(int pointer) => stopTrackingPointer(pointer);

  @override
  void didStopTrackingLastPointer(int pointer) => _down = null;
}
