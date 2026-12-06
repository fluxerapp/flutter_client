import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/widgets/message_emoji/message_emoji_interaction.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../helpers/test_l10n.dart';

class _FakeFavoriteEmojiKeys extends FavoriteEmojiKeys {
  @override
  Future<List<String>> build() => Future.value(const <String>[]);
}

const Key _emojiKey = Key('emoji');

Widget _app({bool inlinePreview = false}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: coreTestProviderOverrides(
      extra: [
        favoriteEmojiKeysProvider.overrideWith(_FakeFavoriteEmojiKeys.new),
      ],
    ),
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(
        body: Center(
          child: MessageEmojiInteraction(
            emoji: EmojiInfoData(
              name: EmojiRegistry.allEmojis.first.surrogates,
            ),
            inlinePreview: inlinePreview,
            child: const ColoredBox(
              key: _emojiKey,
              color: Color(0x00000000),
              child: SizedBox(width: 22, height: 22),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<TestGesture> _hover(WidgetTester tester) async {
  final TestGesture mouse = await tester.createGesture(
    kind: PointerDeviceKind.mouse,
  );
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await tester.pump();
  await mouse.moveTo(tester.getCenter(find.byKey(_emojiKey)));
  await tester.pump();
  return mouse;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await EmojiRegistry.preload();
  });

  testWidgets('hovering shows the name and click hint after a delay', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await _hover(tester);

    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.click,
    );
    expect(find.text(testL10n.messageEmojiTooltipHint), findsNothing);

    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.messageEmojiTooltipHint), findsOneWidget);
  });

  testWidgets('clicking opens the emoji info and hides the tooltip', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    final TestGesture mouse = await _hover(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.messageEmojiTooltipHint), findsOneWidget);

    await mouse.down(tester.getCenter(find.byKey(_emojiKey)));
    await mouse.up();
    await tester.pumpAndSettle();

    expect(find.text(testL10n.messageEmojiTooltipHint), findsNothing);
    expect(
      find.text(testL10n.emojiInfoDefaultDescription('Fluxer')),
      findsOneWidget,
    );
  });

  testWidgets('reply previews only open the info on long press', (
    tester,
  ) async {
    await tester.pumpWidget(_app(inlinePreview: true));
    await tester.tap(find.byKey(_emojiKey));
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.emojiInfoDefaultDescription('Fluxer')),
      findsNothing,
    );

    await tester.longPress(find.byKey(_emojiKey));
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.emojiInfoDefaultDescription('Fluxer')),
      findsOneWidget,
    );
  });
}
