import 'dart:async';

import 'package:fluxer_voice_native/src/microphone_mode_api.g.dart';

export 'package:fluxer_voice_native/src/microphone_mode_api.g.dart'
    show MicrophoneMode;

Future<void> showMicrophoneModePicker() => MicrophoneModeHostApi().showPicker();

Stream<MicrophoneMode> watchMicrophoneMode() {
  final MicrophoneModeHostApi api = MicrophoneModeHostApi();
  late final StreamController<MicrophoneMode> modes;
  modes = StreamController<MicrophoneMode>(
    onListen: () async {
      MicrophoneModeFlutterApi.setUp(_Listener(modes.add));
      try {
        final MicrophoneMode current = await api.watch();
        if (modes.hasListener) {
          modes.add(current);
        }
      } on Object catch (error, stackTrace) {
        modes.addError(error, stackTrace);
      }
    },
    onCancel: () {
      MicrophoneModeFlutterApi.setUp(null);
      return api.unwatch();
    },
  );
  return modes.stream;
}

class _Listener implements MicrophoneModeFlutterApi {
  const _Listener(this._changed);

  final void Function(MicrophoneMode mode) _changed;

  @override
  void onChanged(MicrophoneMode mode) => _changed(mode);
}
