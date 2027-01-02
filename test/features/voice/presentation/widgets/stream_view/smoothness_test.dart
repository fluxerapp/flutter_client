import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/channel_layout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stream_view_harness.dart';
import '../../../../../helpers/test_l10n.dart';

const Duration _kFrame = Duration(milliseconds: 16);
const int _kFlightFrames = 19;
const int _kQuietFrameBuilds = 40;
const int _kControlsBuilds = 80;

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  Future<int> busiestFrame(WidgetTester tester, int frames) async {
    int busiest = 0;
    for (int frame = 0; frame < frames; frame++) {
      int builds = 0;
      debugOnRebuildDirtyWidget = (_, _) => builds++;
      await tester.pump(_kFrame);
      debugOnRebuildDirtyWidget = null;
      busiest = math.max(busiest, builds);
    }
    return busiest;
  }

  for (final (String name, Size size, EdgeInsets padding)
      in <(String, Size, EdgeInsets)>[
        ('a phone', kPhone, const EdgeInsets.only(top: 47, bottom: 34)),
        (
          'a phone on its side',
          kPhoneSideways,
          const EdgeInsets.only(left: 59, right: 59, bottom: 21),
        ),
        ('a tablet', kTablet, const EdgeInsets.only(top: 24, bottom: 20)),
      ]) {
    Future<CallPage> pumpChannel(WidgetTester tester) => pumpCallPage(
      tester,
      size: size,
      padding: padding,
      body: const ChannelLayout(guildId: kCallGuild, channelId: kCallChannel),
    );

    testWidgets('$name builds nothing while the stream flies', (
      WidgetTester tester,
    ) async {
      final CallPage page = await pumpChannel(tester);
      await tester.tap(find.text(testL10n.voiceWatchStream).first);
      await tester.pump(_kFrame);
      expect(
        await busiestFrame(tester, _kFlightFrames),
        lessThan(_kQuietFrameBuilds),
      );
      await page.settle();
      expect(find.byType(VoiceStreamView), findsOne);
      page.container.read(voiceCallOverlayProvider.notifier).reveal();
      await page.settle();
      await tester.tap(button(testL10n.voiceStopWatching));
      await tester.pump(_kFrame);
      expect(
        await busiestFrame(tester, _kFlightFrames),
        lessThan(_kQuietFrameBuilds),
      );
      await page.settle();
      expect(find.byType(VoiceStreamView), findsNothing);
      await page.end();
    });

    testWidgets('$name keeps the call as it is when controls come and go', (
      WidgetTester tester,
    ) async {
      final CallPage page = await pumpChannel(tester);
      final VoiceCallOverlay overlay = page.container.read(
        voiceCallOverlayProvider.notifier,
      )..reveal();
      await page.settle();
      overlay.hide();
      expect(await busiestFrame(tester, 24), lessThan(_kControlsBuilds));
      overlay.reveal();
      expect(await busiestFrame(tester, 24), lessThan(_kControlsBuilds));
      await page.end();
    });
  }
}
