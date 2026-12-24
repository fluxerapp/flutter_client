import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';

void main() {
  testWidgets('the keyboard opens the participant menu of a tile', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    final List<Offset> menus = <Offset>[];
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [inputModalityOverride(touch: false)],
        child: Scaffold(
          body: Center(
            child: SizedBox(
              width: 200,
              height: 120,
              child: VoiceDesktopTile(
                presentation: VoiceDesktopTilePresentation.grid,
                media: const SizedBox.expand(),
                surfaceColor: Colors.black,
                voice: const VoiceState(userId: 'u1', connectionId: 'conn-1'),
                display: 'Someone',
                isScreenShare: true,
                speakingRingEnabled: false,
                speakingIdentity: 'conn-1',
                ringAroundAvatar: false,
                showConnectionId: false,
                showMenuButton: false,
                onTap: () => taps++,
                onContextMenu: menus.add,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.f10);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.contextMenu);
    await tester.pump();

    final Offset center = tester.getCenter(find.byType(VoiceDesktopTile));
    expect(menus, <Offset>[center, center]);
    expect(taps, 0);
    await releaseTestWidgetTree(tester);
  });
}
