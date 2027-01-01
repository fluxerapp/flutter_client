import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_and_video/input_and_output_settings.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_options.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/input_channel_count_provider.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

class _Expects extends ExpectsEngine {
  _Expects({required this.engine});

  final bool engine;

  @override
  bool build() => engine;
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _Devices extends VoiceMediaDevices {
  @override
  VoiceMediaDevicesState build() => const VoiceMediaDevicesState(
    audioInputs: <VoiceMediaDeviceOption>[
      VoiceMediaDeviceOption(deviceId: 'interface', label: 'Interface'),
    ],
    audioOutputs: <VoiceMediaDeviceOption>[
      VoiceMediaDeviceOption(deviceId: 'speakers', label: 'Speakers'),
    ],
  );

  @override
  Future<void> refresh() async {}
}

void main() {
  late ProviderContainer container;

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    bool engine = true,
    int channels = 2,
    Future<void> Function(VoiceSettings settings)? prepare,
  }) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          expectsEngineProvider.overrideWith(() => _Expects(engine: engine)),
          inputChannelCountProvider.overrideWith((Ref ref) => channels),
          voiceMediaDevicesProvider.overrideWith(_Devices.new),
          voiceSessionProvider.overrideWith(_Session.new),
        ],
        child: Material(child: SingleChildScrollView(child: child)),
      ),
    );
    container = ProviderScope.containerOf(tester.element(find.byWidget(child)));
    await prepare?.call(container.read(voiceSettingsProvider.notifier));
    await tester.pumpAndSettle();
  }

  VoiceSettingsState settings() => container.read(voiceSettingsProvider);

  Future<void> choose(WidgetTester tester, String from, String to) async {
    await tester.tap(find.text(from).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(to).last);
    await tester.pumpAndSettle();
  }

  testWidgets('Windows offers its effects and a stream output', (
    WidgetTester tester,
  ) async {
    await pump(tester, const VoiceInputAndOutputSettings());
    expect(find.text(testL10n.audioAndVideoInputChannelsLabel), findsNothing);
    await tester.tap(find.text(testL10n.audioAndVideoWindowsEffectsLabel));
    await tester.pumpAndSettle();
    expect(settings().usesSystemEffects, isTrue);
    expect(engineCapture(settings()).systemEffects, isTrue);
    await choose(
      tester,
      testL10n.audioAndVideoStreamOutputSameAsVoice,
      'Speakers',
    );
    expect(settings().streamOutputDeviceId, 'speakers');
    expect(settings().outputDeviceId, kDefaultVoiceDeviceId);
    await container
        .read(voiceSettingsProvider.notifier)
        .setInputDeviceId('interface');
    expect(settings().usesSystemEffects, isFalse);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('an interface with many channels gets a picker', (
    WidgetTester tester,
  ) async {
    await pump(tester, const VoiceInputAndOutputSettings(), channels: 4);
    expect(find.text(testL10n.audioAndVideoStreamOutputLabel), findsNothing);
    expect(find.text(testL10n.audioAndVideoWindowsEffectsLabel), findsNothing);
    await choose(
      tester,
      testL10n.audioAndVideoInputChannelFirstTwo,
      testL10n.audioAndVideoInputChannelSecond,
    );
    expect(settings().activeInputChannels, EngineInputChannels.second);
    await choose(
      tester,
      testL10n.audioAndVideoInputChannelSecond,
      testL10n.audioAndVideoInputChannelFirstTwo,
    );
    expect(settings().inputChannels, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('the older voice systems keep only the device pickers', (
    WidgetTester tester,
  ) async {
    await pump(tester, const VoiceInputAndOutputSettings(), engine: false);
    expect(find.text(testL10n.audioAndVideoOutputDeviceLabel), findsOneWidget);
    expect(find.text(testL10n.audioAndVideoStreamOutputLabel), findsNothing);
    expect(find.text(testL10n.audioAndVideoWindowsEffectsLabel), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('a stereo microphone turns the noise filter off', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      const VoiceAudioProcessingOptions(),
      prepare: (VoiceSettings settings) async {
        await settings.setVoiceProcessingMode(VoiceProcessingMode.custom);
        await settings.setNoiseSuppressionBackend(
          NoiseSuppressionBackend.rnnoise,
        );
        await settings.setAutoGainControl(value: false);
      },
    );
    final Finder stereo = find.text(
      testL10n.audioAndVideoStereoMicrophoneLabel,
    );
    expect(stereo, findsNothing);
    await container
        .read(voiceSettingsProvider.notifier)
        .setEchoCancellation(value: false);
    await tester.pumpAndSettle();
    expect(stereo, findsOneWidget);
    expect(find.text('RNNoise'), findsOneWidget);
    await container
        .read(voiceSettingsProvider.notifier)
        .setStereoMicrophone(value: true);
    await tester.pumpAndSettle();
    expect(engineCapture(settings()).stereo, isTrue);
    expect(find.text('RNNoise'), findsNothing);
    expect(
      find.text(testL10n.audioAndVideoNoiseSuppressionStereo),
      findsOneWidget,
    );
    expect(settings().noiseSuppressionBackend, NoiseSuppressionBackend.rnnoise);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('phones are not offered stereo', (WidgetTester tester) async {
    debugSetFluxerRuntimeMobileFormFactor(value: true);
    addTearDown(() => debugSetFluxerRuntimeMobileFormFactor(value: null));
    await pump(
      tester,
      const VoiceAudioProcessingOptions(),
      prepare: (VoiceSettings settings) async {
        await settings.setVoiceProcessingMode(VoiceProcessingMode.studio);
        await settings.setStereoMicrophone(value: true);
      },
    );
    expect(
      find.text(testL10n.audioAndVideoStereoMicrophoneLabel),
      findsNothing,
    );
    expect(engineCapture(settings()).stereo, isFalse);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
