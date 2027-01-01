import 'package:flutter/foundation.dart';

class EngineInputLevel extends ValueNotifier<double> {
  EngineInputLevel(this._setMeter) : super(0);

  final void Function({required bool enabled}) _setMeter;

  void report(double level) {
    if (hasListeners) {
      value = level;
    }
  }

  @override
  void addListener(VoidCallback listener) {
    final bool idle = !hasListeners;
    super.addListener(listener);
    if (idle) {
      _setMeter(enabled: true);
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    final bool listened = hasListeners;
    super.removeListener(listener);
    if (listened && !hasListeners) {
      _setMeter(enabled: false);
      value = 0;
    }
  }
}
