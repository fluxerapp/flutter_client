import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_features.dart';
import 'package:fluxer_markdown/src/renderers/block.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_element_tags.dart';
import 'package:fluxer_markdown/src/renderers/spoilers.dart';
import 'package:fluxer_markdown/src/utils/bounded_text.dart';
import 'package:fluxer_markdown/src/utils/concealed_spoiler_selection.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

export 'package:fluxer_markdown/src/renderers/code_block.dart'
    show FluxerCodeBlockWidget;
export 'package:fluxer_markdown/src/renderers/emoji.dart'
    show FluxerEmojiWidget;

Widget defaultFluxerAlertBuilder(
  BuildContext context,
  FluxerAlertType type,
  Widget body,
  TextStyle baseStyle,
) {
  final theme = Theme.of(context);
  final color = switch (type) {
    FluxerAlertType.note => theme.colorScheme.primary,
    FluxerAlertType.tip => Colors.green,
    FluxerAlertType.important => Colors.blue,
    FluxerAlertType.warning => Colors.orange,
    FluxerAlertType.caution => theme.colorScheme.error,
  };

  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(vertical: 4),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(8),
      border: BorderDirectional(start: BorderSide(color: color, width: 4)),
    ),
    child: body,
  );
}

Widget wrapFluxerMarkdownSelectable({
  required Widget body,
  required bool selectable,
  required FluxerMarkdownConfig config,
}) {
  if (!selectable) {
    return body;
  }
  final FluxerSelectionContextMenuBuilder? menuBuilder =
      config.selectionContextMenuBuilder;
  if (menuBuilder == null) {
    return SelectionArea(child: body);
  }
  return SelectionArea(contextMenuBuilder: menuBuilder, child: body);
}

Widget buildFluxerMarkdownProvidedAst({
  required BuildContext context,
  required List<md.Node> nodes,
  required TextStyle baseStyle,
  required FluxerMarkdownConfig config,
  required FluxerMarkdownFeatures features,
  required bool selectable,
  required bool isDark,
  int? maxLines,
  TextOverflow? overflow,
  Widget? trailingInlineWidget,
}) {
  Widget buildBody(BuildContext hostContext) {
    final renderer = MarkdownBlockRenderer(
      context: hostContext,
      baseStyle: baseStyle,
      config: config,
      features: features,
      isDark: isDark,
      maxLines: maxLines,
      overflow: overflow,
    );
    if (trailingInlineWidget == null || features.isRestrictedInlinePreview) {
      return renderer.build(nodes);
    }
    return renderer.buildWithTrailingInlineWidget(nodes, trailingInlineWidget);
  }

  final bool hostSpoilers =
      maxLines == null &&
      !config.spoilersInitiallyRevealed &&
      _containsInlineSpoiler(nodes);
  final Widget body = hostSpoilers
      ? ConcealedSpoilerSelectionScope(
          child: FluxerSpoilerRevealHost(config: config, builder: buildBody),
        )
      : buildBody(context);
  return wrapFluxerMarkdownSelectable(
    body: body,
    selectable: selectable,
    config: config,
  );
}

bool _containsInlineSpoiler(List<md.Node> nodes) {
  for (final md.Node node in nodes) {
    if (node is! md.Element) {
      continue;
    }
    if (node.tag == FluxerMarkdownElementTags.spoiler) {
      return true;
    }
    if (_containsInlineSpoiler(node.children ?? const [])) {
      return true;
    }
  }
  return false;
}

String collapseRestrictedInlineText(String text) {
  return text.replaceAll('\n', ' ').replaceAll(RegExp(r'\s+'), ' ');
}

void appendTrailingInlineWidget(
  List<InlineSpan> spans,
  TextStyle baseStyle,
  Widget trailingInlineWidget,
) {
  spans
    ..add(TextSpan(text: ' ', style: baseStyle))
    ..add(
      FluxerLineBoundedWidgetSpan(
        child: MediaQuery.withNoTextScaling(child: trailingInlineWidget),
      ),
    );
}
