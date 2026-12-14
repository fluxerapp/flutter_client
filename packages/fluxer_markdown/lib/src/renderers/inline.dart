import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/contexts/fluxer_markdown_features.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_element_tags.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_renderers.dart';
import 'package:fluxer_markdown/src/renderers/spoilers.dart';
import 'package:fluxer_markdown/src/utils/bounded_text.dart';
import 'package:fluxer_markdown/src/utils/first_strong_text_direction.dart';
import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:fluxer_markdown/src/utils/masked_link_guards.dart';
import 'package:fluxer_markdown/src/utils/monospace_text_style.dart';
import 'package:fluxer_markdown/src/utils/search_term_highlight.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_live_timestamp.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown_link_registry.dart';
import 'package:intl/intl.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

bool _hasApostropheInLinkAuthority(String href) {
  final Uri? uri = Uri.tryParse(href);
  if (uri == null || !uri.hasAuthority) {
    return false;
  }
  return uri.host.contains("'");
}

TextDecoration _mergeTextDecoration(
  TextDecoration? current,
  TextDecoration addition,
) {
  final TextDecoration base = current ?? TextDecoration.none;
  if (addition == TextDecoration.none || base.contains(addition)) {
    return base;
  }
  if (base == TextDecoration.none) {
    return addition;
  }
  return TextDecoration.combine(<TextDecoration>[base, addition]);
}

class MarkdownInlineRenderer {
  MarkdownInlineRenderer({
    required this.context,
    required this.baseStyle,
    required this.config,
    required this.features,
    required this.jumbo,
    required this.spoilerIndexCounter,
    this.maxLines,
    this.overflow,
  });

  final BuildContext context;
  final TextStyle baseStyle;
  final FluxerMarkdownConfig config;
  final FluxerMarkdownFeatures features;
  final bool jumbo;
  final SpoilerIndexCounter spoilerIndexCounter;
  final int? maxLines;
  final TextOverflow? overflow;
  String? _linkHref;

  List<InlineSpan> build(List<md.Node> nodes, {TextStyle? style}) {
    final effectiveStyle = style ?? baseStyle;
    final spans = <InlineSpan>[];

    for (final node in nodes) {
      final span = buildNode(node, style: effectiveStyle);
      if (span != null) {
        spans.add(span);
      }
    }

    return spans;
  }

