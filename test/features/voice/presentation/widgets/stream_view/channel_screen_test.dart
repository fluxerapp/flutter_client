import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/channel_layout.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/ui/voice/participant_media_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stream_view_harness.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  Future<CallPage> pumpChannel(
    WidgetTester tester, {
    Size size = kPhone,
    EdgeInsets padding = const EdgeInsets.only(top: 47, bottom: 34),
    Rect? hinge,
  }) => pumpCallPage(
    tester,
    size: size,
    padding: padding,
    hinge: hinge,
    body: const ChannelLayout(guildId: kCallGuild, channelId: kCallChannel),
  );

  Future<void> watchMira(CallPage page) async {
    await page.tester.tap(find.text(testL10n.voiceWatchStream).first);
    await page.settle();
  }

  testWidgets('the channel header makes way for the stream and comes back', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpChannel(tester);
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    final Finder header = find
        .descendant(
          of: find.byType(ChannelHeader),
          matching: find.text(kCallChannelInfo.name),
        )
        .hitTestable();
    expect(header, findsOne);
    await watchMira(page);
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    expect(header, findsNothing);
    await tester.tap(button(testL10n.voiceStopWatching));
    await tester.pump(const Duration(seconds: 8));
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    expect(header, findsOne);
    await page.end();
  });

  testWidgets('the channel header never covers a tile', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpChannel(tester);
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    expect(
      tester.getRect(page.media('mira')).top,
      greaterThanOrEqualTo(tester.getRect(find.byType(ChannelHeader)).bottom),
    );
    await page.end();
  });

  testWidgets('a phone on its side plays from edge to edge', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpChannel(
      tester,
      size: kPhoneSideways,
      padding: const EdgeInsets.only(left: 59, right: 59, bottom: 21),
    );
    await watchMira(page);
    expect(
      tester.getRect(find.byType(VoiceStreamView)),
      Offset.zero & kPhoneSideways,
    );
    await page.end();
  });

  testWidgets('streams are as wide as the cameras on a phone on its side', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpChannel(
      tester,
      size: kPhoneSideways,
      padding: const EdgeInsets.only(left: 59, right: 59, bottom: 21),
    );
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    final Set<double> widths = <double>{
      for (final Element tile
          in find.byType(VoiceParticipantMediaTile).evaluate())
        (tile.renderObject! as RenderBox).size.width.roundToDouble(),
    };
    expect(widths, hasLength(1));
    final Rect watch = tester.getRect(
      find.text(testL10n.voiceWatchStream).first,
    );
    final Rect name = tester.getRect(
      find.byType(VoiceTouchTileNameplate).first,
    );
    expect(watch.overlaps(name), isFalse);
    await page.end();
  });

  testWidgets('channel details open from the stream title', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpChannel(tester);
    await watchMira(page);
    await tester.tap(button(testL10n.voiceA11yScreenOf('Mira')));
    await page.settle();
    await tester.tap(
      button('${kCallChannelInfo.name}, ${testL10n.channelHeaderOpenDetails}'),
    );
    await page.settle();
    expect(find.byType(ChannelDetailsSheet), findsOne);
    expect(find.byType(VoiceStreamView), findsOne);
    await page.end();
  });

  testWidgets('the stream ends at the fold inside the channel screen', (
    WidgetTester tester,
  ) async {
    const Rect hinge = kDuoFoldAcross;
    final CallPage page = await pumpChannel(
      tester,
      size: kDuoUpright,
      hinge: hinge,
    );
    await watchMira(page);
    expect(
      tester.getRect(page.media('mira')).bottom,
      lessThanOrEqualTo(hinge.top + 0.5),
    );
    expect(
      tester.getRect(button(testL10n.voiceStopWatching)).top,
      greaterThanOrEqualTo(hinge.bottom),
    );
    await page.end();
  });
}
