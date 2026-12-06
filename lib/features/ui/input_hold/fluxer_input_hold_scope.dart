import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/material_ui.dart';

typedef _InputTarget = ({Offset? position, Element? focus});

class FluxerInputHoldScope extends InheritedWidget {
  const FluxerInputHoldScope({
    required this.scopeKey,
    required super.child,
    super.key,
  });

  final GlobalKey scopeKey;

  static GlobalKey? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<FluxerInputHoldScope>()
      ?.scopeKey;

  static VoidCallback? releaseOnInputOutside(
    GlobalKey? scope,
    VoidCallback release,
  ) => _InputHoldTracker.instance.releaseOnInputOutside(scope, release);

  @override
  bool updateShouldNotify(FluxerInputHoldScope oldWidget) =>
      oldWidget.scopeKey != scopeKey;
}

class _InputHoldRelease {
  _InputHoldRelease(this.scope, this.release);

  final GlobalKey? scope;
  final VoidCallback release;
}

class _InputHoldTracker {
  _InputHoldTracker._();

  static final _InputHoldTracker instance = _InputHoldTracker._();

  static const Duration _kRecentInput = Duration(milliseconds: 400);

  final Stopwatch _clock = Stopwatch()..start();
  final Set<_InputHoldRelease> _pending = <_InputHoldRelease>{};
  final Map<int, Offset> _downPositions = <int, Offset>{};
  Duration? _lastInputAt;
  _InputTarget? _lastInputTarget;
  _InputTarget? _lastKeyDownTarget;
  bool _tracking = false;

  void _ensureTracking() {
    if (_tracking) {
      return;
    }
    _tracking = true;
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointer);
    HardwareKeyboard.instance.addHandler(_handleKey);
  }

  VoidCallback? releaseOnInputOutside(GlobalKey? scope, VoidCallback release) {
    _ensureTracking();
    final Duration? lastInputAt = _lastInputAt;
    if (lastInputAt != null &&
        _clock.elapsed - lastInputAt < _kRecentInput &&
        _isOutside(scope, _lastInputTarget)) {
      release();
      return null;
    }
    final _InputHoldRelease entry = _InputHoldRelease(scope, release);
    _pending.add(entry);
    return () => _pending.remove(entry);
  }

  Element? _focusedElement() {
    final BuildContext? context = FocusManager.instance.primaryFocus?.context;
    return context is Element ? context : null;
  }

  bool _isTextEntry(Element? focus) {
    if (focus == null || !focus.mounted) {
      return false;
    }
    return focus.widget is EditableText ||
        focus.findAncestorStateOfType<EditableTextState>() != null;
  }

  bool _isOutside(GlobalKey? scope, _InputTarget? target) {
    final BuildContext? scopeContext = scope?.currentContext;
    if (scopeContext == null || target == null) {
      return true;
    }
    final Offset? position = target.position;
    if (position != null) {
      final RenderObject? box = scopeContext.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize) {
        return true;
      }
      final Rect rect = box.localToGlobal(Offset.zero) & box.size;
      return !rect.contains(position);
    }
    final Element? focus = target.focus;
    if (focus == null || !focus.mounted) {
      return true;
    }
    if (identical(focus, scopeContext)) {
      return false;
    }
    bool inside = false;
    focus.visitAncestorElements((Element ancestor) {
      if (identical(ancestor, scopeContext)) {
        inside = true;
        return false;
      }
      return true;
    });
    return !inside;
  }

  void _handlePointer(PointerEvent event) {
    if (event is PointerDownEvent) {
      _downPositions[event.pointer] = event.position;
      _lastInputAt = _clock.elapsed;
      _lastInputTarget = (position: event.position, focus: null);
      return;
    }
    if (event is PointerCancelEvent) {
      _downPositions.remove(event.pointer);
      return;
    }
    if (event is! PointerUpEvent) {
      return;
    }
    final Offset? down = _downPositions.remove(event.pointer);
    if (down == null) {
      return;
    }
    _fire(
      (GlobalKey? scope) =>
          _isOutside(scope, (position: down, focus: null)) &&
          _isOutside(scope, (position: event.position, focus: null)),
    );
  }

  bool _handleKey(KeyEvent event) {
    final Element? focus = _focusedElement();
    final _InputTarget target = (position: null, focus: focus);
    if (event is KeyDownEvent) {
      _lastKeyDownTarget = target;
      if (!_isTextEntry(focus)) {
        _lastInputAt = _clock.elapsed;
        _lastInputTarget = target;
      }
      return false;
    }
    if (event is! KeyUpEvent || _isTextEntry(focus)) {
      return false;
    }
    final _InputTarget? keyDown = _lastKeyDownTarget;
    _fire(
      (GlobalKey? scope) =>
          _isOutside(scope, target) && _isOutside(scope, keyDown),
    );
    return false;
  }

  void _fire(bool Function(GlobalKey? scope) outside) {
    if (_pending.isEmpty) {
      return;
    }
    final List<_InputHoldRelease> due = <_InputHoldRelease>[
      for (final _InputHoldRelease entry in _pending)
        if (outside(entry.scope)) entry,
    ];
    if (due.isEmpty) {
      return;
    }
    _pending.removeAll(due);
    SchedulerBinding.instance.scheduleFrameCallback((_) {
      for (final _InputHoldRelease entry in due) {
        entry.release();
      }
    });
  }
}
