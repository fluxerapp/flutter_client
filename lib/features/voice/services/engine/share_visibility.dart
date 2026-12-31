import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/services/session/foreground_gate.dart';

class ShareVisibility {
  ShareVisibility(this._gate, {required this.onHidden});

  static const Duration _kHiddenFor = Duration(seconds: 1);

  final ForegroundGate _gate;
  final VoidCallback onHidden;
  bool _hidden = false;
  bool _sharing = false;
  Timer? _timer;

  void setVisible({required bool visible}) {
    if (_hidden == visible) {
      _hidden = !visible;
      _sync();
    }
  }

  void setSharing({required bool sharing}) {
    if (_sharing == sharing) {
      return;
    }
    _sharing = sharing;
    if (!sharing) {
      _hidden = false;
    }
    _sync();
  }

  void reset() {
    _sharing = false;
    _hidden = false;
    _sync();
  }

  void _sync() {
    _timer?.cancel();
    _timer = null;
    _gate.cancel(this);
    if (_hidden && _sharing) {
      _timer = Timer(_kHiddenFor, () => _gate.run(this, onHidden));
    }
  }
}
