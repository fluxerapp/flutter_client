import 'package:fluxer_app/features/ui/input_hold/fluxer_input_hold_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerClearedOnInput extends StatefulWidget {
  const FluxerClearedOnInput({
    required this.active,
    required this.onCleared,
    required this.child,
    super.key,
  });

  final bool active;
  final VoidCallback onCleared;
  final Widget child;

  @override
  State<FluxerClearedOnInput> createState() => _FluxerClearedOnInputState();
}

class _FluxerClearedOnInputState extends State<FluxerClearedOnInput> {
  VoidCallback? _cancel;
  int _armToken = 0;
  bool _armed = false;

  @override
  void dispose() {
    _disarm();
    super.dispose();
  }

  void _disarm() {
    _armToken++;
    _armed = false;
    _cancel?.call();
    _cancel = null;
  }

  void _armSoon() {
    if (_armed) {
      return;
    }
    _armed = true;
    final int token = ++_armToken;
    final GlobalKey? scope = FluxerInputHoldScope.maybeOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || token != _armToken) {
        return;
      }
      _cancel = FluxerInputHoldScope.releaseOnInputOutside(scope, () {
        if (!mounted || token != _armToken) {
          return;
        }
        _cancel = null;
        _armed = false;
        widget.onCleared();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.active) {
      _armSoon();
    } else if (_armed) {
      _disarm();
    }
    return widget.child;
  }
}
