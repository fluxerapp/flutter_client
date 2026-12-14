import 'dart:ui' as ui;

import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_features.dart';
import 'package:fluxer_markdown/src/renderers/block_spacing.dart';
import 'package:fluxer_markdown/src/renderers/emoji.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_element_tags.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_renderers.dart';
import 'package:fluxer_markdown/src/renderers/inline.dart';
import 'package:fluxer_markdown/src/renderers/list_markers.dart';
import 'package:fluxer_markdown/src/renderers/spoilers.dart';
import 'package:fluxer_markdown/src/renderers/table_scroller.dart';
import 'package:fluxer_markdown/src/utils/bounded_text.dart';
import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:fluxer_markdown/src/utils/monospace_text_style.dart';
import 'package:fluxer_markdown/src/utils/search_term_highlight.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

double _headingFontSize(TextStyle baseStyle, int level) {
  final double fontSize =
      baseStyle.fontSize ?? FluxerMarkupSpacing.rootFontSize;
  return switch (level) {
    1 => fontSize * 1.375,
    2 => fontSize * 1.25,
    3 => fontSize * 1.125,
    4 => fontSize,
    _ => fontSize,
  };
}

double _textLineHeight(TextStyle style, TextScaler textScaler) {
  final TextPainter painter = TextPainter(
    text: TextSpan(text: 'x', style: style),
    textDirection: ui.TextDirection.ltr,
    textScaler: textScaler,
  )..layout();
  final double height = painter.height;
  painter.dispose();
  return height;
}

class MarkdownBlockRenderer {
  MarkdownBlockRenderer({
    required this.context,
    required this.baseStyle,
    required this.config,
    required this.features,
    required this.isDark,
    this.maxLines,
    this.overflow,
  });

  final BuildContext context;
  final TextStyle baseStyle;
  final FluxerMarkdownConfig config;
  final FluxerMarkdownFeatures features;
  final bool isDark;
  final int? maxLines;
  final TextOverflow? overflow;
  var _hasRenderedBlock = false;

  Widget build(List<md.Node> nodes) {
    if (features.isRestrictedInlinePreview) {
      return _buildRestrictedInlinePreview(nodes);
    }

    _hasRenderedBlock = false;
    return _columnFromSlots(_slotsFor(nodes));
  }

  Widget buildWithTrailingInlineWidget(List<md.Node> nodes, Widget trailing) {
    _hasRenderedBlock = false;
    if (nodes.isNotEmpty && _isTrailingParagraphNode(nodes.last)) {
      return _columnFromSlots([
        ..._slotsFor(nodes.sublist(0, nodes.length - 1)),
        BlockSlot(
          BlockSpacingKind.paragraph,
          _buildTrailingParagraph(nodes.last, trailing),
        ),
      ]);
    }
    return _columnFromSlots([
      ..._slotsFor(nodes),
      BlockSlot(BlockSpacingKind.paragraph, trailing),
    ]);
  }

  List<BlockSlot> _slotsFor(List<md.Node> nodes) {
    final slots = <BlockSlot>[];
    for (final node in nodes) {
      final BlockSlot? slot = _slotFor(node);
      if (slot != null) {
        slots.add(slot);
      }
    }
    return slots;
  }

  BlockSlot? _slotFor(md.Node node) {
    if (node is md.Element &&
        node.tag == FluxerMarkdownElementTags.blankLines) {
      return BlockSlot.blank(int.tryParse(node.attributes['count'] ?? '') ?? 0);
    }
    final Widget? widget = buildBlock(node);
    if (widget == null) {
      return null;
    }
    return BlockSlot(spacingKindFor(node), widget);
  }

