import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/call_details_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/call_details.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/rtc_regions_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

const String _code = '12345 67890 11111 22222 33333 44444';

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(isConnected: true);
}

Widget _fullSize(Widget child) => Builder(
  builder: (BuildContext context) => MediaQuery(
    data: MediaQueryData.fromView(
      View.of(context),
    ).copyWith(disableAnimations: true),
    child: child,
  ),
);

void main() {
  Future<void> pump(
    WidgetTester tester, {
    CallPrivacy? privacy = const CallPrivacy(code: _code),
    VoiceConnectionStats stats = const VoiceConnectionStats(
      currentLatencyMs: 42,
      latencyHistory: <int>[40, 50, 42],
      quality: EngineCallQuality(
        packetLoss: 0.5,
        audioDropouts: 0,
        audioDelayMs: 96,
        video: EngineVideoQuality(
          freezes: 3,
          delayMicros: 1000000,
          squaredDelay: 33333333333,
        ),
      ),
    ),
    bool touch = false,
    Widget? child,
  }) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          inputModalityOverride(touch: touch),
          voiceSessionProvider.overrideWith(_Session.new),
          voiceConnectionStatsProvider.overrideWithValue(stats),
          callPrivacyProvider.overrideWithValue(privacy),
          voiceRtcRegionsProvider.overrideWith(
            (_) => const <RtcRegionResponse>[],
          ),
        ],
        child: _fullSize(
          Scaffold(
            body: Center(child: child ?? VoiceCallDetails(onClose: () {})),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> openPrivacy(WidgetTester tester) async {
    await tester.tap(find.text(testL10n.voiceDetailsPrivacy));
    await tester.pump();
  }

  testWidgets('shows how the call is doing', (WidgetTester tester) async {
    await pump(tester);
    for (final String value in <String>[
      testL10n.voiceConnectionLatencyMs(42),
      testL10n.voiceConnectionLatencyMs(44),
      testL10n.voiceStatsPercent('0.5'),
      testL10n.voiceStatsPercent('0.0'),
      testL10n.voiceConnectionLatencyMs(96),
      testL10n.voiceStatsFramerate(30),
      '3',
    ]) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
    expect(find.text(testL10n.voiceStatsUnavailable), findsOneWidget);
    expect(find.bySemanticsLabel(testL10n.voiceStatsPingGraph), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('leaves out video while there is none', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      stats: const VoiceConnectionStats(quality: EngineCallQuality()),
    );
    expect(find.text(testL10n.voiceStatsVideoFreezes), findsNothing);
    expect(find.text(testL10n.voiceStatsPingGraphEmpty), findsOneWidget);
    expect(find.text(testL10n.voiceStatsAudioDelay), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the code can be read out and copied', (
    WidgetTester tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
        return null;
      },
    );
    await pump(tester);
    await openPrivacy(tester);
    expect(find.text(testL10n.voicePrivacyEncrypted), findsOneWidget);
    expect(find.text('67890'), findsOneWidget);
    expect(find.bySemanticsLabel(_code.split(' ').join(', ')), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(testL10n.voicePrivacyCopyCode));
    await tester.pump();
    expect(copied, _code);
    expect(find.bySemanticsLabel(testL10n.giftSettingsCopied), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    expect(
      find.bySemanticsLabel(testL10n.voicePrivacyCopyCode),
      findsOneWidget,
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says that encryption is being set up', (
    WidgetTester tester,
  ) async {
    await pump(tester, privacy: const CallPrivacy());
    await openPrivacy(tester);
    expect(find.text(testL10n.voicePrivacySettingUp), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyCodeWaiting), findsOneWidget);
    expect(find.bySemanticsLabel(testL10n.voicePrivacyCopyCode), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('lists the screen shares with their codes', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      privacy: const CallPrivacy(
        code: _code,
        sharesPreviews: true,
        streams: <StreamPrivacy>[
          StreamPrivacy(
            connectionId: 'a',
            userId: '10',
            state: StreamPrivacyState.noViewers,
          ),
          StreamPrivacy(
            connectionId: 'b',
            userId: '11',
            state: StreamPrivacyState.notWatched,
          ),
          StreamPrivacy(
            connectionId: 'c',
            userId: '12',
            state: StreamPrivacyState.code,
            code: '99999 88888 77777 66666 55555 44440',
          ),
        ],
      ),
    );
    await openPrivacy(tester);
    expect(find.text(testL10n.voicePrivacyStreamNoViewers), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyStreamNotWatched), findsOneWidget);
    expect(find.text('99999'), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyPreviewsNote), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('opens in the popout above the voice status', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      child: FluxerPopout(
        position: FluxerPopoutPosition.above,
        anchorBuilder: (_, VoidCallback toggle) =>
            TextButton(onPressed: toggle, child: const Text('open')),
        contentBuilder: (_, VoidCallback close) =>
            VoiceCallDetails(onClose: close),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(VoiceCallDetails)).width, 320);
    await openPrivacy(tester);
    expect(find.text('67890'), findsOneWidget);
    await tester.tap(
      find.bySemanticsLabel(
        const DefaultMaterialLocalizations().closeButtonTooltip,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(VoiceCallDetails), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('opens as a sheet on phones', (WidgetTester tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 700);
    addTearDown(tester.view.reset);
    await pump(
      tester,
      touch: true,
      child: Builder(
        builder: (BuildContext context) => TextButton(
          onPressed: () => unawaited(showCallDetailsSheet(context)),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceDetailsOpen), findsOneWidget);
    expect(find.text(testL10n.voiceStatsPacketLoss), findsOneWidget);
    await openPrivacy(tester);
    await tester.pumpAndSettle();
    expect(find.text('67890'), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a stage has no privacy tab', (WidgetTester tester) async {
    await pump(tester, privacy: null);
    expect(find.text(testL10n.voiceDetailsPrivacy), findsNothing);
    expect(find.text(testL10n.voiceConnectionTitle), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });
}
