import 'package:flutter/foundation.dart';

class NativeDownloadsToggle {
  NativeDownloadsToggle._();

  static final ValueNotifier<int> _requests = ValueNotifier<int>(0);
  static int _hosts = 0;

  static bool request() {
    if (_hosts == 0) {
      return false;
    }
    _requests.value++;
    return true;
  }

  static void attach(VoidCallback listener) {
    _hosts++;
    _requests.addListener(listener);
  }

  static void detach(VoidCallback listener) {
    _hosts--;
    _requests.removeListener(listener);
  }
}
