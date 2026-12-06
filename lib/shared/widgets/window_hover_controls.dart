import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class WindowHoverControls extends ChangeNotifier
    implements ValueListenable<bool> {
  WindowHoverControls({
    required bool focused,
    required bool stayInteractiveWhenUnfocused,
  }) : _focused = focused,
       _wasBlurred = !focused,
       _stayInteractive = stayInteractiveWhenUnfocused {
    _value = _compute();
  }

  static const Duration guardTimeout = Duration(milliseconds: 250);
  static const Duration releaseClearDelay = Duration(milliseconds: 50);
  static const Duration maxGuardTimeout = Duration(seconds: 5);

  bool _focused;
  bool _wasBlurred;
  bool _stayInteractive;
  bool _guard = false;
  bool _pointerInProgress = false;
  Timer? _guardTimer;
  Timer? _releaseTimer;
  Timer? _maxGuardTimer;
  late bool _value;

  @override
  bool get value => _value;

  bool _compute() => (_focused || _stayInteractive) && !_guard;

  void _publish() {
    final bool next = _compute();
    if (next == _value) {
      return;
    }
    _value = next;
    notifyListeners();
  }

  bool get stayInteractive => _stayInteractive;

  set stayInteractive(bool value) {
    if (_stayInteractive == value) {
      return;
    }
    _stayInteractive = value;
    _publish();
  }

  void setFocused(bool focused) {
    _focused = focused;
    if (!focused) {
      _wasBlurred = true;
      _clearGuard();
      _publish();
      return;
    }
    if (_wasBlurred) {
      _beginGuard(pointerInProgress: false);
    }
    _wasBlurred = false;
    _publish();
  }

  void handlePointerDown() {
    if (_wasBlurred || !_focused || _guard) {
      _beginGuard(pointerInProgress: true);
    }
  }

  void handlePointerUp() {
    if (!_guard) {
      return;
    }
    _pointerInProgress = false;
    _guardTimer?.cancel();
    _guardTimer = null;
    _releaseTimer?.cancel();
    _releaseTimer = Timer(releaseClearDelay, _clearGuard);
  }

  void _beginGuard({required bool pointerInProgress}) {
    _releaseTimer?.cancel();
    _releaseTimer = null;
    if (pointerInProgress) {
      _pointerInProgress = true;
    }
    _guard = true;
    _publish();
    _guardTimer?.cancel();
    _guardTimer = Timer(guardTimeout, () {
      _guardTimer = null;
      if (!_pointerInProgress) {
        _clearGuard();
      }
    });
    _maxGuardTimer ??= Timer(maxGuardTimeout, () {
      _maxGuardTimer = null;
      _clearGuard();
    });
  }

  void _cancelTimers() {
    _guardTimer?.cancel();
    _guardTimer = null;
    _releaseTimer?.cancel();
    _releaseTimer = null;
    _maxGuardTimer?.cancel();
    _maxGuardTimer = null;
  }

  void _clearGuard() {
    _cancelTimers();
    _pointerInProgress = false;
    _guard = false;
    _publish();
  }

  @override
  void dispose() {
    _cancelTimers();
    super.dispose();
  }
}

final ValueListenable<bool> _alwaysAllowHover = ValueNotifier<bool>(true);

ValueListenable<bool> windowHoverControlsOf(BuildContext context) =>
    context
        .getInheritedWidgetOfExactType<WindowHoverControlsHost>()
        ?.controls ??
    _alwaysAllowHover;

mixin WindowHoverGate<T extends StatefulWidget> on State<T> {
  ValueListenable<bool>? _hoverGate;

  bool get hoverAllowed => _hoverGate?.value ?? true;

  void attachHoverGate() {
    if (_hoverGate != null) {
      return;
    }
    _hoverGate = windowHoverControlsOf(context)
      ..addListener(_handleHoverGateChanged);
  }

  void detachHoverGate() {
    _hoverGate?.removeListener(_handleHoverGateChanged);
    _hoverGate = null;
  }

  void syncHoverGate({required bool hovered}) {
    if (hovered) {
      attachHoverGate();
    } else {
      detachHoverGate();
    }
  }

  void _handleHoverGateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    detachHoverGate();
    super.dispose();
  }
}

class WindowHoverControlsScope extends ConsumerStatefulWidget {
  const WindowHoverControlsScope({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<WindowHoverControlsScope> createState() =>
      _WindowHoverControlsScopeState();
}

class _WindowHoverControlsScopeState
    extends ConsumerState<WindowHoverControlsScope> {
  AppLifecycleListener? _lifecycle;

  late final WindowHoverControls _controls = WindowHoverControls(
    focused: isFluxerDesktopOs
        ? ref.read(desktopWindowFocusedProvider)
        : _lifecycleFocused(WidgetsBinding.instance.lifecycleState),
    stayInteractiveWhenUnfocused: ref
        .read(appearancePreferencesProvider)
        .stayInteractiveWhenUnfocused,
  );

  static bool _lifecycleFocused(AppLifecycleState? state) =>
      state == null || state == AppLifecycleState.resumed;

  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointer);
    if (!isFluxerDesktopOs) {
      _lifecycle = AppLifecycleListener(
        onStateChange: (AppLifecycleState state) =>
            _controls.setFocused(_lifecycleFocused(state)),
      );
    }
  }

  void _handlePointer(PointerEvent event) {
    if (event is PointerDownEvent) {
      _controls.handlePointerDown();
    } else if (event is PointerUpEvent || event is PointerCancelEvent) {
      _controls.handlePointerUp();
    }
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_handlePointer);
    _lifecycle?.dispose();
    _controls.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isFluxerDesktopOs) {
      ref.listen<bool>(
        desktopWindowFocusedProvider,
        (_, bool focused) => _controls.setFocused(focused),
      );
    }
    ref.listen<bool>(
      appearancePreferencesProvider.select(
        (AppearancePreferencesState s) => s.stayInteractiveWhenUnfocused,
      ),
      (_, bool value) => _controls.stayInteractive = value,
    );
    return WindowHoverControlsHost(controls: _controls, child: widget.child);
  }
}

class WindowHoverControlsHost extends InheritedWidget {
  const WindowHoverControlsHost({
    required this.controls,
    required super.child,
    super.key,
  });

  final ValueListenable<bool> controls;

  @override
  bool updateShouldNotify(WindowHoverControlsHost oldWidget) =>
      controls != oldWidget.controls;
}
