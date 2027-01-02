import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/stream_controls.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stream_view_harness.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  Future<CallPage> pumpControls(WidgetTester tester) async {
    final CallPage page = await pumpCallPage(
      tester,
      body: const Center(child: VoicePipStreamControls(tileId: kMiraStream)),
    );
    page.container
        .read(voiceScreenShareWatchTileProvider.notifier)
        .setActiveTileId(kMiraStream);
    await page.settle();
    return page;
  }

  testWidgets('the mini player turns the stream sound off and on', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpControls(tester);
    expect(button(testL10n.voiceControlMute), findsOne);
    await tester.tap(button(testL10n.voicePanelMuteStreamAudio));
    await page.settle();
    await tester.tap(button(testL10n.voicePanelUnmuteStreamAudio));
    await page.settle();
    expect(button(testL10n.voicePanelMuteStreamAudio), findsOne);
    await page.end();
  });

  testWidgets('the mini player stops the stream and can undo it', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pumpControls(tester);
    await tester.tap(button(testL10n.voiceStopWatching));
    await page.settle();
    expect(page.container.read(voiceScreenShareWatchTileProvider), isEmpty);
    await tester.tap(find.text(testL10n.favoriteItemsUndo));
    await page.settle();
    expect(page.container.read(voiceScreenShareWatchTileProvider), <String>{
      kMiraStream,
    });
    await page.end();
  });
}