  InlineSpan? buildNode(md.Node node, {TextStyle? style}) {
    final effectiveStyle = style ?? baseStyle;

    if (node is md.Text) {
      if (node.text.isEmpty) {
        return null;
      }
      final text = features.isRestrictedInlinePreview
          ? collapseRestrictedInlineText(node.text)
          : node.text;
      if (text.isEmpty) {
        return null;
      }
      return highlightSearchTermsSpan(
        text,
        effectiveStyle,
        terms: config.highlightTerms,
        backgroundColor: config.highlightBackgroundColor,
      );
    }

    if (node is! md.Element) {
      return null;
    }

    switch (node.tag) {
      case 'strong':
        final strongStyle = effectiveStyle.copyWith(
          fontWeight: FontWeight.w700,
        );
        return TextSpan(
          style: strongStyle,
          children: build(node.children ?? const [], style: strongStyle),
        );
      case 'em':
        final emphasisStyle = effectiveStyle.copyWith(
          fontStyle: FontStyle.italic,
        );
        return TextSpan(
          style: emphasisStyle,
          children: build(node.children ?? const [], style: emphasisStyle),
        );
      case 'del':
        final deletedStyle = effectiveStyle.copyWith(
          decoration: _mergeTextDecoration(
            effectiveStyle.decoration,
            TextDecoration.lineThrough,
          ),
          color: config.dimStrikethroughText
              ? effectiveStyle.color?.withValues(alpha: 0.5)
              : effectiveStyle.color,
        );
        return TextSpan(
          style: deletedStyle,
          children: build(node.children ?? const [], style: deletedStyle),
        );
      case 'underline':
        final underlineStyle = effectiveStyle.copyWith(
          decoration: _mergeTextDecoration(
            effectiveStyle.decoration,
            TextDecoration.underline,
          ),
        );
        return TextSpan(
          style: underlineStyle,
          children: build(node.children ?? const [], style: underlineStyle),
        );
      case 'code':
        final TextStyle codeStyle = codeTextStyleFrom(
          effectiveStyle,
          codeTextStyle: config.codeTextStyle,
          color: _linkHref != null
              ? effectiveStyle.color
              : config.inlineCodeTextColor,
          backgroundColor: config.inlineCodeBackgroundColor,
        );
        return TextSpan(
          text: node.textContent,
          style: _linkHref != null
              ? codeStyle.copyWith(
                  decoration: effectiveStyle.decoration,
                  decorationColor: effectiveStyle.decorationColor,
                )
              : codeStyle,
        );
      case 'br':
        return const TextSpan(text: '\n');
      case 'a':
        return _buildLink(node, effectiveStyle);
      case FluxerMarkdownElementTags.jumpLink:
        return _buildJumpLink(node, effectiveStyle);
      case FluxerMarkdownElementTags.mentionUser:
        return _buildMention(
          node,
          effectiveStyle,
          prefix: '@',
          builder: config.userMentionBuilder,
        );
      case FluxerMarkdownElementTags.mentionChannel:
        return _buildMention(
          node,
          effectiveStyle,
          prefix: '#',
          builder: config.channelMentionBuilder,
        );
      case FluxerMarkdownElementTags.mentionRole:
        return _buildMention(
          node,
          effectiveStyle,
          prefix: '@',
          builder: config.roleMentionBuilder,
        );
      case FluxerMarkdownElementTags.mentionEveryone:
        return _buildEveryoneMention(node, effectiveStyle);
      case FluxerMarkdownElementTags.mentionCommand:
        return _buildCommandMention(node, effectiveStyle);
      case FluxerMarkdownElementTags.mentionGuildNav:
        return _buildGuildNavigationMention(node, effectiveStyle);
      case FluxerMarkdownElementTags.timestamp:
        final timestampStyle = effectiveStyle.copyWith(
          fontSize: effectiveStyle.fontSize ?? FluxerMarkupSpacing.rootFontSize,
          background: Paint()
            ..color =
                (effectiveStyle.color ??
                        Theme.of(context).colorScheme.onSurface)
                    .withValues(alpha: 0.08),
        );
        final localeName = Localizations.localeOf(context).toLanguageTag();
        final formatter = config.timestampFormatter;
        final flag = node.attributes['flag'] ?? 'f';
        if (flag == 'R') {
          return WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: MediaQuery.withNoTextScaling(
              child: FluxerLiveTimestamp(
                format: () =>
                    _formatTimestampText(
                      node,
                      localeName: localeName,
                      formatter: formatter,
                    ) ??
                    '',
                style: timestampStyle,
              ),
            ),
          );
        }
        final timestampText = _formatTimestampText(
          node,
          localeName: localeName,
          formatter: formatter,
        );
        if (timestampText == null) {
          return const TextSpan(text: '');
        }
        return TextSpan(text: timestampText, style: timestampStyle);
      case FluxerMarkdownElementTags.spoiler:
        return _buildInlineSpoilerSpan(
          node: node,
          spoilerChildren: build(
            node.children ?? const [],
            style: effectiveStyle,
          ),
          effectiveStyle: effectiveStyle,
        );
      // Unicode emoji render as images at every size, jumbo only scales them: https://feedback.fluxer.com/p/2041
      case FluxerMarkdownElementTags.emojiUnicode:
      case FluxerMarkdownElementTags.emojiCustom:
        final String? linkHref = _linkHref;
        final Widget emoji = FluxerEmojiWidget(
          element: node,
          baseStyle: effectiveStyle,
          unicodeEmojiUrlBuilder: config.unicodeEmojiUrlBuilder,
          customEmojiUrlBuilder: config.customEmojiUrlBuilder,
          animateCustomEmoji: config.animateCustomEmoji,
          emojiInteractionBuilder:
              linkHref == null && !config.disableInteractions
              ? config.emojiInteractionBuilder
              : null,
          inlinePreview: features.isRestrictedInlinePreview,
          jumbo: jumbo,
          fitToLineHeight: features.isRestrictedInlinePreview,
        );
        return WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: MediaQuery.withNoTextScaling(
            child: linkHref == null
                ? emoji
                : _buildLinkedWidget(linkHref, emoji),
          ),
        );
      default:
        return TextSpan(
          style: effectiveStyle,
          children: build(node.children ?? const [], style: effectiveStyle),
        );
    }
  }

  Widget _passive(Widget child) =>
      config.disableInteractions ? IgnorePointer(child: child) : child;

  Widget _buildLinkedWidget(String href, Widget child) {
    if (config.disableInteractions) {
      return child;
    }
    final FluxerLinkTapHandler? onMiddleClick = config.onMiddleClickLink;
    final BuildContext linkContext = context;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => unawaited(_handleLinkTap(href)),
        onTertiaryTapUp: onMiddleClick == null
            ? null
            : (_) => unawaited(onMiddleClick(linkContext, href)),
        child: child,
      ),
    );
  }

  InlineSpan _buildLink(md.Element element, TextStyle style) {
    final href = element.attributes['href'] ?? element.textContent;
    final text = element.textContent;
    final bool applyMaskedGuards = !isAutolinkDisplayText(text, href);
    if (applyMaskedGuards &&
        (!hasVisibleMaskedLinkLabel(text) ||
            _hasApostropheInLinkAuthority(href) ||
            isEmailLikeMaskedLinkLabel(text) ||
            isSlashCommandLikeMaskedLinkLabel(text) ||
            isMisleadingMaskedLinkLabel(text, href) ||
            !isValidMaskedLinkUrl(href))) {
      return TextSpan(text: '[$text]($href)', style: style);
    }
    if (isAutolinkDisplayText(text, href)) {
      final widget = config.linkWidgetBuilder?.call(context, href, style);
      if (widget != null) {
        return WidgetSpan(
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: MediaQuery.withNoTextScaling(child: _passive(widget)),
        );
      }
    }
    final linkColor = config.linkColor ?? Theme.of(context).colorScheme.primary;
    final bool hovered =
        FluxerMarkdownLinkRegistry.maybeOf(context)?.hoveredHref == href;
    final linkStyle = style.copyWith(
      color: linkColor,
      decoration: config.alwaysUnderlineLinks || hovered
          ? _mergeTextDecoration(style.decoration, TextDecoration.underline)
          : style.decoration ?? TextDecoration.none,
      decorationColor: linkColor,
    );
    final String? outerLinkHref = _linkHref;
    _linkHref = href;
    final List<InlineSpan> labelSpans;
    try {
      labelSpans = build(element.children ?? [md.Text(text)], style: linkStyle);
    } finally {
      _linkHref = outerLinkHref;
    }
    final children = _attachLinkRecognizers(
      labelSpans,
      href,
      masked: applyMaskedGuards,
    );
    return TextSpan(style: linkStyle, children: children);
  }

  List<InlineSpan> _attachLinkRecognizers(
    List<InlineSpan> spans,
    String href, {
    bool masked = false,
  }) {
    if (config.disableInteractions) {
      return spans;
    }
    return spans
        .map(
          (InlineSpan span) =>
              _attachLinkRecognizerToSpan(span, href, masked: masked),
        )
        .toList();
  }

  InlineSpan _attachLinkRecognizerToSpan(
    InlineSpan span,
    String href, {
    bool masked = false,
  }) {
    if (span is! TextSpan) {
      return span;
    }
    final List<InlineSpan>? children = span.children;
    if (children == null || children.isEmpty) {
      void onTap() {
        unawaited(_handleLinkTap(href));
      }

      final FluxerMaskedLinkHoverHandler? hover = masked
          ? config.onMaskedLinkHover
          : null;
      final BuildContext hoverContext = context;
      final FluxerMarkdownLinkRegistry? registry =
          FluxerMarkdownLinkRegistry.maybeOf(context);
      final void Function(String href, {required bool entered})? linkHover =
          registry?.onLinkHover;
      final PointerEnterEventListener? onEnter =
          hover == null && linkHover == null
          ? null
          : (PointerEnterEvent event) {
              linkHover?.call(href, entered: true);
              hover?.call(hoverContext, href, event, entered: true);
            };
      final PointerExitEventListener? onExit =
          hover == null && linkHover == null
          ? null
          : (PointerExitEvent event) {
              linkHover?.call(href, entered: false);
              hover?.call(hoverContext, href, event, entered: false);
            };

      if (registry != null) {
        return TextSpan(
          text: span.text,
          style: span.style,
          mouseCursor: SystemMouseCursors.click,
          onEnter: onEnter,
          onExit: onExit,
          recognizer: registry.obtainRecognizer(href, onTap),
        );
      }
      return TextSpan(
        text: span.text,
        style: span.style,
        mouseCursor: SystemMouseCursors.click,
        onEnter: onEnter,
        onExit: onExit,
        recognizer: FluxerMarkdownLinkRecognizer(href: href)..onTap = onTap,
      );
    }
    return TextSpan(
      style: span.style,
      children: _attachLinkRecognizers(children, href, masked: masked),
    );
  }

  InlineSpan _buildJumpLink(md.Element element, TextStyle style) {
    final href = element.attributes['href'] ?? element.textContent;
    final widget = config.linkWidgetBuilder?.call(context, href, style);
    if (widget != null) {
      return WidgetSpan(
        alignment: PlaceholderAlignment.baseline,
        baseline: TextBaseline.alphabetic,
        child: MediaQuery.withNoTextScaling(child: _passive(widget)),
      );
    }
    return _buildLink(element, style);
  }

  InlineSpan _buildMention(
    md.Element element,
    TextStyle style, {
    required String prefix,
    required FluxerMentionBuilder? builder,
  }) {
    if (builder != null) {
      return FluxerLineBoundedWidgetSpan(
        child: MediaQuery.withNoTextScaling(
          child: _passive(builder(context, element.textContent, style)),
        ),
      );
    }

    return TextSpan(
      text: '$prefix${element.textContent}',
      style: style.copyWith(fontWeight: FontWeight.w500),
    );
  }

  InlineSpan _buildEveryoneMention(md.Element element, TextStyle style) {
    if (config.everyoneMentionBuilder != null) {
      return FluxerLineBoundedWidgetSpan(
        child: MediaQuery.withNoTextScaling(
          child: _passive(
            config.everyoneMentionBuilder!(context, element.textContent, style),
          ),
        ),
      );
    }

    return TextSpan(
      text: element.textContent,
      style: style.copyWith(fontWeight: FontWeight.w500),
    );
  }

  InlineSpan _buildCommandMention(md.Element element, TextStyle style) {
    final String command = element.textContent;
    final String? applicationId = element.attributes['id'];
    if (config.commandMentionBuilder != null && applicationId != null) {
      return FluxerLineBoundedWidgetSpan(
        child: MediaQuery.withNoTextScaling(
          child: _passive(
            config.commandMentionBuilder!(
              context,
              command,
              applicationId,
              style,
            ),
          ),
        ),
      );
    }
    final List<String> segments = command.split(' ');
    final String label = '/${segments.join(' ')}';
    return TextSpan(
      text: label,
      style: style.copyWith(fontWeight: FontWeight.w500),
    );
  }

  InlineSpan _buildGuildNavigationMention(md.Element element, TextStyle style) {
    final String navTypeRaw = element.textContent;
    final FluxerGuildNavigationType? navType = parseFluxerGuildNavigationType(
      navTypeRaw,
    );
    if (config.guildNavigationMentionBuilder != null && navType != null) {
      return FluxerLineBoundedWidgetSpan(
        child: MediaQuery.withNoTextScaling(
          child: _passive(
            config.guildNavigationMentionBuilder!(context, navType, style),
          ),
        ),
      );
    }
    return TextSpan(
      text: '<id:$navTypeRaw>',
      style: style.copyWith(fontWeight: FontWeight.w500),
    );
  }

  Future<void> _handleLinkTap(String href) async {
    if (config.onTapLink != null) {
      await config.onTapLink!(context, href);
      return;
    }

    final uri = Uri.tryParse(href);
    if (uri == null) {
      return;
    }
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  InlineSpan _buildInlineSpoilerSpan({
    required md.Element node,
    required List<InlineSpan> spoilerChildren,
    required TextStyle effectiveStyle,
  }) {
    final List<String> syncKeys = collectSpoilerSyncKeys(
      node,
      config.spoilerSyncKeyNormalizer,
    );
    if (maxLines != null) {
      if (config.spoilersInitiallyRevealed) {
        return TextSpan(style: effectiveStyle, children: spoilerChildren);
      }
      return WidgetSpan(
        alignment: PlaceholderAlignment.baseline,
        baseline: TextBaseline.alphabetic,
        child: MediaQuery.withNoTextScaling(
          child: FluxerSpoilerSpan(
            hiddenSemanticsLabel: config.spoilerHiddenSemanticsLabel,
            initiallyRevealed: config.spoilersInitiallyRevealed,
            textColor: effectiveStyle.color,
            spoilerSyncController: config.spoilerSyncController,
            syncKeys: syncKeys,
            child: buildFluxerBoundedRichText(
              text: TextSpan(style: effectiveStyle, children: spoilerChildren),
              baseStyle: effectiveStyle,
              textScaler: TextScaler.noScaling,
              maxLines: maxLines,
              overflow: overflow,
            ),
          ),
        ),
      );
    }

    final String spoilerId = inlineSpoilerId(
      node,
      syncKeys,
      spoilerIndexCounter.next(),
    );
    final FluxerSpoilerRevealScope? revealScope =
        FluxerSpoilerRevealScope.maybeOf(context);
    final bool revealed =
        config.spoilersInitiallyRevealed ||
        (revealScope?.isRevealed(spoilerId, syncKeys) ?? false);
    if (revealed) {
      final double revealOpacity =
          revealScope?.revealOpacity(spoilerId, syncKeys) ?? 1.0;
      if (revealOpacity >= 1.0) {
        return TextSpan(style: effectiveStyle, children: spoilerChildren);
      }
      final Color hiddenBackground = spoilerHiddenBackground(
        context,
        textColor: effectiveStyle.color,
      );
      return TextSpan(
        style: effectiveStyle,
        children: applySpoilerRevealOpacity(
          spoilerChildren,
          baseStyle: effectiveStyle,
          hiddenBackground: hiddenBackground,
          opacity: revealOpacity,
        ),
      );
    }

    final Color hiddenBackground = spoilerHiddenBackground(
      context,
      textColor: effectiveStyle.color,
    );
    final TextStyle hiddenStyle = hiddenSpoilerTextStyle(
      effectiveStyle,
      hiddenBackground,
    );
    return TextSpan(
      style: hiddenStyle,
      mouseCursor: SystemMouseCursors.click,
      children: concealSpoilerInlineSpans(
        spoilerChildren,
        hiddenSemanticsLabel: SpoilerSemanticsLabel(
          config.spoilerHiddenSemanticsLabel,
        ),
        hiddenStyle: hiddenStyle,
        hiddenBackground: hiddenBackground,
        baseStyle: effectiveStyle,
        obtainTapRecognizer: (VoidCallback onTap) =>
            obtainSpoilerTapRecognizer(context, onTap),
        onTap: () => revealScope?.reveal(spoilerId, syncKeys),
      ),
    );
  }
}

