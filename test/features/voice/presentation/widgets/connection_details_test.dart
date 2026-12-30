import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/details_popout.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/test_l10n.dart';

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _Modality extends InputModalityNotifier {
  _Modality({required this.touch});

  final bool touch;

  @override
  bool build() => touch;
}

const EngineVideoEncoder _hevc = (codec: EngineVideoCodec.h265, hardware: true);
const EngineVideoEncoder _vp8 = (codec: EngineVideoCodec.vp8, hardware: false);

void main() {
  final FluxerLocalizations l10n = testL10n;

  Future<void> pumpDetails(
    WidgetTester tester, {
    required bool touch,
    VoiceEncoders encoders = kNoVoiceEncoders,
  }) async {
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
          voiceConnectionStatsProvider.overrideWithValue(
            VoiceConnectionStats(currentLatencyMs: 45, encoders: encoders),
          ),
          inputModalityProvider.overrideWith(() => _Modality(touch: touch)),
        ],
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(
            body: Align(child: VoiceConnectionDetailsPopout(onClose: () {})),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text(l10n.voiceConnectionAdvancedStats));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final bool touch in <bool>[true, false]) {
    testWidgets('names the encoders in use, touch: $touch', (tester) async {
      await pumpDetails(
        tester,
        touch: touch,
        encoders: (camera: _vp8, screen: _hevc),
      );
      expect(find.text(l10n.voiceConnectionCameraEncoderLabel), findsOneWidget);
      expect(
        find.text(l10n.voiceConnectionEncoderSoftware('VP8')),
        findsOneWidget,
      );
      expect(find.text(l10n.voiceConnectionScreenEncoderLabel), findsOneWidget);
      expect(
        find.text(l10n.voiceConnectionEncoderHardware('H.265')),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('shows no encoder while nothing is sent', (tester) async {
    await pumpDetails(tester, touch: false);
    expect(find.text(l10n.voiceConnectionCameraEncoderLabel), findsNothing);
    expect(find.text(l10n.voiceConnectionScreenEncoderLabel), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });
}
