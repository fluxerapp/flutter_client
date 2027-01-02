import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/slider/fluxer_slider.dart';
import 'package:fluxer_app/features/ui/voice/participant_media_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stream_view_harness.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  for (final (String name, Size size, EdgeInsets padding, Rect? hinge)
      in <(String, Size, EdgeInsets, Rect?)>[
        (
          'small phone',
          const Size(320, 568),
          const EdgeInsets.only(top: 20),
          null,
        ),
        ('phone', kPhone, const EdgeInsets.only(top: 47, bottom: 34), null),
        (
          'phone sideways',
          kPhoneSideways,
          const EdgeInsets.only(left: 47, right: 47, bottom: 21),
          null,
        ),
        (
          'closed Duo',
          kDuoClosed,
          const EdgeInsets.only(right: 84, bottom: 34),
          null,
        ),
        (
          'open Duo',
          kDuoOpen,
          const EdgeInsets.only(right: 84, bottom: 34),
          null,
        ),
        (
          'Duo on a table',
          kDuoUpright,
          const EdgeInsets.only(top: 82, bottom: 34),
          kDuoFoldAcross,
        ),
        (
          'Duo as a book',
          kDuoOpen,
          const EdgeInsets.only(right: 84, bottom: 34),
          kDuoFoldDown,
        ),
        ('tablet', kTablet, const EdgeInsets.only(top: 24, bottom: 20), null),
      ]) {
    for (final (double scale, TextDirection? direction, bool still)
        in <(double, TextDirection?, bool)>[
          (1, null, true),
          (2, null, false),
          (1, TextDirection.rtl, false),
        ]) {
      testWidgets('fits a $name at ${scale}x text, '
          '${direction?.name ?? 'ltr'}, reduced motion: $still', (
        WidgetTester tester,
      ) async {
        final CallPage page = await pumpCallPage(
          tester,
          size: size,
          padding: padding,
          hinge: hinge,
          textScale: scale,
          direction: direction,
          reduceMotion: still,
          chat: !still,
        );
        final Rect tile = tester.getRect(page.media('mira'));
        await tester.tapAt(tile.centerLeft + const Offset(12, 0));
        await page.settle();
        expect(find.byType(VoiceStreamView), findsOne);
        page.container.read(voiceCallOverlayProvider.notifier).reveal();
        await page.settle();
        expect(button(testL10n.voiceStopWatching), findsOne);
        final Finder volume = button(testL10n.voiceParticipantMenuStreamVolume);
        expect(volume, findsWidgets);
        if (find.byType(FluxerSlider).evaluate().isEmpty) {
          await tester.tap(volume.first);
          await page.settle();
        }
        expect(find.byType(FluxerSlider), findsOne);
        final Finder chat = button(testL10n.voiceTextChatShow);
        if (chat.evaluate().isNotEmpty) {
          await tester.tap(chat);
          await page.settle();
          expect(find.byType(VoiceChannelChatSurface), findsOne);
        }
        final Rect screen = Offset.zero & size;
        for (final Element element
            in find
                .descendant(
                  of: find.byType(VoiceStreamView),
                  matching: find.byType(VoiceParticipantMediaTile),
                )
                .evaluate()) {
          expect(
            screen
                .inflate(1)
                .overlaps(
                  tester.getRect(
                    find.byElementPredicate((Element e) => e == element),
                  ),
                ),
            isTrue,
          );
        }
        final Object? error = tester.takeException();
        expect(
          error,
          isNull,
          reason: error is FlutterError ? error.toStringDeep() : null,
        );
        await page.end();
      });
    }
  }
}
