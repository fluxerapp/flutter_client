import 'package:flutter/semantics.dart';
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
}) => 'https://example.com/emoji/$id';

const FluxerMarkdownConfig _config = FluxerMarkdownConfig(
  unicodeEmojiUrlBuilder: _noopUnicodeEmojiUrl,
  customEmojiUrlBuilder: _noopCustomEmojiUrl,
  spoilerHiddenSemanticsLabel: 'Hidden spoiler',
);

Future<List<SemanticsNode>> _pump(WidgetTester tester, String text) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: FluxerMarkdown(
          astParser: parseTestMarkdownAst,
          data: text,
          config: _config,
          baseStyle: const TextStyle(fontSize: 16, height: 1.375),
        ),
      ),
    ),
  );
  return tester.semantics.simulatedAccessibilityTraversal().toList();
}

void main() {
  testWidgets('hidden inline spoiler does not expose its text', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<SemanticsNode> nodes = await _pump(tester, 'before ||secret||');
    final String spoken = nodes.map((SemanticsNode n) => n.label).join(' ');
    expect(spoken, isNot(contains('secret')));
    expect(spoken, contains('Hidden spoiler'));
    handle.dispose();
  });

  testWidgets('hidden inline spoiler is announced once', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<SemanticsNode> nodes = await _pump(
      tester,
      'before ||secret **bold** _tail_||',
    );
    final String spoken = nodes.map((SemanticsNode n) => n.label).join(' ');
    expect(spoken, isNot(contains('secret')));
    expect('Hidden spoiler'.allMatches(spoken), hasLength(1));
    handle.dispose();
  });

  testWidgets('hidden block spoiler is a labelled reveal button', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<SemanticsNode> nodes = await _pump(
      tester,
      '||\nsecret block\nmore\n||',
    );
    final String spoken = nodes.map((SemanticsNode n) => n.label).join(' ');
    expect(spoken, isNot(contains('secret')));
    final SemanticsNode spoiler = nodes.singleWhere(
      (SemanticsNode n) => n.label == 'Hidden spoiler',
    );
    final SemanticsData data = spoiler.getSemanticsData();
    expect(data.flagsCollection.isButton, isTrue);
    expect(data.hasAction(SemanticsAction.tap), isTrue);
    handle.dispose();
  });
}
