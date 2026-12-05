import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown.dart';
import 'package:material_ui/material_ui.dart';

import 'support/native_test_parser.dart';

String? _noopUnicodeEmojiUrl(String unicode) => null;

String _noopCustomEmojiUrl({
  required String id,
  required bool animated,
  required int size,
}) => '';

const FluxerMarkdownConfig _config = FluxerMarkdownConfig(
  unicodeEmojiUrlBuilder: _noopUnicodeEmojiUrl,
  customEmojiUrlBuilder: _noopCustomEmojiUrl,
);

TextSpan? _spanWithText(WidgetTester tester, String text) {
  TextSpan? found;
  for (final RichText rich in tester.widgetList<RichText>(
    find.byType(RichText),
  )) {
    rich.text.visitChildren((InlineSpan span) {
      if (span is TextSpan && span.text == text) {
        found = span;
        return false;
      }
      return true;
    });
    if (found != null) {
      break;
    }
  }
  return found;
}

bool _underlined(TextSpan span) =>
    span.style?.decoration?.contains(TextDecoration.underline) ?? false;

void main() {
  testWidgets('masked links underline only while hovered', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: FluxerMarkdown(
              astParser: parseTestMarkdownAst,
              data: 'before [docs](https://example.com) after',
              config: _config,
            ),
          ),
        ),
      ),
    );

    expect(_underlined(_spanWithText(tester, 'docs')!), isFalse);

    final RenderParagraph paragraph = tester.renderObject<RenderParagraph>(
      find.byType(RichText).first,
    );
    final String plain = paragraph.text.toPlainText();
    final int start = plain.indexOf('docs');
    final List<TextBox> boxes = paragraph.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: start + 4),
    );
    final Offset linkCenter = paragraph.localToGlobal(
      boxes.first.toRect().center,
    );

    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await tester.pump();

    await mouse.moveTo(linkCenter);
    await tester.pump();
    await tester.pump();
    expect(_underlined(_spanWithText(tester, 'docs')!), isTrue);
    expect(_underlined(_spanWithText(tester, ' after')!), isFalse);

    await mouse.moveTo(Offset.zero);
    await tester.pump();
    await tester.pump();
    expect(_underlined(_spanWithText(tester, 'docs')!), isFalse);
  });
}
