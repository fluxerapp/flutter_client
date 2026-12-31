import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/call_details_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_options.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/call_details.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_card.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../helpers/connection_panel_harness.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

const String _code = '12345 67890 11111 22222 33333 44444';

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
    ConnectionDisplay display = kConnected,
    LocalStreams streams = const LocalStreams(),
    VoiceState self = const VoiceState(userId: '1'),
    OwnPriority priority = OwnPriority.none,
    bool touch = false,
    Widget? child,
  }) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: connectionPanelOverrides(
          privacy: privacy,
          display: display,
          streams: streams,
          self: self,
          priority: priority,
          touch: touch,
        ),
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
    final Finder row = find.bySemanticsLabel(
      RegExp(
        '^(${testL10n.voicePrivacyEncrypted}|'
        '${testL10n.voicePrivacySettingUp})',
      ),
    );
    await tester.ensureVisible(row.first);
    await tester.tap(row.first);
    await tester.pumpAndSettle();
  }

  BorderRadiusGeometry? cardRadius(WidgetTester tester) {
    final Finder box = find.descendant(
      of: find.byType(CallDetailsCard).first,
      matching: find.byType(DecoratedBox),
    );
    return (tester.widget<DecoratedBox>(box.first).decoration as BoxDecoration)
        .borderRadius;
  }

  testWidgets('shows how the call is doing', (WidgetTester tester) async {
    await pump(tester);
    for (final String value in <String>[
      testL10n.voiceDetailsExcellent,
      testL10n.voiceDetailsSmoothHint(testL10n.voiceConnectionLatencyMs(42)),
      testL10n.voiceConnectionLatencyMs(42),
      testL10n.voiceConnectionLatencyMs(45),
      testL10n.voiceStatsPercent('0.4'),
      testL10n.voiceConnectionLatencyMs(6),
    ]) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
    expect(find.bySemanticsLabel(testL10n.voiceStatsPingGraph), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('explains lost audio', (WidgetTester tester) async {
    await pump(
      tester,
      display: const ConnectionDisplay(
        status: ConnectionStatus.connected,
        quality: ConnectionQuality(
          level: 1,
          cause: ConnectionQualityCause.loss,
          pingMs: 60,
          lossPercent: 12,
        ),
      ),
    );
    final String loss = testL10n.voiceStatsPercent('12.0');
    expect(find.text(testL10n.voiceDetailsLossHint(loss)), findsOneWidget);
    expect(find.text(loss), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a failed call says what to do next', (
    WidgetTester tester,
  ) async {
    const ConnectionDisplay failed = ConnectionDisplay(
      status: ConnectionStatus.failed,
      failure: VoiceConnectFailure.refused,
    );
    await pump(tester, display: failed, privacy: null);
    expect(find.text(testL10n.voiceDetailsAdviceRefused), findsOneWidget);
    expect(find.text(testL10n.voiceDiagnosticsCopy), findsOneWidget);
    expect(find.text(testL10n.voiceConnectionPingLabel), findsNothing);
    await pump(
      tester,
      display: failed,
      privacy: null,
      child: const VoiceCallDetails(),
    );
    expect(find.text(testL10n.voiceConnectionRetry), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says how your microphone sends', (WidgetTester tester) async {
    Future<void> shows(VoiceState self, String label, String detail) async {
      await tester.pumpWidget(const SizedBox());
      await pump(tester, self: self);
      expect(find.text(label), findsOneWidget);
      expect(find.text(detail), findsOneWidget);
    }

    await shows(
      const VoiceState(userId: '1'),
      testL10n.voiceDetailsVoiceActivity,
      testL10n.voiceDetailsVoiceActivityHint,
    );
    await shows(
      const VoiceState(userId: '1', selfMute: true),
      testL10n.voiceDetailsVoiceActivity,
      testL10n.voiceDetailsSelfMuted,
    );
    await shows(
      const VoiceState(userId: '1', mute: true, selfMute: true),
      testL10n.voiceMutedByModerators,
      testL10n.voiceDetailsModeratorMuted,
    );
    await shows(
      const VoiceState(userId: '1', deaf: true),
      testL10n.voiceDeafenedByModerators,
      testL10n.voiceDetailsModeratorDeafened,
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('lists what you share', (WidgetTester tester) async {
    await pump(
      tester,
      streams: const LocalStreams(
        camera: true,
        screen: true,
        source: StreamSource.window,
      ),
    );
    expect(find.text(testL10n.voiceDetailsStreamingWindow), findsOneWidget);
    expect(find.text(testL10n.voiceDetailsStreamAudioNone), findsOneWidget);
    expect(find.text(testL10n.voiceDetailsCamera), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('counts the people you verified', (WidgetTester tester) async {
    await pump(
      tester,
      privacy: const CallPrivacy(
        code: _code,
        people: <PersonPrivacy>[
          PersonPrivacy(
            connectionId: 'a',
            userId: '2',
            publicKey: 'x',
            isVerified: true,
          ),
          PersonPrivacy(connectionId: 'b', userId: '3', publicKey: 'y'),
        ],
      ),
    );
    expect(find.text(testL10n.voiceDetailsVerified(1, 2)), findsOneWidget);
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

  testWidgets('says that nobody else is here yet', (WidgetTester tester) async {
    await pump(tester, privacy: const CallPrivacy(code: _code, isAlone: true));
    expect(find.text(testL10n.voicePrivacyEncrypted), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyAlone), findsOneWidget);
    await openPrivacy(tester);
    expect(find.text(testL10n.voicePrivacyEncrypted), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyAloneHint), findsOneWidget);
    expect(find.text(testL10n.voicePrivacyCode), findsNothing);
    expect(find.text('67890'), findsNothing);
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
    final BuildContext card = tester.element(
      find.byType(CallDetailsCard).first,
    );
    expect(cardRadius(tester), card.layout.radiusLg);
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
    final BuildContext card = tester.element(
      find.byType(CallDetailsCard).first,
    );
    expect(cardRadius(tester), card.layout.radiusXxl);
    await openPrivacy(tester);
    await tester.pumpAndSettle();
    expect(find.text('67890'), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('phones show voice activity only when you can speak', (
    WidgetTester tester,
  ) async {
    const Widget sheet = VoiceCallDetails();
    final Finder activity = find.text(testL10n.voiceDetailsVoiceActivity);
    await pump(
      tester,
      touch: true,
      child: sheet,
      priority: OwnPriority.available,
    );
    expect(find.text(testL10n.voiceAudioProcessing), findsOneWidget);
    expect(activity, findsOneWidget);
    expect(find.text(testL10n.voiceDetailsPriority), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await pump(
      tester,
      touch: true,
      child: sheet,
      self: const VoiceState(userId: '1', suppress: true),
    );
    expect(find.text(testL10n.voiceAudioProcessing), findsOneWidget);
    expect(activity, findsNothing);
    await releaseTestWidgetTree(tester);
  });

  for (final bool touch in <bool>[true, false]) {
    testWidgets('audio processing fits the device, touch: $touch', (
      WidgetTester tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = touch ? const Size(390, 700) : const Size(1200, 900);
      addTearDown(tester.view.reset);
      await pump(
        tester,
        touch: touch,
        child: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => unawaited(showVoiceAudioProcessingModal(context)),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final Finder options = find.byType(VoiceAudioProcessingOptions);
      expect(options, findsOneWidget);
      expect(FluxerBottomSheet.isInSheet(tester.element(options)), touch);
      await releaseTestWidgetTree(tester);
    });
  }

  testWidgets('the privacy view leads back', (WidgetTester tester) async {
    await pump(tester);
    await openPrivacy(tester);
    expect(find.text(testL10n.voiceDetailsAudio.toUpperCase()), findsNothing);
    await tester.tap(find.text(testL10n.voiceDetailsPrivacy));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceDetailsAudio.toUpperCase()), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a stage has no privacy', (WidgetTester tester) async {
    await pump(tester, privacy: null);
    expect(find.text(testL10n.voiceDetailsPrivacy.toUpperCase()), findsNothing);
    await releaseTestWidgetTree(tester);
  });
}
