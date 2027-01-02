import 'dart:ui' show SemanticsAction;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/ended_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/participants_pane.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../../helpers/stream_view_harness.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  Future<void> watchMira(CallPage page) async {
    await page.tester.tap(find.text(testL10n.voiceWatchStream).first);
    await page.settle();
  }

  Future<void> showControls(CallPage page) async {
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
  }

  testWidgets('a camera left in full screen does not block the next stream', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    final String camera = voiceParticipantTileId(
      voice: kAma,
      userId: kAma.userId,
      source: VoiceParticipantTileSource.camera,
    );
    page.container
        .read(voiceScreenShareFullscreenProvider.notifier)
        .expandTile(camera);
    await page.settle();
    await page.setVoices(<VoiceState>[kMe, kMira, kJonas]);
    expect(
      page.container.read(voiceScreenShareFullscreenProvider).expandedTileId,
      isNull,
    );
    await watchMira(page);
    expect(find.byType(VoiceStreamView), findsOne);
    await page.end();
  });

  testWidgets('back leaves the stream after folding out of full screen', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(
      tester,
      size: kDuoUpright,
      hinge: kDuoFoldAcross,
    );
    await watchMira(page);
    page.container
        .read(voiceScreenShareFullscreenProvider.notifier)
        .expandTile(kMiraStream);
    await page.settle();
    await tester.tap(button(testL10n.voicePipReturnToCallLabel));
    await page.settle();
    expect(find.byType(VoiceStreamView), findsNothing);
    await page.end();
  });

  testWidgets('watching on its side leaves full screen to the rotation', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(
      tester,
      size: kPhoneSideways,
      padding: const EdgeInsets.symmetric(horizontal: 59),
    );
    await watchMira(page);
    await showControls(page);
    expect(
      button(testL10n.voiceScreenShareExitFullscreenTooltip),
      findsWidgets,
    );
    expect(
      page.container.read(voiceScreenShareFullscreenProvider).userExpanded,
      isFalse,
    );
    await page.end();
  });

  testWidgets('chat can be closed and reopened mid animation', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester, chat: true);
    await watchMira(page);
    await showControls(page);
    await tester.tap(button(testL10n.voiceTextChatShow));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final double entering = tester
        .getTopLeft(find.byType(VoiceChannelChatSurface))
        .dy;
    await page.settle();
    expect(
      tester.getTopLeft(find.byType(VoiceChannelChatSurface)).dy,
      lessThan(entering),
    );
    await showControls(page);
    await tester.tap(button(testL10n.voiceStreamHideChat));
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tap(button(testL10n.voiceTextChatShow));
    await tester.pump(const Duration(milliseconds: 60));
    expect(tester.takeException(), isNull);
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    await page.settle();
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    await page.end();
  });

  testWidgets('switching and going back at once keeps one video each', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    page.container
        .read(voiceScreenShareWatchTileProvider.notifier)
        .setActiveTileId(kJonasStream);
    await tester.pump(const Duration(milliseconds: 40));
    page.container.read(streamViewProvider.notifier).close();
    await tester.pump(const Duration(milliseconds: 40));
    expect(tester.takeException(), isNull);
    await page.settle();
    expect(page.media('mira'), findsOne);
    expect(page.media('jonas'), findsOne);
    await page.end();
  });

  testWidgets('every way out of full screen gives the rotation back', (
    WidgetTester tester,
  ) async {
    final List<List<Object?>> locks = <List<Object?>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method == 'SystemChrome.setPreferredOrientations') {
          locks.add(call.arguments as List<Object?>);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    await showControls(page);
    await tester.tap(button(testL10n.voiceScreenShareEnterFullscreenTooltip));
    await page.settle();
    expect(locks.last.join(), contains('landscape'));
    page.container
        .read(voiceScreenShareFullscreenProvider.notifier)
        .toggle(currentlyExpanded: true);
    await page.settle();
    await tester.pump(const Duration(seconds: 2));
    expect(locks.last, isEmpty);
    await page.end();
  });

  testWidgets('the call is not reachable behind a stream that ended', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    await page.setVoices(<VoiceState>[kMe, callVoice('mira'), kJonas, kAma]);
    expect(find.byType(VoiceStreamEndedPanel), findsOne);
    expect(
      find.semantics.byPredicate(
        (node) =>
            node.label.startsWith('Ama') &&
            node.getSemanticsData().hasAction(SemanticsAction.tap),
      ),
      findsNothing,
    );
    semantics.dispose();
    await page.end();
  });

  for (final (String name, Size size) in <(String, Size)>[
    ('an open Duo', kDuoOpen),
    ('a tablet', kTablet),
  ]) {
    testWidgets('full screen hides every control on $name', (
      WidgetTester tester,
    ) async {
      final CallPage page = await pumpCallPage(
        tester,
        size: size,
        padding: const EdgeInsets.only(bottom: 34),
      );
      await watchMira(page);
      await showControls(page);
      await tester.tap(button(testL10n.voiceScreenShareEnterFullscreenTooltip));
      await page.settle();
      await showControls(page);
      expect(button(testL10n.voiceStopWatching), findsOne);
      page.container.read(voiceCallOverlayProvider.notifier).hide();
      await page.settle();
      expect(button(testL10n.voiceStopWatching), findsNothing);
      expect(button(testL10n.voiceControlDisconnect), findsNothing);
      await page.end();
    });
  }

  testWidgets('the status bar stays put while controls come and go', (
    WidgetTester tester,
  ) async {
    final List<Object?> changes = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method.startsWith('SystemChrome.setEnabledSystemUI')) {
          changes.add(call.arguments);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final CallPage page = await pumpCallPage(
      tester,
      size: kDuoOpen,
      padding: const EdgeInsets.only(right: 84, bottom: 34),
    );
    await watchMira(page);
    changes.clear();
    page.container.read(voiceCallOverlayProvider.notifier).hide();
    await page.settle();
    await showControls(page);
    expect(changes, isEmpty);
    await page.end();
  });

  for (final TextDirection direction in TextDirection.values) {
    testWidgets('the controls keep their gap to the participants in '
        '${direction.name}', (WidgetTester tester) async {
      final CallPage page = await pumpCallPage(
        tester,
        size: kTablet,
        padding: const EdgeInsets.only(top: 24, bottom: 20),
        direction: direction,
      );
      await watchMira(page);
      await showControls(page);
      final Rect controls = tester.getRect(find.byType(VoiceStreamControls));
      final Rect participants = tester.getRect(
        find.byType(VoiceStreamParticipantsPane),
      );
      expect(
        direction == TextDirection.rtl
            ? controls.left - participants.right
            : participants.left - controls.right,
        closeTo(32, 1),
      );
      await page.end();
    });
  }
}
