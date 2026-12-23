import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/portal_setup.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_settings_view_provider.dart';
import 'package:fluxer_app/features/voice/services/linux_screen_audio_router.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/pump_fluxer_app.dart';

void main() {
  const VoiceSettingsState saved = VoiceSettingsState(
    streamingMode: StreamingMode.screenshare,
    screenshareResolution: ScreenshareResolution.ultra,
    videoFrameRate: 60,
    shareScreenAudio: true,
  );
  late Future<VoiceSettingsState?> result;
  Future<void> open(WidgetTester tester, {bool portuguese = false}) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        locale: portuguese ? const Locale('pt', 'BR') : const Locale('en'),
        overrides: [
          screenShareEffectiveCapsProvider.overrideWithValue(
            VideoQualityCaps.base,
          ),
        ],
        child: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                result = showPortalScreenShareSetup(
                  context,
                  settings: saved,
                  listPlaybackApps: () async => const <LinuxAudioPlaybackApp>[
                    LinuxAudioPlaybackApp(
                      key: 'bin:firefox',
                      displayName: 'Mozilla Firefox',
                    ),
                  ],
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  testWidgets('loopback requires opt-in even if it was shared last time', (
    WidgetTester tester,
  ) async {
    await open(tester);
    expect(
      tester.widget<FluxerToggleSwitch>(find.byType(FluxerToggleSwitch)).value,
      isFalse,
    );
    expect(find.textContaining('other apps'), findsOneWidget);
    await tester.tap(find.text('Choose a screen or window'));
    await tester.pumpAndSettle();
    final VoiceSettingsState? confirmed = await result;
    expect(confirmed?.shareScreenAudio, isFalse);
    expect(confirmed?.streamingMode, StreamingMode.screenshare);
    expect(saved.shareScreenAudio, isTrue);
  });

  testWidgets('cancel discards the selected mode and system audio', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Gaming'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(FluxerToggleSwitch));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FluxerToggleSwitch));
    await tester.pumpAndSettle();
    expect(
      tester.widget<FluxerToggleSwitch>(find.byType(FluxerToggleSwitch)).value,
      isTrue,
    );
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets(
    'custom mode shows only permitted settings in Brazilian Portuguese',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await open(tester, portuguese: true);
      await tester.tap(find.text('Personalizado'));
      await tester.pumpAndSettle();
      final resolution = tester
          .widget<FluxerSettingsCompactSelectRow<ScreenshareResolution>>(
            find.byType(FluxerSettingsCompactSelectRow<ScreenshareResolution>),
          );
      final rate = tester.widget<FluxerSettingsCompactSelectRow<int>>(
        find.byType(FluxerSettingsCompactSelectRow<int>),
      );
      expect(resolution.value, ScreenshareResolution.medium);
      expect(resolution.items.map((item) => item.value), [
        ScreenshareResolution.low480p,
        ScreenshareResolution.medium,
      ]);
      expect(rate.value, 30);
      expect(rate.items.map((item) => item.value), [15, 30]);
      await tester.tap(find.text('Compartilhar áudio do sistema'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Escolher tela ou janela'));
      await tester.pumpAndSettle();
      final VoiceSettingsState? confirmed = await result;
      expect(confirmed?.streamingMode, StreamingMode.custom);
      expect(confirmed?.shareScreenAudio, isTrue);
    },
  );
}
