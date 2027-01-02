import 'dart:async';

import 'package:flutter/services.dart';

class StreamRotation {
  bool _turned = false;
  Timer? _release;

  static const Duration _kConfirmDelay = Duration(milliseconds: 500);
  static const Duration _kReleaseDelay = Duration(milliseconds: 500);

  void turnSideways() {
    _release?.cancel();
    _turned = true;
    unawaited(
      SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
        DeviceOrientation.landscapeRight,
        DeviceOrientation.landscapeLeft,
      ]),
    );
  }

  void turnBack() {
    if (!_turned) {
      return;
    }
    _turned = false;
    unawaited(
      SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
        DeviceOrientation.portraitUp,
      ]),
    );
    _release?.cancel();
    _release = Timer(_kConfirmDelay, () {
      unawaited(
        SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]),
      );
      _release = Timer(_kReleaseDelay, () {
        unawaited(
          SystemChrome.setPreferredOrientations(const <DeviceOrientation>[]),
        );
      });
    });
  }
}
