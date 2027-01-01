import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

typedef CallNotices = ({
  EngineQualityNotice? quality,
  EngineVideoCodec? softwareEncoder,
});

final callNoticesProvider = NotifierProvider<CallNoticesNotifier, CallNotices>(
  CallNoticesNotifier.new,
);

class CallNoticesNotifier extends Notifier<CallNotices> {
  static const Duration _kRestoredShown = Duration(seconds: 6);
  static const CallNotices _kNone = (quality: null, softwareEncoder: null);

  Timer? _timer;

  @override
  CallNotices build() {
    ref.onDispose(() => _timer?.cancel());
    return _kNone;
  }

  void showQuality(EngineQualityNotice notice) {
    _timer?.cancel();
    _timer = notice == EngineQualityNotice.restored
        ? Timer(_kRestoredShown, dismissQuality)
        : null;
    state = (quality: notice, softwareEncoder: state.softwareEncoder);
  }

  void dismissQuality() {
    _timer?.cancel();
    state = (quality: null, softwareEncoder: state.softwareEncoder);
  }

  void showSoftwareEncoder(EngineVideoCodec codec) =>
      state = (quality: state.quality, softwareEncoder: codec);

  void dismissSoftwareEncoder() =>
      state = (quality: state.quality, softwareEncoder: null);

  void clear() {
    _timer?.cancel();
    if (state != _kNone) {
      state = _kNone;
    }
  }
}
