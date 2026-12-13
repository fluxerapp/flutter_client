import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_context.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_features.dart';

import 'support/native_test_parser.dart';

void main() {
  final features = FluxerMarkdownFeatures.forContext(
    FluxerMarkdownContext.restrictedPollText,
  );

  group('restricted poll text', () {
    test('matches web inline reply parser flags', () {
      expect(features.allowHeadings, isFalse);
      expect(features.allowLists, isFalse);
      expect(features.allowBlockquotes, isFalse);
      expect(features.allowTables, isFalse);
      expect(features.allowAlerts, isFalse);
      expect(features.allowCodeBlocks, isTrue);
      expect(features.allowSubtext, isTrue);
      expect(features.allowSpoilers, isTrue);
      expect(features.allowMaskedLinks, isTrue);
      expect(features.allowUserMentions, isTrue);
      expect(features.isRestrictedInlinePreview, isTrue);
    });

    test('keeps heading, list and quote markers as text', () {
      for (final String input in <String>[
        '# Best pizza',
        '- pineapple',
        '1. pineapple',
        '> pineapple',
      ]) {
        final nodes = parseTestMarkdownAst(input, features);
        expect(containsMarkdownTag(nodes, 'h1'), isFalse, reason: input);
        expect(containsMarkdownTag(nodes, 'ul'), isFalse, reason: input);
        expect(containsMarkdownTag(nodes, 'ol'), isFalse, reason: input);
        expect(
          containsMarkdownTag(nodes, 'blockquote'),
          isFalse,
          reason: input,
        );
        expect(collectMarkdownText(nodes), input, reason: input);
      }
    });

    test('parses inline formatting, spoilers and subtext', () {
      final nodes = parseTestMarkdownAst(
        '**bold** ||secret|| `code`\n-# note',
        features,
      );
      expect(containsMarkdownTag(nodes, 'strong'), isTrue);
      expect(containsMarkdownTag(nodes, 'subtext'), isTrue);
      expect(collectMarkdownText(nodes), contains('secret'));
    });
  });
}
