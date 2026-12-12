import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

enum BlockSpacingKind {
  paragraph(0, FluxerMarkupSpacing.blockGap),
  subtext(0, 0),
  list(FluxerMarkupSpacing.listBlockMargin, 0),
  blank(0, 0),
  padded(0, 0);

  const BlockSpacingKind(this.marginTop, this.marginBottom);

  final double marginTop;
  final double marginBottom;

  bool get isText => this == paragraph || this == subtext;
}

double collapsedBlockGap(BlockSpacingKind previous, BlockSpacingKind next) {
  if (previous.isText && next.isText) {
    return 0;
  }
  return previous.marginBottom > next.marginTop
      ? previous.marginBottom
      : next.marginTop;
}

BlockSpacingKind spacingKindFor(md.Node node) {
  if (node is! md.Element) {
    return BlockSpacingKind.paragraph;
  }
  return switch (node.tag) {
    'ul' || 'ol' => BlockSpacingKind.list,
    'h1' ||
    'h2' ||
    'h3' ||
    'h4' ||
    'blockquote' ||
    'pre' ||
    'table' ||
    'alert' => BlockSpacingKind.padded,
    'subtext' => BlockSpacingKind.subtext,
    _ => BlockSpacingKind.paragraph,
  };
}

class BlockSlot {
  const BlockSlot(this.kind, this.widget) : blankLineCount = 0;

  const BlockSlot.blank(this.blankLineCount)
    : kind = BlockSpacingKind.blank,
      widget = null;

  final BlockSpacingKind kind;
  final Widget? widget;
  final int blankLineCount;
}
