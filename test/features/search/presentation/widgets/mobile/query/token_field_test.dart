import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/token_field.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/test_l10n.dart';

const List<SearchToken> _tokens = <SearchToken>[
  SearchToken(kind: SearchTokenKind.has, value: 'image'),
  SearchToken(kind: SearchTokenKind.pinned, value: 'true'),
  SearchToken(kind: SearchTokenKind.has, value: 'link'),
];

void main() {
  testWidgets('backspace removes any focused token', (
    WidgetTester tester,
  ) async {
    final TextEditingController controller = TextEditingController();
    final FocusNode focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    List<SearchToken> tokens = _tokens;
    await _pumpField(
      tester,
      controller: controller,
      focusNode: focusNode,
      tokens: () => tokens,
      onRemoveToken: (SearchToken token, StateSetter setState) => setState(
        () => tokens = <SearchToken>[
          for (final SearchToken existing in tokens)
            if (existing != token) existing,
        ],
      ),
    );
    focusNode.requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    await tester.pump();

    expect(tokens, <SearchToken>[_tokens[1], _tokens[2]]);
    expect(focusNode.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(tokens, <SearchToken>[_tokens[1]]);
  });

  testWidgets('strips line breaks and caps the query length', (
    WidgetTester tester,
  ) async {
    final TextEditingController controller = TextEditingController();
    final FocusNode focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    await _pumpField(
      tester,
      controller: controller,
      focusNode: focusNode,
      tokens: () => const <SearchToken>[],
      onRemoveToken: (SearchToken token, StateSetter setState) {},
    );

    await tester.enterText(find.byType(TextField), 'cats\rdogs birds');
    expect(controller.text, 'cats dogs birds');

    await tester.enterText(
      find.byType(TextField),
      'a' * (kChannelSearchInputMaxLength + 10),
    );
    expect(controller.text.length, kChannelSearchInputMaxLength);
  });
}

Future<void> _pumpField(
  WidgetTester tester, {
  required TextEditingController controller,
  required FocusNode focusNode,
  required List<SearchToken> Function() tokens,
  required void Function(SearchToken token, StateSetter setState) onRemoveToken,
}) async {
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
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
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) =>
                ChannelSearchField(
                  controller: controller,
                  focusNode: focusNode,
                  tokens: tokens(),
                  guildId: null,
                  hintText: testL10n.channelDetailsSearchHint,
                  isSearching: false,
                  onSubmitted: (_) {},
                  onRemoveToken: (SearchToken token) =>
                      onRemoveToken(token, setState),
                  onClear: () {},
                ),
          ),
        ),
      ),
    ),
  );
}