ui.TextDirection? inlineContentDirection(List<md.Node> nodes) {
  for (final md.Node node in nodes) {
    final ui.TextDirection? direction = switch (node) {
      md.Text() => firstStrongTextDirection(node.text),
      md.Element(tag: 'strong' || 'em' || 'del' || 'underline' || 'a') =>
        inlineContentDirection(node.children ?? const <md.Node>[]),
      _ => null,
    };
    if (direction != null) {
      return direction;
    }
  }
  return null;
}

bool isInlineListNode(md.Node node) {
  if (node is md.Text) {
    return true;
  }
  if (node is md.Element) {
    return isInlineOnlyTag(node.tag);
  }
  return false;
}

bool isInlineOnlyTag(String tag) {
  return switch (tag) {
    'strong' || 'em' || 'del' || 'underline' || 'code' || 'a' || 'br' => true,
    FluxerMarkdownElementTags.jumpLink ||
    FluxerMarkdownElementTags.mentionUser ||
    FluxerMarkdownElementTags.mentionChannel ||
    FluxerMarkdownElementTags.mentionRole ||
    FluxerMarkdownElementTags.mentionEveryone ||
    FluxerMarkdownElementTags.mentionCommand ||
    FluxerMarkdownElementTags.mentionGuildNav ||
    FluxerMarkdownElementTags.timestamp ||
    FluxerMarkdownElementTags.spoiler ||
    FluxerMarkdownElementTags.emojiUnicode ||
    FluxerMarkdownElementTags.emojiCustom => true,
    _ => false,
  };
}

String? _formatTimestampText(
  md.Element element, {
  required String localeName,
  FluxerTimestampFormatter? formatter,
}) {
  final unix = int.tryParse(element.textContent);
  if (unix == null) {
    return null;
  }

  final dt = DateTime.fromMillisecondsSinceEpoch(unix * 1000);
  final flag = element.attributes['flag'] ?? 'f';
  if (formatter != null) {
    return formatter(dt, flag);
  }
  return switch (flag) {
    's' => DateFormat.yMd(localeName).add_Hm().format(dt),
    'S' => DateFormat.yMd(localeName).add_Hms().format(dt),
    't' => DateFormat.Hm(localeName).format(dt),
    'T' => DateFormat.Hms(localeName).format(dt),
    'd' => DateFormat.yMd(localeName).format(dt),
    'D' => DateFormat.yMMMMd(localeName).format(dt),
    'F' => DateFormat.yMMMMEEEEd(localeName).add_Hm().format(dt),
    'R' => DateFormat.yMMMd(localeName).add_Hm().format(dt),
    _ => DateFormat.yMMMMd(localeName).add_Hm().format(dt),
  };
}
