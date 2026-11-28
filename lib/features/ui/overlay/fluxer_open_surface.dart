import 'package:flutter/foundation.dart';

class FluxerOpenSurface {
  VoidCallback? activeClose;

  bool closeIfOpen() {
    final VoidCallback? close = activeClose;
    if (close == null) {
      return false;
    }
    close();
    return true;
  }

  Future<void> present(Future<void> Function() show) async {
    try {
      await show();
    } finally {
      activeClose = null;
    }
  }

  Future<void> toggle(Future<void> Function() show) async {
    if (closeIfOpen()) {
      return;
    }
    await show();
  }
}
