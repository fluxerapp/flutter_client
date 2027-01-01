import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/picker_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/control_button.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/picker.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/tile_effect.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/touch_picker.dart';
import 'package:fluxer_app/features/soundboard/providers/effects_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/soundboard_harness.dart';
import '../../../helpers/test_l10n.dart';

class _Call extends Notifier<String?> {
  @override
  String? build() => 'c1';

  void leave() => state = null;
}

final _callProvider = NotifierProvider<_Call, String?>(_Call.new);

void main() {
  late SoundboardHarness harness;

  late SoundPickerModel model;

  setUp(() {
    harness = SoundboardHarness();
    model = const SoundPickerModel(sections: <SoundPickerSection>[]);
  });

  Future<ProviderContainer> open(
    WidgetTester tester, {
    required bool touch,
    Widget? child,
  }) async {
    await harness.pump(
      tester,
      child ??
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) =>
                TextButton(
                  onPressed: () => toggleSoundboard(context, ref),
                  child: const Text('toggle'),
                ),
          ),
      touch: touch,
      model: model,
      call: (Ref ref) => ref.watch(_callProvider),
    );
    return containerOf(tester, find.byType(Material).first);
  }

  testWidgets('the shortcut opens and closes it', (WidgetTester tester) async {
    final ProviderContainer container = await open(tester, touch: false);
    await tester.tap(find.text('toggle'));
    await tester.pumpAndSettle();
    expect(find.byType(SoundboardPicker), findsOneWidget);
    container.read(openSoundboardProvider)!();
    await tester.pumpAndSettle();
    expect(find.byType(SoundboardPicker), findsNothing);
    expect(container.read(openSoundboardProvider), isNull);
  });

  testWidgets('closes when the call ends', (WidgetTester tester) async {
    final ProviderContainer container = await open(tester, touch: true);
    await tester.tap(find.text('toggle'));
    await tester.pumpAndSettle();
    expect(find.byType(SoundboardTouchPicker), findsOneWidget);
    container.read(_callProvider.notifier).leave();
    await tester.pumpAndSettle();
    expect(find.byType(SoundboardTouchPicker), findsNothing);
    await tester.tap(find.text('toggle'));
    await tester.pumpAndSettle();
    expect(find.byType(SoundboardTouchPicker), findsNothing);
  });

  testWidgets('phones keep the call in view and explain holding', (
    WidgetTester tester,
  ) async {
    model = SoundPickerModel(
      sections: <SoundPickerSection>[
        SoundPickerSection(
          guildId: null,
          entries: <SoundPickerEntry>[soundEntry('Boing')],
        ),
      ],
    );
    await open(tester, touch: true);
    await tester.tap(find.text('toggle'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text(testL10n.soundboardTitle)).dy,
      greaterThan(800 * 0.4),
    );
    expect(find.text(testL10n.soundboardHoldHint), findsOneWidget);
  });

  testWidgets('the call button opens it above itself', (
    WidgetTester tester,
  ) async {
    await open(
      tester,
      touch: false,
      child: const Align(
        alignment: Alignment.bottomCenter,
        child: SoundboardControlButton(),
      ),
    );
    final Rect button = tester.getRect(find.byType(SoundboardControlButton));
    await tester.tap(find.byType(SoundboardControlButton));
    await tester.pumpAndSettle();
    final Rect picker = tester.getRect(find.byType(SoundboardPicker));
    expect(button.top - picker.bottom, 12);
    expect(picker.center.dx, closeTo(button.center.dx, 0.5));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  });

  testWidgets('a tile shows the sound until it is over', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await open(
      tester,
      touch: true,
      child: const SoundboardTileEffect(userId: 'alice'),
    );
    final SoundEffects effects = container.read(soundEffectsProvider.notifier);
    final Finder glyph = find.descendant(
      of: find.byType(SoundboardTileEffect),
      matching: find.byType(Container),
    );
    expect(glyph, findsNothing);
    final int first = effects.show('alice', null);
    await tester.pumpAndSettle();
    expect(tester.getSize(glyph.first), const Size.square(40));
    final int second = effects.show('alice', null);
    effects.clear('alice', first);
    await tester.pumpAndSettle();
    expect(glyph, findsWidgets);
    effects.clear('alice', second);
    await tester.pumpAndSettle();
    expect(glyph, findsNothing);
  });
}
