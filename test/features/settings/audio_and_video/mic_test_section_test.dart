import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_mic_test_section.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

class _Expects extends ExpectsEngine {
  @override
  bool build() => true;
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  void join() => state = state.copyWith(isConnected: true, channelId: '2');
}

void main() {
  late FakeBackend backend;

  Future<ProviderContainer> start(WidgetTester tester) async {
    backend = FakeBackend();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          expectsEngineProvider.overrideWith(_Expects.new),
          engineClientProvider.overrideWith(
            (Ref ref) =>
                Future<EngineClient?>.value(EngineClient(backend, FakeHost())),
          ),
          voiceSessionProvider.overrideWith(_Session.new),
        ],
        child: const Material(child: VoiceMicTestSection()),
      ),
    );
    await tester.tap(
      find.bySemanticsLabel(testL10n.audioAndVideoMicTestStartLabel),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(VoiceMicTestSection)),
    );
  }

  double level(WidgetTester tester) =>
      tester.widget<AudioLevelMeter>(find.byType(AudioLevelMeter)).level;

  Map<String, Object?> microphone() =>
      backend.sent('set_mic_test').last['microphone']! as Map<String, Object?>;

  testWidgets('the engine runs the test and follows the settings', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await start(tester);
    expect(microphone()['enabled'], isTrue);
    expect(microphone()['muted'], isFalse);
    backend.emit('input_level', <String, Object?>{'level': 0.7});
    await tester.pump();
    expect(level(tester), 0.7);
    await container.read(voiceSettingsProvider.notifier).setInputVolume(200);
    await tester.pumpAndSettle();
    expect(microphone()['gain'], closeTo(4, 0.001));
    await tester.tap(
      find.bySemanticsLabel(testL10n.audioAndVideoMicTestStopLabel),
    );
    await tester.pumpAndSettle();
    expect(backend.sent('stop_mic_test'), hasLength(1));
    expect(level(tester), 0);
    semantics.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('a call or a lost microphone ends the test', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await start(tester);
    (container.read(voiceSessionProvider.notifier) as _Session).join();
    await tester.pumpAndSettle();
    expect(backend.sent('stop_mic_test'), hasLength(1));
    await tester.pumpWidget(const SizedBox());
    await start(tester);
    backend.emit('audio_fault', <String, Object?>{'fault': 'microphone'});
    await tester.pumpAndSettle();
    expect(backend.sent('stop_mic_test'), hasLength(1));
    semantics.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('leaving the page ends the test', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await start(tester);
    await tester.pumpWidget(const SizedBox());
    expect(backend.sent('stop_mic_test'), hasLength(1));
    semantics.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
