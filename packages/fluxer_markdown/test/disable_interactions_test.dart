import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_context.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown_link_registry.dart';
import 'package:material_ui/material_ui.dart';

import 'support/native_test_parser.dart';

String? _noopUnicodeEmojiUrl(String unicode) => null;

String _noopCustomEmojiUrl({
  required String id,
  required bool animated,
  required int size,
}) => 'https://example.com/emoji/$id';

FluxerMarkdownConfig _config({required bool disableInteractions}) =>
    FluxerMarkdownConfig(
      unicodeEmojiUrlBuilder: _noopUnicodeEmojiUrl,
      customEmojiUrlBuilder: _noopCustomEmojiUrl,
      userMentionBuilder: (BuildContext context, String id, TextStyle style) =>
          GestureDetector(
            key: const ValueKey<String>('mention'),
            onTap: () {},
            child: Text('@$id', style: style),
          ),
      disableInteractions: disableInteractions,
    );

Future<void> _pump(
  WidgetTester tester,
  String data, {
  required bool disableInteractions,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: FluxerMarkdown(
          astParser: parseTestMarkdownAst,
          data: data,
          config: _config(disableInteractions: disableInteractions),
          context: FluxerMarkdownContext.restrictedPollText,
        ),
      ),
    ),
  );
}

List<GestureRecognizer> _recognizers(WidgetTester tester) {
  final List<GestureRecognizer> recognizers = <GestureRecognizer>[];
  for (final RichText richText in tester.widgetList<RichText>(
    find.byType(RichText),
  )) {
    richText.text.visitChildren((InlineSpan span) {
      if (span is TextSpan && span.recognizer != null) {
        recognizers.add(span.recognizer!);
      }
      return true;
    });
  }
  return recognizers;
}

bool _mentionIgnoresPointer(WidgetTester tester) => tester
    .widgetList<IgnorePointer>(
      find.ancestor(
        of: find.byKey(const ValueKey<String>('mention')),
        matching: find.byType(IgnorePointer),
      ),
    )
    .any((IgnorePointer widget) => widget.ignoring);

void main() {
  testWidgets('disabled interactions drop link taps and keep spoilers', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      '[docs](https://example.com) ||secret||',
      disableInteractions: true,
    );

    final List<GestureRecognizer> recognizers = _recognizers(tester);
    expect(recognizers, isNotEmpty);
    expect(recognizers.whereType<FluxerMarkdownLinkRecognizer>(), isEmpty);
  });

  testWidgets('enabled interactions keep link taps', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      '[docs](https://example.com)',
      disableInteractions: false,
    );

    expect(
      _recognizers(tester).whereType<FluxerMarkdownLinkRecognizer>(),
      isNotEmpty,
    );
  });

  testWidgets('disabled interactions make mentions ignore taps', (
    WidgetTester tester,
  ) async {
    await _pump(tester, '<@123>', disableInteractions: true);
    expect(_mentionIgnoresPointer(tester), isTrue);

    await _pump(tester, '<@123>', disableInteractions: false);
    expect(_mentionIgnoresPointer(tester), isFalse);
  });
}
