import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/cooldown_sweep.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/picker.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/soundboard_harness.dart';
import '../../../helpers/test_l10n.dart';

SoundPickerModel _model({SoundSendBlock? block, bool coolingDown = false}) =>
    SoundPickerModel(
      sendBlock: block,
      sections: <SoundPickerSection>[
        SoundPickerSection(
          guildId: 'g1',
          entries: <SoundPickerEntry>[
            for (final String name in <String>[
              'Airhorn',
              'Boing',
              'Crickets',
              'Drum',
            ])
              soundEntry(
                name,
                playable: block == null,
                coolingDown: coolingDown,
              ),
          ],
        ),
        SoundPickerSection(
          guildId: null,
          entries: <SoundPickerEntry>[
            soundEntry('Quack', coolingDown: coolingDown),
            soundEntry('Locked', playable: false),
          ],
        ),
      ],
    );

void main() {
  late SoundboardHarness harness;

  setUp(() => harness = SoundboardHarness());

  Future<void> open(
    WidgetTester tester, {
    SoundPickerModel? model,
    SoundCooldown? cooldown,
  }) => harness.pump(
    tester,
    const SoundboardPicker(),
    touch: false,
    model: model ?? _model(),
    cooldown: cooldown,
  );

  testWidgets('sends, previews and groups sounds', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await open(tester);
    expect(find.text('Fluxer HQ'), findsOneWidget);
    expect(find.text(testL10n.soundboardDefaultSounds), findsOneWidget);

    await tester.tap(find.text('Boing'));
    await tester.pump();
    expect(harness.sent, <String>['Boing']);

    await tester.tap(
      find.bySemanticsLabel(testL10n.soundboardPreviewSound('Crickets')),
    );
    await tester.pumpAndSettle();
    expect(harness.previewed, <String>['Crickets']);
    expect(harness.sent, hasLength(1));

    await tester.tap(find.text('Locked'), warnIfMissed: false);
    await tester.pump();
    expect(harness.sent, hasLength(1));
    semantics.dispose();
  });

  testWidgets('plays a sound from the keyboard', (WidgetTester tester) async {
    await open(tester);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }

    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.arrowRight);
    await press(LogicalKeyboardKey.enter);
    expect(harness.sent, <String>['Boing']);
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.enter);
    expect(harness.sent, <String>['Boing', 'Drum']);
  });

  testWidgets('searches by name', (WidgetTester tester) async {
    await open(tester);
    await tester.enterText(find.byType(TextField), 'qua');
    await tester.pump();
    expect(find.text('Quack'), findsOneWidget);
    expect(find.text('Boing'), findsNothing);
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    expect(find.text(testL10n.soundboardNoResults), findsOneWidget);
  });

  testWidgets('says why sounds are blocked', (WidgetTester tester) async {
    await open(tester, model: _model(block: SoundSendBlock.voice));
    expect(find.text(testL10n.soundboardVoiceBlocked), findsOneWidget);
    await tester.tap(find.text('Boing'), warnIfMissed: false);
    expect(harness.sent, isEmpty);
  });

  testWidgets('shows how long the cooldown lasts', (WidgetTester tester) async {
    final DateTime now = DateTime.now();
    await open(
      tester,
      model: _model(coolingDown: true),
      cooldown: SoundCooldown(
        startedAt: now,
        endsAt: now.add(const Duration(seconds: 2)),
      ),
    );
    expect(find.byType(SoundCooldownSweep), findsNWidgets(5));
    await tester.tap(find.text('Boing'), warnIfMissed: false);
    expect(harness.sent, isEmpty);
  });

  testWidgets('tells you when nothing could be played', (
    WidgetTester tester,
  ) async {
    await harness.pump(
      tester,
      const SoundboardPicker(embedded: true),
      touch: false,
    );
    expect(find.text(testL10n.soundboardEmpty), findsOneWidget);
    expect(find.text(testL10n.soundboardTitle), findsNothing);
  });
}
