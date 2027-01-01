import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/call_details.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/connection_panel.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/connection_panel_harness.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

void main() {
  Future<ProviderContainer> pump(
    WidgetTester tester,
    List<Override> overrides,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1200, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: overrides,
        child: const MediaQuery(
          data: MediaQueryData(size: Size(1200, 800), disableAnimations: true),
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(width: 330, child: VoiceConnectionPanel()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(
      tester.element(find.byType(VoiceConnectionPanel)),
    );
  }

  const ConnectionDisplay failed = ConnectionDisplay(
    status: ConnectionStatus.failed,
    failure: VoiceConnectFailure.mediaUnreachable,
  );

  PanelSession failedSession() => PanelSession(
    const VoiceSessionState(
      connectFailed: true,
      connectFailedTarget: VoiceConnectFailedTarget(
        channelId: 'c1',
        guildId: 'g1',
        failure: VoiceConnectFailure.mediaUnreachable,
      ),
    ),
  );

  testWidgets('shows the call and its controls', (WidgetTester tester) async {
    final PanelSession session = PanelSession();
    await pump(tester, connectionPanelOverrides(session: session));
    expect(find.text(testL10n.voicePanelConnected), findsOneWidget);
    expect(find.text('General / Fluxer HQ'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(testL10n.voicePanelTurnOnCamera));
    await tester.tap(find.bySemanticsLabel(testL10n.voiceControlDisconnect));
    await tester.pump();
    expect(session.log, <String>['camera', 'leave']);
    expect(find.bySemanticsLabel(testL10n.soundboardTitle), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says so when the connection is poor', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      connectionPanelOverrides(
        display: const ConnectionDisplay(
          status: ConnectionStatus.connected,
          quality: ConnectionQuality(level: 1, pingMs: 400),
        ),
      ),
    );
    expect(find.text(testL10n.voicePanelPoorConnection), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a failed call gives the reason, a retry and a way out', (
    WidgetTester tester,
  ) async {
    final PanelSession session = failedSession();
    await pump(
      tester,
      connectionPanelOverrides(session: session, display: failed),
    );
    expect(find.text(testL10n.voicePanelFailedNoRoute), findsOneWidget);
    expect(find.text(testL10n.voicePanelReasonNoRoute), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        '${testL10n.voicePanelFailedNoRoute}, General / Fluxer HQ, '
        '${testL10n.voicePanelReasonNoRoute}',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.voiceConnectionRetry));
    await tester.tap(find.bySemanticsLabel(testL10n.voiceConnectionDismiss));
    expect(session.log, <String>['retry', 'dismiss']);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a screen share gets its own row', (WidgetTester tester) async {
    final PanelSettings settings = PanelSettings();
    await pump(
      tester,
      connectionPanelOverrides(
        settings: settings,
        streams: const LocalStreams(
          screen: true,
          camera: true,
          audio: StreamAudio.shared,
          sourceName: 'Figma',
        ),
      ),
    );
    expect(find.text(testL10n.voicePanelStreaming), findsOneWidget);
    expect(
      find.text(testL10n.voicePanelSourceAndCamera('Figma')),
      findsOneWidget,
    );
    await tester.tap(find.bySemanticsLabel(testL10n.voicePanelMuteStreamAudio));
    expect(settings.state.shareAudioMuted, isTrue);
    expect(
      find.bySemanticsLabel(testL10n.voiceParticipantMenuStopStreaming),
      findsOneWidget,
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('media buttons are off without permission', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final PanelSession session = PanelSession();
    await pump(
      tester,
      connectionPanelOverrides(session: session, canStream: false),
    );
    final Finder camera = find.bySemanticsLabel(
      testL10n.voiceControlVideoNoPermission,
    );
    expect(
      tester.getSemantics(camera),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
    );
    await tester.tap(camera, warnIfMissed: false);
    expect(session.log, isEmpty);
    semantics.dispose();
    await releaseTestWidgetTree(tester);
  });

  testWidgets('listeners in a stage can raise their hand instead', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pump(
      tester,
      connectionPanelOverrides(
        display: const ConnectionDisplay(
          status: ConnectionStatus.connected,
          stageRole: StageRole.audience,
        ),
      ),
    );
    expect(find.text(testL10n.stageRoleListening), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.voicePanelTurnOnCamera),
      findsNothing,
    );
    await tester.tap(find.text(testL10n.stageRequestToSpeak));
    await tester.pump();
    expect(container.read(toastProvider), hasLength(1));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says when you speak with priority', (WidgetTester tester) async {
    await pump(tester, connectionPanelOverrides(priority: OwnPriority.active));
    expect(
      find.bySemanticsLabel(RegExp(testL10n.voicePanelPriorityOn)),
      findsOneWidget,
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('keeps its last look while the call goes away', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pump(
      tester,
      connectionPanelOverrides(),
    );
    (container.read(connectionDisplayProvider.notifier) as PanelDisplay).shown =
        null;
    await tester.pump();
    expect(find.text(testL10n.voicePanelConnected), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the details open above it and close with the call', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pump(
      tester,
      connectionPanelOverrides(),
    );
    await tester.tap(find.text(testL10n.voicePanelConnected));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceDetailsExcellent), findsOneWidget);
    expect(
      tester.getBottomLeft(find.byType(VoiceCallDetails)).dy,
      lessThan(tester.getTopLeft(find.byType(VoiceConnectionPanel)).dy),
    );
    (container.read(connectionDisplayProvider.notifier) as PanelDisplay).shown =
        null;
    await tester.pumpAndSettle();
    expect(find.byType(VoiceCallDetails), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('touch screens get larger buttons', (WidgetTester tester) async {
    await pump(tester, connectionPanelOverrides(touch: true));
    for (final String label in <String>[
      testL10n.voicePanelTurnOnCamera,
      testL10n.voiceControlDisconnect,
    ]) {
      expect(
        tester.getSize(find.bySemanticsLabel(label)).height,
        greaterThanOrEqualTo(44),
        reason: label,
      );
    }
    await releaseTestWidgetTree(tester);
  });
}
