import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/microphone_mode_api.g.dart';

const String _kChannel = 'dev.flutter.pigeon.fluxer_voice_native';

void main() {
  final TestDefaultBinaryMessenger messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final List<String> calls = <String>[];

  void answer(String method, Object? value) => messenger.setMockMessageHandler(
    '$_kChannel.MicrophoneModeHostApi.$method',
    (ByteData? _) async {
      calls.add(method);
      return MicrophoneModeHostApi.pigeonChannelCodec.encodeMessage(<Object?>[
        value,
      ]);
    },
  );

  Future<void> change(MicrophoneMode mode) => messenger.handlePlatformMessage(
    '$_kChannel.MicrophoneModeFlutterApi.onChanged',
    MicrophoneModeHostApi.pigeonChannelCodec.encodeMessage(<Object?>[mode]),
    (_) {},
  );

  setUp(() {
    calls.clear();
    answer('watch', MicrophoneMode.standard);
    answer('unwatch', null);
    answer('showPicker', null);
  });

  test('follows the mode until nobody listens', () async {
    final List<MicrophoneMode> modes = <MicrophoneMode>[];
    final StreamSubscription<MicrophoneMode> subscription =
        watchMicrophoneMode().listen(modes.add);
    await pumpEventQueue();
    await change(MicrophoneMode.voiceIsolation);
    await pumpEventQueue();
    expect(modes, <MicrophoneMode>[
      MicrophoneMode.standard,
      MicrophoneMode.voiceIsolation,
    ]);
    await subscription.cancel();
    expect(calls, <String>['watch', 'unwatch']);
  });

  test('opens the system picker', () async {
    await showMicrophoneModePicker();
    expect(calls, <String>['showPicker']);
  });
}
