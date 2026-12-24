import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/device_selection.dart';

void main() {
  late List<String> inputs;
  late List<String> outputs;
  late List<String> outputIds;
  late VoiceDeviceSelection selection;

  setUp(() {
    inputs = <String>[];
    outputs = <String>[];
    outputIds = <String>['speakers', 'headset'];
    selection = VoiceDeviceSelection(
      selectInput: (String id) async => inputs.add(id),
      selectOutput: (String id) async => outputs.add(id),
      outputDeviceIds: () async => outputIds,
    );
  });

  void on(TargetPlatform platform) {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
  }

  test('macOS selects the chosen microphone before capture', () async {
    on(TargetPlatform.macOS);
    await selection.applyInput('usb-mic');
    expect(inputs, <String>['usb-mic']);
  });

  test('macOS returns to the default only after a chosen microphone', () async {
    on(TargetPlatform.macOS);
    await selection.applyInput(null);
    expect(inputs, isEmpty);
    await selection.applyInput('usb-mic');
    await selection.applyInput(null);
    await selection.applyInput(null);
    expect(inputs, <String>['usb-mic', kDefaultVoiceDeviceId]);
  });

  test('other platforms pick the microphone through capture options', () async {
    for (final TargetPlatform platform in <TargetPlatform>[
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.iOS,
      TargetPlatform.android,
    ]) {
      on(platform);
      await selection.applyInput('usb-mic');
    }
    expect(inputs, isEmpty);
  });

  test('desktop returns to the default output after a chosen one', () async {
    on(TargetPlatform.windows);
    await selection.applyOutput(kDefaultVoiceDeviceId);
    expect(outputs, isEmpty);
    await selection.applyOutput('headset');
    await selection.applyOutput(kDefaultVoiceDeviceId);
    expect(outputs, <String>['headset', 'speakers']);
  });

  test('prefers the system default entry when there is one', () async {
    on(TargetPlatform.macOS);
    outputIds = <String>['speakers', kDefaultVoiceDeviceId];
    await selection.applyOutput('speakers');
    await selection.applyOutput(kDefaultVoiceDeviceId);
    expect(outputs, <String>['speakers', kDefaultVoiceDeviceId]);
  });

  test('Android leaves output routing to the native session', () async {
    on(TargetPlatform.android);
    await selection.applyOutput('headset');
    expect(outputs, isEmpty);
  });
}