  Widget _columnFromSlots(List<BlockSlot> slots) {
    if (slots.isEmpty) {
      return const SizedBox.shrink();
    }

    final children = <Widget>[];
    for (var i = 0; i < slots.length; i++) {
      final double gapBefore = i == 0
          ? 0
          : collapsedBlockGap(slots[i - 1].kind, slots[i].kind);
      if (gapBefore > 0) {
        children.add(SizedBox(height: gapBefore));
      }
      final BlockSlot slot = slots[i];
      if (slot.kind == BlockSpacingKind.blank) {
        final bool hasNext = i < slots.length - 1;
        final double gapAfter = hasNext
            ? collapsedBlockGap(slot.kind, slots[i + 1].kind)
            : 0;
        children.add(
          _blankLinesBox(
            slot.blankLineCount,
            gapBefore: gapBefore,
            gapAfter: gapAfter,
            betweenText:
                i > 0 &&
                hasNext &&
                slots[i - 1].kind.isText &&
                slots[i + 1].kind.isText,
          ),
        );
      } else {
        children.add(slot.widget!);
      }
    }

    if (children.length == 1) {
      return children.first;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  bool _isTrailingParagraphNode(md.Node node) {
    if (node is md.Text) {
      return true;
    }
    return node is md.Element && (node.tag == 'p' || isInlineOnlyTag(node.tag));
  }

  Widget _buildTrailingParagraph(md.Node node, Widget trailing) {
    final List<md.Node> children = node is md.Element && node.tag == 'p'
        ? node.children ?? const []
        : <md.Node>[node];
    return _buildParagraph(children, trailingInlineWidget: trailing);
  }

  Widget _buildRestrictedInlinePreview(List<md.Node> nodes) {
    final spans = collectRestrictedInlinePreviewSpans(nodes);
    if (spans.isEmpty) {
      return const SizedBox.shrink();
    }
    return buildFluxerBoundedRichText(
      text: TextSpan(style: baseStyle, children: spans),
      baseStyle: baseStyle,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  List<InlineSpan> collectRestrictedInlinePreviewSpans(List<md.Node> nodes) {
    final spans = <InlineSpan>[];
    var needsSeparator = false;
    for (final node in nodes) {
      final nodeSpans = _collectRestrictedInlinePreviewSpans(node);
      if (nodeSpans.isEmpty) {
        continue;
      }
      if (needsSeparator && spans.isNotEmpty) {
        spans.add(TextSpan(text: ' ', style: baseStyle));
      }
      spans.addAll(nodeSpans);
      needsSeparator = true;
    }
    return spans;
  }

  List<InlineSpan> _collectRestrictedInlinePreviewSpans(md.Node node) {
    if (node is md.Text) {
      final text = collapseRestrictedInlineText(node.text);
      if (text.isEmpty) {
        return const <InlineSpan>[];
      }
      return [
        highlightSearchTermsSpan(
          text,
          baseStyle,
          terms: config.highlightTerms,
          backgroundColor: config.highlightBackgroundColor,
        ),
      ];
    }

    if (node is! md.Element) {
      return const <InlineSpan>[];
    }

    switch (node.tag) {
      case 'p':
      case 'h1':
      case 'h2':
      case 'h3':
      case 'h4':
        return MarkdownInlineRenderer(
          context: context,
          baseStyle: baseStyle,
          config: config,
          features: features,
          jumbo: false,
          maxLines: maxLines,
          overflow: overflow,
          spoilerIndexCounter: SpoilerIndexCounter(),
        ).build(node.children ?? const []);
      case 'ul':
      case 'ol':
      case 'li':
        return collectRestrictedInlinePreviewSpans(node.children ?? const []);
      case 'pre':
        final codeElement = node.children
            ?.whereType<md.Element>()
            .cast<md.Element?>()
            .firstWhere((child) => child?.tag == 'code', orElse: () => null);
        if (codeElement == null) {
          return const <InlineSpan>[];
        }
        final text = collapseRestrictedInlineText(codeElement.textContent);
        if (text.isEmpty) {
          return const <InlineSpan>[];
        }
        return [
          TextSpan(
            text: text,
            style: codeTextStyleFrom(
              baseStyle,
              codeTextStyle: config.codeTextStyle,
              color: config.inlineCodeTextColor,
              backgroundColor: config.inlineCodeBackgroundColor,
            ),
          ),
        ];
      case 'alert':
        return const <InlineSpan>[];
      case 'block-spoiler':
        return [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: MediaQuery.withNoTextScaling(
              child: _buildBlockSpoilerElement(
                node,
                textScaler: TextScaler.noScaling,
              ),
            ),
          ),
        ];
      default:
        if (isInlineOnlyTag(node.tag)) {
          return MarkdownInlineRenderer(
            context: context,
            baseStyle: baseStyle,
            config: config,
            features: features,
            jumbo: false,
            maxLines: maxLines,
            overflow: overflow,
            spoilerIndexCounter: SpoilerIndexCounter(),
          ).build([node]);
        }
        final spans = <InlineSpan>[];
        for (final child in node.children ?? const <md.Node>[]) {
          spans.addAll(_collectRestrictedInlinePreviewSpans(child));
        }
        return spans;
    }
  }

  Widget? buildBlock(md.Node node) {
    if (node is md.Text) {
      if (node.text.trim().isEmpty) {
        return null;
      }
      return _buildParagraph([node]);
    }

    if (node is! md.Element) {
      return null;
    }

    switch (node.tag) {
      case 'p':
        return _buildParagraph(node.children ?? const []);
      case 'h1':
        return _buildHeadingParagraph(node.children ?? const [], level: 1);
      case 'h2':
        return _buildHeadingParagraph(node.children ?? const [], level: 2);
      case 'h3':
        return _buildHeadingParagraph(node.children ?? const [], level: 3);
      case 'h4':
        return _buildHeadingParagraph(node.children ?? const [], level: 4);
      case 'h5':
      case 'h6':
        return _buildParagraph(node.children ?? const []);
      case 'blockquote':
        return _buildBlockquote(node);
      case 'pre':
        return _buildCodeBlock(node);
      case 'ul':
        return _buildList(node, ordered: false);
      case 'ol':
        return _buildList(node, ordered: true);
      case 'table':
        return _buildTable(node);
      case 'hr':
        return _buildParagraph([md.Text(node.textContent)]);
      case 'alert':
        return _buildAlert(node);
      case 'subtext':
        return _buildSubtext(node);
      case 'block-spoiler':
        return _buildBlockSpoilerElement(node);
      default:
        if (isInlineOnlyTag(node.tag)) {
          return _buildParagraph([node]);
        }
        return build(node.children ?? const []);
    }
  }

  Widget _buildHeadingParagraph(List<md.Node> nodes, {required int level}) {
    final bool isFirstBlock = !_hasRenderedBlock;
    final bool isFirstHeading = isFirstBlock;
    _hasRenderedBlock = true;
    final TextStyle style = baseStyle.copyWith(
      fontSize: _headingFontSize(baseStyle, level),
      fontWeight: FontWeight.w600,
      height: FluxerMarkupSpacing.headingLineHeight,
    );
    return Padding(
      padding: EdgeInsets.only(
        top: isFirstHeading
            ? FluxerMarkupSpacing.headingTopFirst
            : FluxerMarkupSpacing.headingTop,
        bottom: FluxerMarkupSpacing.headingBottom,
      ),
      child: _buildParagraph(nodes, style: style),
    );
  }

  Widget _buildParagraph(
    List<md.Node> nodes, {
    TextStyle? style,
    TextAlign? textAlign,
    Widget? trailingInlineWidget,
    String emptySpanPlaceholder = '\n',
    TextScaler? textScaler,
  }) {
    final effectiveStyle = style ?? baseStyle;
    final TextScaler effectiveTextScaler =
        textScaler ?? MediaQuery.textScalerOf(context);
    final ui.TextDirection? contentDirection = inlineContentDirection(nodes);
    final spans = MarkdownInlineRenderer(
      context: context,
      baseStyle: effectiveStyle,
      config: config,
      features: features,
      jumbo:
          style == null && features.allowJumboEmoji && allNodesAreEmoji(nodes),
      maxLines: maxLines,
      overflow: overflow,
      spoilerIndexCounter: SpoilerIndexCounter(),
    ).build(nodes);

    if (spans.isEmpty) {
      if (trailingInlineWidget != null) {
        return trailingInlineWidget;
      }
      return buildFluxerBoundedRichText(
        text: TextSpan(text: emptySpanPlaceholder, style: effectiveStyle),
        baseStyle: effectiveStyle,
        textAlign: textAlign ?? TextAlign.start,
        textScaler: effectiveTextScaler,
        maxLines: maxLines,
        overflow: overflow,
        textWidthBasis: maxLines != null
            ? TextWidthBasis.parent
            : TextWidthBasis.longestLine,
      );
    }

    if (trailingInlineWidget != null) {
      appendTrailingInlineWidget(spans, effectiveStyle, trailingInlineWidget);
    }
    final Widget richText = buildFluxerBoundedRichText(
      text: TextSpan(style: effectiveStyle, children: spans),
      baseStyle: effectiveStyle,
      textAlign: textAlign ?? TextAlign.start,
      textDirection: contentDirection,
      textScaler: effectiveTextScaler,
      maxLines: maxLines,
      overflow: overflow,
      textWidthBasis: maxLines != null || trailingInlineWidget != null
          ? TextWidthBasis.parent
          : TextWidthBasis.longestLine,
    );
    if (trailingInlineWidget != null) {
      return SizedBox(width: double.infinity, child: richText);
    }
    return richText;
  }

  Widget _blankLinesBox(
    int count, {
    required double gapBefore,
    required double gapAfter,
    required bool betweenText,
  }) {
    final double lines =
        count * _textLineHeight(baseStyle, MediaQuery.textScalerOf(context));
    final double blockGap = betweenText ? 0 : FluxerMarkupSpacing.blockGap;
    final double height = lines + blockGap - gapBefore - gapAfter;
    return SizedBox(height: height > 0 ? height : 0);
  }

  Widget _buildAlert(md.Element node) {
    final FluxerAlertType type =
        tryParseFluxerAlertType(node.attributes['type'] ?? '') ??
        FluxerAlertType.note;
    final Widget body = MarkdownBlockRenderer(
      context: context,
      baseStyle: baseStyle,
      config: config,
      features: features,
      isDark: isDark,
      maxLines: maxLines,
      overflow: overflow,
    ).build(node.children ?? const []);
    return (config.alertBuilder ?? defaultFluxerAlertBuilder)(
      context,
      type,
      body,
      baseStyle,
    );
  }

  Widget _buildSubtext(md.Element node) {
    final TextStyle subtextStyle = baseStyle.copyWith(
      fontSize: (baseStyle.fontSize ?? 16) * 0.8125,
      color:
          config.subtextTextColor ??
          Theme.of(context).colorScheme.onSurfaceVariant,
      height: 1.375,
    );
    return _buildParagraph(node.children ?? const [], style: subtextStyle);
  }

  Widget _buildBlockSpoilerElement(md.Element node, {TextScaler? textScaler}) {
    return FluxerSpoilerSpan(
      hiddenSemanticsLabel: config.spoilerHiddenSemanticsLabel,
      initiallyRevealed: config.spoilersInitiallyRevealed,
      textColor: baseStyle.color,
      spoilerSyncController: config.spoilerSyncController,
      syncKeys: collectSpoilerSyncKeys(node, config.spoilerSyncKeyNormalizer),
      child: _buildParagraph(node.children ?? const [], textScaler: textScaler),
    );
  }

  Widget _buildBlockquote(md.Element node) {
    final borderColor =
        config.blockquoteBorderColor ??
        Theme.of(context).colorScheme.outlineVariant;
    final textColor = config.blockquoteTextColor;
    final quoteStyle = textColor == null
        ? baseStyle
        : baseStyle.copyWith(color: textColor);
    final quoteBody = MarkdownBlockRenderer(
      context: context,
      baseStyle: quoteStyle,
      config: config,
      features: features,
      isDark: isDark,
      maxLines: maxLines,
      overflow: overflow,
    ).build(node.children ?? const []);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        vertical: FluxerMarkupSpacing.quoteMargin,
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              decoration: BoxDecoration(
                color: borderColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              FluxerMarkupSpacing.quoteDividerEnd,
              FluxerMarkupSpacing.quoteMargin,
              0,
              FluxerMarkupSpacing.quoteMargin,
            ),
            child: quoteBody,
          ),
        ],
      ),
    );
  }

  Widget _buildCodeBlock(md.Element node) {
    final codeElement = node.children
        ?.whereType<md.Element>()
        .cast<md.Element?>()
        .firstWhere((child) => child?.tag == 'code', orElse: () => null);
    if (codeElement == null) {
      return const SizedBox.shrink();
    }

    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: FluxerCodeBlockWidget(
        element: codeElement,
        isDark: isDark,
        baseStyle: baseStyle,
        codeTextStyle: config.codeTextStyle,
        codeBackgroundColor: config.inlineCodeBackgroundColor,
        onCopyCode: config.onCopyCode,
        ansiPalette: config.ansiPalette,
      ),
    );
  }

  Widget _buildList(md.Element node, {required bool ordered, int depth = 0}) {
    final items = node.children?.whereType<md.Element>().toList() ?? const [];
    final start = int.tryParse(node.attributes['start'] ?? '1') ?? 1;
    String markerFor(int index) {
      if (ordered) {
        return orderedListMarkerForDepth(start + index, depth);
      }
      return unorderedListMarkerForDepth(depth);
    }

    final List<String> markers = <String>[
      for (var i = 0; i < items.length; i++) markerFor(i),
    ];
    final TextScaler textScaler = MediaQuery.textScalerOf(context);
    final List<String> widthMarkers = markers.isEmpty
        ? <String>[markerFor(0)]
        : markers;
    final double markerColumnWidth = listMarkerColumnWidth(
      markers: widthMarkers,
      style: baseStyle,
      textScaler: textScaler,
      textDirection: Directionality.of(context),
    );
    final markerTextAlign = ordered ? TextAlign.end : TextAlign.start;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FluxerMarkupSpacing.listItemGap,
      children: [
        for (var i = 0; i < items.length; i++)
          _buildListItem(
            items[i],
            marker: markers[i],
            markerColumnWidth: markerColumnWidth,
            markerTextAlign: markerTextAlign,
            textScaler: textScaler,
            depth: depth,
          ),
      ],
    );
  }

  Widget _buildListItem(
    md.Element item, {
    required String marker,
    required double markerColumnWidth,
    required TextAlign markerTextAlign,
    required TextScaler textScaler,
    required int depth,
  }) {
    final children = item.children ?? const <md.Node>[];
    final content = <Widget>[];
    final nestedBlocks = <Widget>[];
    final inlineBuffer = <md.Node>[];

    void flushInlineBuffer() {
      if (inlineBuffer.isEmpty) {
        return;
      }
      content.add(_buildParagraph(List<md.Node>.from(inlineBuffer)));
      inlineBuffer.clear();
    }

    for (final child in children) {
      if (child is md.Element &&
          (child.tag == 'ul' ||
              child.tag == 'ol' ||
              child.tag == 'blockquote')) {
        flushInlineBuffer();
        if (child.tag == 'ul' || child.tag == 'ol') {
          if (depth + 1 >= kFluxerMarkdownMaxListNestingDepth) {
            _appendFlattenedListContent(content, child);
          } else {
            final nested = _buildList(
              child,
              ordered: child.tag == 'ol',
              depth: depth + 1,
            );
            nestedBlocks.add(nested);
          }
        } else {
          final nested = buildBlock(child);
          if (nested != null) {
            nestedBlocks.add(nested);
          }
        }
        continue;
      }

      if (child is md.Element && child.tag == 'p') {
        flushInlineBuffer();
        content.add(_buildParagraph(child.children ?? const []));
        continue;
      }

      if (isInlineListNode(child)) {
        inlineBuffer.add(child);
        continue;
      }

      flushInlineBuffer();
      final block = buildBlock(child);
      if (block != null) {
        content.add(block);
      }
    }

    flushInlineBuffer();

    final List<Widget> spacedContent = <Widget>[];
    for (var i = 0; i < content.length; i++) {
      if (i > 0) {
        spacedContent.add(
          const SizedBox(height: FluxerMarkupSpacing.paragraphBottom),
        );
      }
      spacedContent.add(content[i]);
    }

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (spacedContent.isNotEmpty) ...spacedContent,
        if (nestedBlocks.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(
              top: FluxerMarkupSpacing.listNestedTop,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: nestedBlocks,
            ),
          ),
      ],
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: markerColumnWidth,
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              end: listMarkerGap(style: baseStyle, textScaler: textScaler),
            ),
            child: buildFluxerBoundedRichText(
              text: TextSpan(text: marker, style: baseStyle),
              baseStyle: baseStyle,
              textAlign: markerTextAlign,
              textScaler: textScaler,
              maxLines: 1,
              overflow: TextOverflow.clip,
              softWrap: false,
            ),
          ),
        ),
        Expanded(child: body),
      ],
    );
  }

  void _appendFlattenedListContent(List<Widget> content, md.Element list) {
    for (final md.Node item in list.children ?? const <md.Node>[]) {
      if (item is! md.Element || item.tag != 'li') {
        continue;
      }
      for (final md.Node child in item.children ?? const <md.Node>[]) {
        if (child is md.Element && child.tag == 'p') {
          content.add(_buildParagraph(child.children ?? const []));
        } else if (child is md.Text && child.text.trim().isNotEmpty) {
          content.add(_buildParagraph([child]));
        }
      }
    }
  }

  Widget _buildTable(md.Element table) {
    final double baseFontSize = baseStyle.fontSize ?? 16;
    final double minCellWidth = baseFontSize * 5;
    final EdgeInsets cellPadding = EdgeInsets.symmetric(
      horizontal: baseFontSize * 0.75,
      vertical: baseFontSize * 0.5,
    );
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Color borderColor =
        config.tableBorderColor ?? colorScheme.outlineVariant;
    final Color headerBackgroundColor =
        config.tableHeaderBackgroundColor ??
        colorScheme.surfaceContainerHighest;
    final Color headerTextColor =
        config.tableHeaderTextColor ?? baseStyle.color ?? colorScheme.onSurface;
    final Color rowOddBackgroundColor =
        config.tableRowOddBackgroundColor ?? Colors.transparent;
    final Color rowEvenBackgroundColor =
        config.tableRowEvenBackgroundColor ?? Colors.transparent;
    final BorderRadius borderRadius =
        config.tableBorderRadius ?? const BorderRadius.all(Radius.circular(6));
    final TextStyle tableStyle = baseStyle.copyWith(
      fontSize: baseFontSize * 0.875,
      height: 1.4,
    );
    final TextStyle headerStyle = tableStyle.copyWith(
      color: headerTextColor,
      fontWeight: FontWeight.w600,
      height: baseStyle.height,
    );
    final BorderSide borderSide = BorderSide(color: borderColor);
    final List<TableRow> tableRows = <TableRow>[];
    int columnCount = 0;
    final sectionElements = table.children?.whereType<md.Element>() ?? const [];
    for (final md.Element section in sectionElements) {
      if (section.tag != 'thead' && section.tag != 'tbody') {
        continue;
      }
      final List<md.Element> rowElements =
          section.children?.whereType<md.Element>().toList() ?? const [];
      var bodyRowIndex = 0;
      for (final md.Element row in rowElements) {
        if (row.tag != 'tr') {
          continue;
        }
        final List<md.Element> cellElements =
            row.children?.whereType<md.Element>().toList() ?? const [];
        if (cellElements.length > columnCount) {
          columnCount = cellElements.length;
        }
        final bool isHeader = section.tag == 'thead';
        tableRows.add(
          TableRow(
            children: <Widget>[
              for (final md.Element cell in cellElements)
                _buildTableCell(
                  cell: cell,
                  isHeader: isHeader,
                  bodyRowIndex: bodyRowIndex,
                  headerBackgroundColor: headerBackgroundColor,
                  rowOddBackgroundColor: rowOddBackgroundColor,
                  rowEvenBackgroundColor: rowEvenBackgroundColor,
                  headerStyle: headerStyle,
                  tableStyle: tableStyle,
                  cellPadding: cellPadding,
                  minCellWidth: minCellWidth,
                ),
            ],
          ),
        );
        if (section.tag == 'tbody') {
          bodyRowIndex++;
        }
      }
    }
    if (tableRows.isEmpty) {
      return const SizedBox.shrink();
    }
    final Map<int, TableColumnWidth> columnWidths = <int, TableColumnWidth>{
      for (int i = 0; i < columnCount; i++) i: const IntrinsicColumnWidth(),
    };
    final Widget tableWidget = ClipRRect(
      borderRadius: borderRadius,
      child: Table(
        defaultVerticalAlignment: TableCellVerticalAlignment.intrinsicHeight,
        columnWidths: columnWidths,
        border: TableBorder(
          top: borderSide,
          left: borderSide,
          right: borderSide,
          bottom: borderSide,
          horizontalInside: borderSide,
          borderRadius: borderRadius,
        ),
        children: tableRows,
      ),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: baseFontSize * 0.75),
      child: TableHorizontalScroller(child: tableWidget),
    );
  }

  Widget _buildTableCell({
    required md.Element cell,
    required bool isHeader,
    required int bodyRowIndex,
    required Color headerBackgroundColor,
    required Color rowOddBackgroundColor,
    required Color rowEvenBackgroundColor,
    required TextStyle headerStyle,
    required TextStyle tableStyle,
    required EdgeInsets cellPadding,
    required double minCellWidth,
  }) {
    final Color backgroundColor = isHeader
        ? headerBackgroundColor
        : bodyRowIndex.isEven
        ? rowOddBackgroundColor
        : rowEvenBackgroundColor;
    final TextStyle cellStyle = isHeader ? headerStyle : tableStyle;
    final TextAlign textAlign = _tableCellTextAlign(cell.attributes['align']);
    return Container(
      constraints: BoxConstraints(minWidth: minCellWidth),
      padding: cellPadding,
      alignment: _tableCellAlignment(textAlign, isHeader: isHeader),
      color: backgroundColor,
      child: _buildParagraph(
        cell.children ?? const [],
        style: cellStyle,
        textAlign: textAlign,
        emptySpanPlaceholder: ' ',
      ),
    );
  }

  TextAlign _tableCellTextAlign(String? alignment) {
    return switch (alignment) {
      'center' => TextAlign.center,
      'right' => TextAlign.right,
      'left' => TextAlign.left,
      _ => TextAlign.start,
    };
  }

  AlignmentGeometry _tableCellAlignment(
    TextAlign textAlign, {
    required bool isHeader,
  }) {
    final double vertical = isHeader ? -1 : 0;
    return switch (textAlign) {
      TextAlign.center => Alignment(0, vertical),
      TextAlign.right => Alignment(1, vertical),
      TextAlign.left => Alignment(-1, vertical),
      _ => AlignmentDirectional(-1, vertical),
    };
  }
}
