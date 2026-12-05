import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_context.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_renderers.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown.dart';
import 'package:material_ui/material_ui.dart';

import 'support/native_test_parser.dart';

String? _noopUnicodeEmojiUrl(String unicode) => null;

String _noopCustomEmojiUrl({
  required String id,
  required bool animated,
  required int size,
}) => '';

class _RecordedEmoji {
  const _RecordedEmoji(this.emoji, {required this.inlinePreview});

  final FluxerMarkdownEmoji emoji;
  final bool inlinePreview;
}

Future<List<_RecordedEmoji>> _pump(
  WidgetTester tester,
  String data, {
  FluxerMarkdownContext markdownContext =
      FluxerMarkdownContext.standardWithJumbo,
  List<String>? tappedLinks,
  List<String>? middleClickedLinks,
}) async {
  final List<_RecordedEmoji> recorded = <_RecordedEmoji>[];
  final FluxerMarkdownConfig config = FluxerMarkdownConfig(
    unicodeEmojiUrlBuilder: _noopUnicodeEmojiUrl,
    customEmojiUrlBuilder: _noopCustomEmojiUrl,
    onTapLink: (_, href) async => tappedLinks?.add(href),
    onMiddleClickLink: (_, href) async => middleClickedLinks?.add(href),
    emojiInteractionBuilder:
        (context, emoji, child, {required bool inlinePreview}) {
          recorded.add(_RecordedEmoji(emoji, inlinePreview: inlinePreview));
          return KeyedSubtree(
            key: const Key('interactive-emoji'),
            child: child,
          );
        },
  );
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: FluxerMarkdown(
          astParser: parseTestMarkdownAst,
          data: data,
          config: config,
          context: markdownContext,
        ),
      ),
    ),
  );
  return recorded;
}

void main() {
  testWidgets('custom emoji in message text get the interaction builder', (
    tester,
  ) async {
    final List<_RecordedEmoji> recorded = await _pump(
      tester,
      'hi <a:blob:123456789012345678>',
    );

    expect(recorded, isNotEmpty);
    final FluxerMarkdownEmoji emoji = recorded.last.emoji;
    expect(emoji.id, '123456789012345678');
    expect(emoji.name, 'blob');
    expect(emoji.animated, isTrue);
    expect(recorded.last.inlinePreview, isFalse);
  });

  testWidgets('reply previews mark emoji as inline previews', (tester) async {
    final List<_RecordedEmoji> recorded = await _pump(
      tester,
      'hi <:blob:123456789012345678>',
      markdownContext: FluxerMarkdownContext.restrictedInlineReply,
    );

    expect(recorded, isNotEmpty);
    expect(recorded.last.inlinePreview, isTrue);
  });

  testWidgets('emoji inside a link open the link instead', (tester) async {
    final List<String> tappedLinks = <String>[];
    final List<_RecordedEmoji> recorded = await _pump(
      tester,
      '[go <:blob:123456789012345678>](https://example.com)',
      tappedLinks: tappedLinks,
    );

    expect(recorded, isEmpty);
    await tester.tap(find.byType(FluxerEmojiWidget));
    await tester.pump();
    expect(tappedLinks, <String>['https://example.com']);
  });

  testWidgets('middle-clicking an emoji inside a link uses the link', (
    tester,
  ) async {
    final List<String> middleClickedLinks = <String>[];
    await _pump(
      tester,
      '[go <:blob:123456789012345678>](https://example.com)',
      middleClickedLinks: middleClickedLinks,
    );

    await tester.tap(
      find.byType(FluxerEmojiWidget),
      buttons: kMiddleMouseButton,
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    expect(middleClickedLinks, <String>['https://example.com']);
  });
}
