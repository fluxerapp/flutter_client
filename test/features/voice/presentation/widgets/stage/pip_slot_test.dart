import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pip_slot.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/stage_pip_tile.dart';
import 'package:fluxer_app/material_ui.dart';

void main() {
  Future<void> pumpSlot(WidgetTester tester, String featured) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          voicePipOverlayPhaseProvider.overrideWith(_PipShown.new),
          voicePipFeaturedTileIdProvider.overrideWith(
            () => _Featured(featured),
          ),
        ],
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: VoiceStagePipSlot(child: SizedBox.expand()),
        ),
      ),
    );
  }

  testWidgets('the stage hosts the pip when it shows the stage card', (
    WidgetTester tester,
  ) async {
    await pumpSlot(tester, voiceStagePipTileId('c1'));
    expect(find.byKey(kVoicePipExpandSlotKey), findsOneWidget);
  });

  testWidgets('a watched stream tile hosts the pip instead of the stage', (
    WidgetTester tester,
  ) async {
    await pumpSlot(tester, 'stream:conn-1');
    expect(find.byKey(kVoicePipExpandSlotKey), findsNothing);
  });
}

class _PipShown extends VoicePipOverlayPhaseController {
  @override
  VoicePipOverlayPhase build() => VoicePipOverlayPhase.pip;
}

class _Featured extends VoicePipFeatured {
  _Featured(this.tileId);

  final String tileId;

  @override
  String? build() => tileId;
}
