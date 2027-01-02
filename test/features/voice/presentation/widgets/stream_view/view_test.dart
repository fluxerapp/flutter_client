import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/composer_column.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_bar.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/ended_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/participants_pane.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/switcher.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_compact_grid.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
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

  testWidgets('watching keeps the same video through every size', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester, size: kTablet);
    final State inGrid = page.mediaState('mira');
    final Size tile = tester.getSize(page.media('mira'));

    await watchMira(page);
    expect(find.byType(VoiceStreamView), findsOne);
    expect(page.mediaState('mira'), same(inGrid));
    expect(tester.getSize(page.media('mira')).width, greaterThan(tile.width));

    await tester.tap(button(testL10n.voiceScreenShareEnterFullscreenTooltip));
    await page.settle();
    expect(page.mediaState('mira'), same(inGrid));
    expect(
      page.container.read(voiceScreenShareFullscreenProvider).userExpanded,
      isTrue,
    );

    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    await tester.tap(
      button(testL10n.voiceScreenShareExitFullscreenTooltip).first,
    );
    await page.settle();
    expect(page.mediaState('mira'), same(inGrid));
    expect(find.byType(VoiceStreamView), findsOne);

    await tester.tap(button(testL10n.voicePipReturnToCallLabel));
    await page.settle();
    expect(find.byType(VoiceStreamView), findsNothing);
    expect(page.mediaState('mira'), same(inGrid));
    expect(page.container.read(voiceScreenShareWatchTileProvider), <String>{
      kMiraStream,
    });
    expect(find.text(testL10n.voiceStreamWatching), findsOne);
    await page.end();
  });

  testWidgets('the call grid leaves the tree once the stream has landed', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await tester.tap(find.text(testL10n.voiceWatchStream).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(VoiceTouchCompactGrid), findsOne);
    await page.settle();
    expect(find.byType(VoiceTouchCompactGrid), findsNothing);
    expect(find.byType(VoiceStreamParticipantsPane), findsOne);
    expect(find.byType(VoiceChannelControlBarContent), findsOne);
    await page.end();
  });

  testWidgets('a flight only moves paint and can turn around midway', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    final Rect tile = tester.getRect(page.media('mira'));
    await tester.tap(find.text(testL10n.voiceWatchStream).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    final Size laidOut = tester.element(page.media('mira')).size!;
    final Rect start = tester.getRect(page.media('mira'));
    expect(start.center.dy, closeTo(tile.center.dy, 60));
    await tester.pump(const Duration(milliseconds: 100));
    final Rect midway = tester.getRect(page.media('mira'));
    expect(midway, isNot(start));
    expect(tester.element(page.media('mira')).size, laidOut);

    page.container.read(streamViewProvider.notifier).close();
    await tester.pump();
    await tester.pump();
    final Rect turned = tester.getRect(page.media('mira'));
    expect(turned.top, closeTo(midway.top, 30));
    await page.settle();
    expect(find.byType(VoiceStreamView), findsNothing);
    expect(
      tester.getRect(page.media('mira')).center.dy,
      closeTo(tile.center.dy, 1),
    );
    await page.end();
  });

  testWidgets('showing controls does not rebuild or move the video', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    final VoiceCallOverlay overlay = page.container.read(
      voiceCallOverlayProvider.notifier,
    )..hide();
    await page.settle();
    final Widget before = tester.widget(page.media('mira'));
    final Rect rect = tester.getRect(page.media('mira'));
    overlay.reveal();
    await page.settle();
    expect(tester.widget(page.media('mira')), same(before));
    expect(tester.getRect(page.media('mira')), rect);
    expect(button(testL10n.voiceStopWatching), findsOne);
    await page.end();
  });

  testWidgets('stopping returns to the call and can be undone', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    await tester.tap(button(testL10n.voiceStopWatching));
    await page.settle();
    expect(page.container.read(voiceScreenShareWatchTileProvider), isEmpty);
    expect(find.byType(VoiceStreamView), findsNothing);
    expect(find.text(testL10n.voiceStreamStoppedWatching('Mira')), findsOne);
    expect(button(testL10n.voiceControlDisconnect), findsOne);
    await tester.tap(find.text(testL10n.favoriteItemsUndo));
    await page.settle();
    expect(find.byType(VoiceStreamView), findsOne);
    expect(page.container.read(voiceScreenShareWatchTileProvider), <String>{
      kMiraStream,
    });
    await page.end();
  });

  testWidgets('chat opens under the stream and your mic moves onto it', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester, chat: true);
    await watchMira(page);
    final State video = page.mediaState('mira');
    final Rect rect = tester.getRect(page.media('mira'));
    expect(find.byType(VoiceStreamCallPill), findsNothing);

    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    await tester.tap(button(testL10n.voiceTextChatShow));
    await page.settle();
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    expect(find.byType(VoiceStreamParticipantsPane), findsNothing);
    expect(find.byType(VoiceStreamCallPill), findsOne);
    expect(page.mediaState('mira'), same(video));
    expect(tester.getRect(page.media('mira')), rect);

    await tester.tap(button(testL10n.voiceStreamHideChat));
    await page.settle();
    expect(find.byType(VoiceChannelChatSurface), findsNothing);
    expect(find.byType(VoiceStreamParticipantsPane), findsOne);
    await page.end();
  });

  for (final (Size size, Rect? hinge) in <(Size, Rect?)>[
    (kPhone, null),
    (kDuoClosed, null),
    (kDuoUpright, kDuoFoldAcross),
  ]) {
    testWidgets('the composer stays above the keyboard at ${size.height}', (
      WidgetTester tester,
    ) async {
      const double keyboard = 300;
      final CallPage page = await pumpCallPage(
        tester,
        size: size,
        hinge: hinge,
        chat: true,
        keyboard: keyboard,
      );
      await watchMira(page);
      await tester.tap(button(testL10n.voiceTextChatShow));
      await page.settle();
      final Rect composer = tester.getRect(find.byType(ChatComposerColumn));
      expect(composer.bottom, lessThanOrEqualTo(size.height));
      final Rect input = tester.getRect(
        find
            .descendant(
              of: find.byType(ChatComposerColumn),
              matching: find.byType(EditableText),
            )
            .first,
      );
      expect(input.bottom, lessThanOrEqualTo(size.height - keyboard));
      expect(
        input.top,
        greaterThanOrEqualTo(tester.getRect(page.media('mira')).bottom),
      );
      await page.end();
    });
  }

  testWidgets('the switcher swaps one stream for another', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    await tester.tap(button(testL10n.voiceA11yScreenOf('Mira')).last);
    await page.settle();
    expect(find.byType(VoiceStreamSwitcher), findsOne);
    expect(find.text(testL10n.voiceStreamWatchingNow), findsOne);
    expect(find.text(testL10n.voiceStreamSpectators), findsOne);

    await tester.tap(button(testL10n.voiceStreamWatchPerson('Jonas')));
    await page.settle();
    expect(find.byType(VoiceStreamSwitcher), findsNothing);
    expect(page.container.read(voiceScreenShareWatchTileProvider), <String>{
      kJonasStream,
    });
    expect(page.media('jonas'), findsOne);
    expect(page.media('mira'), findsNothing);
    await page.end();
  });

  testWidgets('a stream that ends offers the others instead of jumping', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(tester);
    await watchMira(page);
    await page.setVoices(<VoiceState>[kMe, callVoice('mira'), kJonas, kAma]);
    expect(find.byType(VoiceStreamEndedPanel), findsOne);
    expect(find.text(testL10n.voiceStreamEnded('Mira')), findsOne);
    expect(find.text(testL10n.voiceStreamOthersLive(1)), findsOne);
    expect(page.container.read(voiceScreenShareWatchTileProvider), isEmpty);

    await tester.tap(find.text(testL10n.voiceStreamWatchPerson('Jonas')));
    await page.settle();
    expect(find.byType(VoiceStreamEndedPanel), findsNothing);
    expect(find.byType(VoiceStreamView), findsOne);
    await page.end();
  });

  testWidgets('a phone turned sideways watches in full screen', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(
      tester,
      size: kPhoneSideways,
      padding: const EdgeInsets.only(left: 47, right: 47, bottom: 21),
    );
    await watchMira(page);
    expect(find.byType(VoiceStreamParticipantsPane), findsNothing);
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    expect(find.byType(VoiceStreamCallPill), findsOne);

    await tester.tap(button(testL10n.voiceFocusShowMembers));
    await page.settle();
    expect(find.byType(VoiceStreamParticipantsPane), findsOne);
    expect(
      page.container.read(streamViewProvider).panel,
      StreamViewPanel.participants,
    );

    await tester.tap(button(testL10n.voiceCallControlsSheetLabel).first);
    await page.settle();
    expect(page.container.read(streamViewProvider).callBarOpen, isTrue);
    page.container.read(voiceCallOverlayProvider.notifier).hide();
    await page.settle();
    expect(page.container.read(streamViewProvider).callBarOpen, isFalse);
    await page.end();
  });

  testWidgets('half open devices keep full screen off', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpCallPage(
      tester,
      size: kDuoUpright,
      hinge: kDuoFoldAcross,
    );
    await watchMira(page);
    expect(
      button(testL10n.voiceScreenShareEnterFullscreenTooltip),
      findsNothing,
    );
    expect(tester.getRect(page.media('mira')).bottom, lessThan(471));
    await page.end();
  });
}
