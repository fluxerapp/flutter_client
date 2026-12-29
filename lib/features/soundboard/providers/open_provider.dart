import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final openSoundboardProvider = NotifierProvider<OpenSoundboard, VoidCallback?>(
  OpenSoundboard.new,
);

class OpenSoundboard extends Notifier<VoidCallback?> {
  @override
  VoidCallback? build() => null;

  void opened(VoidCallback close) {
    if (state != close) {
      state = close;
    }
  }

  void closed(VoidCallback close) {
    if (ref.mounted && state == close) {
      state = null;
    }
  }
}
