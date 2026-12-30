import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/input_level_meter.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Session extends VoiceSession {
  _Session(this.transport);

  final EngineTransport transport;

  @override
  VoiceSessionState build() => VoiceSessionState(
    isConnected: true,
    channelId: '2',
    transport: transport,
  );
}

void main() {
  testWidgets('the meter shows the microphone of an engine call', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final FakeBackend backend = FakeBackend();
    final EngineTransport transport = EngineTransport(
      client: EngineClient(backend, FakeHost()),
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: FakeStreamGateway(),
    )..call.connect();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(() => _Session(transport)),
        ],
        child: const Center(
          child: SizedBox(width: 240, child: VoiceInputLevelMeter()),
        ),
      ),
    );
    expect(backend.sent('set_input_meter').last['enabled'], isTrue);
    double level() =>
        tester.widget<AudioLevelMeter>(find.byType(AudioLevelMeter)).level;
    expect(level(), 0);
    backend.emit('input_level', <String, Object?>{'level': 0.6});
    await tester.pump();
    expect(level(), 0.6);
    expect(
      tester.getSemantics(find.bySemanticsLabel(testL10n.voiceMenuInputLevel)),
      isSemantics(value: testL10n.settingsA11yLevelMedium),
    );
    await tester.pumpWidget(const SizedBox());
    expect(backend.sent('set_input_meter').last['enabled'], isFalse);
    semantics.dispose();
  });
}
