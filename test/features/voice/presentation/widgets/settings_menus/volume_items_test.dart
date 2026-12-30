import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  test('the balance is described by its side', () {
    expect(voiceBalanceLabel(testL10n, 0), testL10n.voiceBalanceCenter);
    expect(
      voiceBalanceLabel(testL10n, -40),
      testL10n.voiceBalanceLeft(testL10n.settingsA11yPercent(40)),
    );
    expect(
      voiceBalanceLabel(testL10n, 100),
      testL10n.voiceBalanceRight(testL10n.settingsA11yPercent(100)),
    );
  });

  testWidgets('the balance slider speaks and moves to a side', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    int? chosen;
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Material(
          child: voiceBalanceSliderItem(
            testL10n,
            value: 0,
            onChanged: (int value) => chosen = value,
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.voiceParticipantMenuUserBalance).last,
      ),
      isSemantics(value: testL10n.voiceBalanceCenter),
    );
    await tester.drag(find.byType(FluxerSlider), const Offset(-200, 0));
    await tester.pumpAndSettle();
    expect(chosen, lessThan(0));
    semantics.dispose();
  });

  testWidgets('a volume above the range of the call shows its limit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Material(
          child: voiceVolumeSliderItem(
            label: testL10n.voiceParticipantMenuUserVolume,
            value: kMaxEngineVolumePercent,
            onChanged: (_) {},
          ),
        ),
      ),
    );
    expect(
      tester.widget<FluxerSlider>(find.byType(FluxerSlider)).value,
      kMaxVoiceVolumePercent,
    );
  });
}
