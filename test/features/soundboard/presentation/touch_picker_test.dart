import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/cooldown_sweep.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/guild_rail.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/sent_pop.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/sound_tile.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/touch_picker.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/soundboard/services/actions.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/soundboard_harness.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  late SoundboardHarness harness;
  late ScrollController scroll;

  setUp(() {
    harness = SoundboardHarness();
    scroll = ScrollController();
    addTearDown(scroll.dispose);
  });

  Future<void> open(WidgetTester tester, {SoundSendBlock? block}) =>
      harness.pump(
        tester,
        SoundboardTouchPicker(scrollController: scroll),
        touch: true,
        model: SoundPickerModel(
          sendBlock: block,
          sections: <SoundPickerSection>[
            SoundPickerSection(
              guildId: 'g1',
              entries: <SoundPickerEntry>[
                soundEntry('Airhorn', playable: block == null),
                soundEntry('Boing', playable: block == null),
                soundEntry('Locked', playable: false),
              ],
            ),
          ],
        ),
      );

  final Finder badge = find.byIcon(PhosphorIconsFill.headphones);

  testWidgets('a tap plays for everyone', (WidgetTester tester) async {
    await open(tester);
    await tester.tap(find.text('Boing'));
    await tester.pump();
    expect(harness.sent, <String>['Boing']);
    expect(harness.previewed, isEmpty);
  });

  testWidgets('holding plays just for you until it ends', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.longPress(find.text('Boing'));
    await tester.pumpAndSettle();
    expect(harness.sent, isEmpty);
    expect(harness.previewed, <String>['Boing']);
    expect(badge, findsOneWidget);

    await tester.longPress(find.text('Airhorn'));
    await tester.pumpAndSettle();
    expect(harness.playbacks.first.stopped, isTrue);
    expect(badge, findsOneWidget);

    harness.playbacks.last.stop();
    await tester.pumpAndSettle();
    expect(badge, findsNothing);
  });

  testWidgets('holding the same sound again restarts it', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.longPress(find.text('Boing'));
    await tester.longPress(find.text('Boing'));
    await tester.pumpAndSettle();
    expect(harness.playbacks, hasLength(2));
    expect(harness.playbacks.first.stopped, isTrue);
    expect(harness.playbacks.last.stopped, isFalse);
    expect(badge, findsOneWidget);
  });

  testWidgets('a sound that cannot be played says so', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Locked'));
    await tester.pump();
    expect(harness.sent, isEmpty);
    expect(
      containerOf(
        tester,
        find.byType(SoundboardTouchPicker),
      ).read(toastProvider).single.toast.message,
      testL10n.soundboardUnavailable,
    );
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('says why a sound was not played', (WidgetTester tester) async {
    await open(tester);
    Future<String> refused(Exception error) async {
      harness.sendError = error;
      await tester.tap(find.text('Boing'));
      await tester.pump();
      final String message = containerOf(
        tester,
        find.byType(SoundboardTouchPicker),
      ).read(toastProvider).single.toast.message;
      await tester.pumpAndSettle(const Duration(seconds: 5));
      return message;
    }

    expect(
      await refused(const SoundCallBusyException(Duration(milliseconds: 1250))),
      testL10n.soundboardCallBusy(2),
    );
    expect(
      await refused(const SoundCallBusyException(Duration.zero)),
      testL10n.soundboardCallBusy(1),
    );
    expect(await refused(Exception()), testL10n.soundboardSendFailed);
  });

  testWidgets('only the sound you tapped pops, every time', (
    WidgetTester tester,
  ) async {
    await open(tester);
    int sendsOf(String name) => tester
        .widget<SoundSentPop>(
          find.descendant(
            of: find.widgetWithText(SoundTile, name),
            matching: find.byType(SoundSentPop),
          ),
        )
        .sends;
    int last = 0;
    for (final String name in <String>['Boing', 'Boing', 'Airhorn', 'Boing']) {
      await tester.tap(find.text(name));
      await tester.pump();
      expect(sendsOf(name), greaterThan(last));
      expect(sendsOf(name == 'Boing' ? 'Airhorn' : 'Boing'), 0);
      last = sendsOf(name);
    }
    await tester.tap(find.text('Locked'));
    await tester.pump();
    expect(sendsOf('Locked'), 0);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('every send pops, unless animations are off', (
    WidgetTester tester,
  ) async {
    double scale() => tester
        .widget<ScaleTransition>(
          find.descendant(
            of: find.byType(SoundSentPop),
            matching: find.byType(ScaleTransition),
          ),
        )
        .scale
        .value;
    Future<void> pump(int sends, {bool still = false}) => tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: SoundSentPop(sends: sends, child: const SizedBox()),
      ),
    );

    await pump(1);
    expect(scale(), 1);
    for (final int sends in <int>[2, 3]) {
      await pump(sends);
      expect(scale(), greaterThan(1));
      await tester.pumpAndSettle();
      expect(scale(), 1);
    }
    await pump(4, still: true);
    expect(scale(), 1);
  });

  testWidgets('says why sounds are blocked', (WidgetTester tester) async {
    await open(tester, block: SoundSendBlock.permission);
    expect(find.text(testL10n.soundboardNoPermission), findsOneWidget);
    await tester.tap(find.text('Boing'));
    expect(harness.sent, isEmpty);
  });

  testWidgets('only sounds you may never play are locked', (
    WidgetTester tester,
  ) async {
    final Finder lock = find.byIcon(PhosphorIconsBold.lockSimple);
    await open(tester);
    expect(
      find.descendant(
        of: find.widgetWithText(SoundTile, 'Locked'),
        matching: lock,
      ),
      findsOneWidget,
    );
    expect(lock, findsOneWidget);
    await open(tester, block: SoundSendBlock.voice);
    expect(lock, findsNothing);
  });

  testWidgets('only the sound you sent counts down', (
    WidgetTester tester,
  ) async {
    final DateTime now = DateTime.now();
    await harness.pump(
      tester,
      SoundboardTouchPicker(scrollController: scroll),
      touch: true,
      model: SoundPickerModel(
        sections: <SoundPickerSection>[
          SoundPickerSection(
            guildId: null,
            entries: <SoundPickerEntry>[
              soundEntry('Airhorn'),
              soundEntry('Boing', coolingDown: true),
            ],
          ),
        ],
      ),
      cooldown: SoundCooldown(
        startedAt: now,
        endsAt: now.add(const Duration(seconds: 2)),
      ),
    );
    expect(find.byType(SoundCooldownSweep), findsNothing);
    await tester.tap(find.text('Airhorn'));
    await tester.pump();
    expect(
      find.descendant(
        of: find.widgetWithText(SoundTile, 'Airhorn'),
        matching: find.byType(SoundCooldownSweep),
      ),
      findsOneWidget,
    );
    expect(find.byType(SoundCooldownSweep), findsOneWidget);
  });

  testWidgets('the community icons jump to their sounds', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await harness.pump(
      tester,
      SoundboardTouchPicker(scrollController: scroll),
      touch: true,
      model: SoundPickerModel(
        sections: <SoundPickerSection>[
          for (final String? guildId in <String?>['g1', 'g2', null])
            SoundPickerSection(
              guildId: guildId,
              entries: <SoundPickerEntry>[
                for (int at = 0; at < 30; at++) soundEntry('$guildId $at'),
              ],
            ),
        ],
      ),
    );
    Finder button(String name) => find.descendant(
      of: find.byType(SoundGuildRail),
      matching: find.bySemanticsLabel(name),
    );
    expect(
      tester.getSemantics(button('Fluxer HQ')),
      isSemantics(isSelected: true),
    );
    await tester.tap(button(testL10n.soundboardDefaultSounds));
    await tester.pumpAndSettle();
    expect(find.text('null 0'), findsOneWidget);
    expect(
      tester.getSemantics(button(testL10n.soundboardDefaultSounds)),
      isSemantics(isSelected: true),
    );
    scroll.jumpTo(0);
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(button('Fluxer HQ')),
      isSemantics(isSelected: true),
    );
    await tester.enterText(find.byType(TextField), '29');
    await tester.pump();
    expect(find.byType(SoundGuildRail), findsNothing);
    semantics.dispose();
  });

  testWidgets('waits for sounds before calling it empty', (
    WidgetTester tester,
  ) async {
    Future<void> empty({required bool loading}) => harness.pump(
      tester,
      SoundboardTouchPicker(
        key: ValueKey<bool>(loading),
        scrollController: scroll,
      ),
      touch: true,
      settle: !loading,
      overrides: <Override>[
        soundPickerLoadingProvider.overrideWithValue(loading),
      ],
    );
    await empty(loading: true);
    expect(find.byType(FluxerLoadingSpinner), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await empty(loading: false);
    expect(find.text(testL10n.soundboardEmpty), findsOneWidget);
  });

  testWidgets('screen readers can play and preview', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await open(tester);
    expect(
      tester.getSemantics(find.byType(SoundTile).first),
      isSemantics(
        label: 'Airhorn',
        hint: testL10n.soundboardPlayHint,
        isButton: true,
        hasTapAction: true,
        customActions: <CustomSemanticsAction>[
          CustomSemanticsAction(label: testL10n.soundboardPreview),
        ],
      ),
    );
    semantics.dispose();
  });
}
