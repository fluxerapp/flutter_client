import 'package:fluxer_app/features/ui/input_hold/fluxer_input_hold_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerHeldUntilInput extends StatefulWidget {
  const FluxerHeldUntilInput({
    required this.value,
    required this.builder,
    this.immediate = false,
    super.key,
  });

  final Object? value;
  final bool immediate;
  final Widget Function(BuildContext context, Object? shown) builder;

  @override
  State<FluxerHeldUntilInput> createState() => _FluxerHeldUntilInputState();
}

class _FluxerHeldUntilInputState extends State<FluxerHeldUntilInput> {
  Object? _shown;
  VoidCallback? _cancel;
  int _armToken = 0;
  bool _armed = false;

  @override
  void initState() {
    super.initState();
    _shown = widget.value;
  }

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
        setState(() {
          _cancel = null;
          _armed = false;
          _shown = widget.value;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final Object? value = widget.value;
    final bool held = !widget.immediate && (value == null) != (_shown == null);
    if (held) {
      _armSoon();
    } else {
      _shown = value;
      if (_armed) {
        _disarm();
      }
    }
    return widget.builder(context, held ? _shown : value);
  }
}
