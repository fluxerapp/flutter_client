import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/renderers/emoji.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_renderers.dart';
import 'package:fluxer_markdown/src/utils/concealed_spoiler_selection.dart';
import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:fluxer_markdown/src/widgets/fluxer_markdown_link_registry.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

final RegExp _spoilerSyncUrlPattern = RegExp(
  r'''https?:\/\/[^\s<>"']+''',
  caseSensitive: false,
);

List<String> collectSpoilerSyncKeys(
  md.Element spoiler,
  FluxerSpoilerSyncKeyNormalizer? normalize,
) {
  if (normalize == null) {
    return const [];
  }

  final keys = <String>{};

  void addCandidate(String raw) {
    final normalized = normalize(raw);
    if (normalized != null && normalized.isNotEmpty) {
      keys.add(normalized);
    }
  }

  void visit(md.Node node) {
    if (node is md.Text) {
      for (final match in _spoilerSyncUrlPattern.allMatches(node.text)) {
        addCandidate(match.group(0) ?? '');
      }
      return;
    }

    if (node is! md.Element) {
      return;
    }

    final href = node.attributes['href'];
    if (href != null && href.isNotEmpty) {
      addCandidate(href);
    }

    for (final child in node.children ?? const <md.Node>[]) {
      visit(child);
    }
  }

  for (final child in spoiler.children ?? const <md.Node>[]) {
    visit(child);
  }

  return List<String>.unmodifiable(keys);
}

class SpoilerIndexCounter {
  int _next = 0;

  int next() => _next++;
}

class FluxerSpoilerRevealScope extends InheritedWidget {
  const FluxerSpoilerRevealScope({
    super.key,
    required this.isRevealed,
    required this.reveal,
    required this.revealOpacity,
    required this.obtainRecognizer,
    required super.child,
  });

  final bool Function(String id, List<String> syncKeys) isRevealed;
  final void Function(String id, List<String> syncKeys) reveal;
  final double Function(String id, List<String> syncKeys) revealOpacity;
  final TapGestureRecognizer Function(VoidCallback onTap) obtainRecognizer;

  static FluxerSpoilerRevealScope? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<FluxerSpoilerRevealScope>();
  }

  @override
  bool updateShouldNotify(covariant FluxerSpoilerRevealScope oldWidget) {
    return true;
  }
}

class FluxerSpoilerRevealHost extends StatefulWidget {
  const FluxerSpoilerRevealHost({
    super.key,
    required this.config,
    required this.builder,
  });

  final FluxerMarkdownConfig config;
  final Widget Function(BuildContext context) builder;

  @override
  State<FluxerSpoilerRevealHost> createState() =>
      _FluxerSpoilerRevealHostState();
}

class _FluxerSpoilerRevealHostState extends State<FluxerSpoilerRevealHost>
    with TickerProviderStateMixin {
  final Set<String> _localRevealedIds = <String>{};
  final Map<String, AnimationController> _fadeControllers =
      <String, AnimationController>{};
  List<TapGestureRecognizer> _recognizers = <TapGestureRecognizer>[];
  List<TapGestureRecognizer> _retiringRecognizers = <TapGestureRecognizer>[];

  @override
  void initState() {
    super.initState();
    widget.config.spoilerSyncController?.addListener(_handleSyncChanged);
  }

  @override
  void didUpdateWidget(covariant FluxerSpoilerRevealHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.config.spoilerSyncController !=
        widget.config.spoilerSyncController) {
      oldWidget.config.spoilerSyncController?.removeListener(
        _handleSyncChanged,
      );
      widget.config.spoilerSyncController?.addListener(_handleSyncChanged);
    }
  }

  @override
  void dispose() {
    widget.config.spoilerSyncController?.removeListener(_handleSyncChanged);
    for (final AnimationController controller in _fadeControllers.values) {
      controller.dispose();
    }
    _fadeControllers.clear();
    _disposeRecognizers(_recognizers);
    _disposeRecognizers(_retiringRecognizers);
    super.dispose();
  }

  void _disposeRecognizers(List<TapGestureRecognizer> recognizers) {
    for (final TapGestureRecognizer recognizer in recognizers) {
      recognizer.dispose();
    }
    recognizers.clear();
  }

  void _beginRecognizerRebuild() {
    _disposeRecognizers(_retiringRecognizers);
    _retiringRecognizers = _recognizers;
    _recognizers = <TapGestureRecognizer>[];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _disposeRecognizers(_retiringRecognizers);
    });
  }

  TapGestureRecognizer _obtainRecognizer(VoidCallback onTap) {
    final TapGestureRecognizer recognizer = TapGestureRecognizer()
      ..onTap = onTap;
    _recognizers.add(recognizer);
    return recognizer;
  }

  FluxerMarkdownLinkRecognizer _obtainLinkRecognizer(
    String href,
    VoidCallback onTap,
  ) {
    final FluxerMarkdownLinkRecognizer recognizer =
        FluxerMarkdownLinkRecognizer(href: href)..onTap = onTap;
    final FluxerLinkTapHandler? onMiddleClick = widget.config.onMiddleClickLink;
    if (onMiddleClick != null) {
      recognizer.onTertiaryTapUp = (_) =>
          unawaited(onMiddleClick(context, href));
    }
    _recognizers.add(recognizer);
    return recognizer;
  }

  void _handleSyncChanged() {
    setState(() {});
  }

  bool _isRevealed(String id, List<String> syncKeys) {
    if (_localRevealedIds.contains(id)) {
      return true;
    }
    return widget.config.spoilerSyncController?.isRevealed(syncKeys) ?? false;
  }

  bool _revealedViaSync(String id, List<String> syncKeys) {
    return !_localRevealedIds.contains(id) &&
        (widget.config.spoilerSyncController?.isRevealed(syncKeys) ?? false);
  }

  double _revealOpacity(String id, List<String> syncKeys) {
    if (!_isRevealed(id, syncKeys)) {
      return 0;
    }
    if (_revealedViaSync(id, syncKeys)) {
      return 1;
    }
    return _fadeControllers[id]?.value ?? 1;
  }

  void _reveal(String id, List<String> syncKeys) {
    if (_isRevealed(id, syncKeys)) {
      return;
    }
    setState(() => _localRevealedIds.add(id));
    widget.config.spoilerSyncController?.reveal(syncKeys);
    final AnimationController controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..addListener(() => setState(() {}));
    _fadeControllers[id] = controller;
    unawaited(
      controller.forward().then((_) {
        if (!mounted) {
          return;
        }
        controller.dispose();
        setState(() => _fadeControllers.remove(id));
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    _beginRecognizerRebuild();
    final FluxerMarkdownLinkRegistry? outerRegistry =
        FluxerMarkdownLinkRegistry.maybeOf(context);
    return FluxerSpoilerRevealScope(
      isRevealed: _isRevealed,
      reveal: _reveal,
      revealOpacity: _revealOpacity,
      obtainRecognizer: _obtainRecognizer,
      child: FluxerMarkdownLinkRegistry(
        obtainRecognizer: _obtainLinkRecognizer,
        hoveredHref: outerRegistry?.hoveredHref,
        onLinkHover: outerRegistry?.onLinkHover,
        child: Builder(builder: widget.builder),
      ),
    );
  }
}

String inlineSpoilerId(md.Element node, List<String> syncKeys, int index) {
  final String contentKey = syncKeys.isNotEmpty
      ? syncKeys.join('\u0000')
      : node.textContent;
  return '$index:$contentKey';
}

const double _kSpoilerHiddenColorMix = 0.16;

Color spoilerHiddenBackground(BuildContext context, {Color? textColor}) {
  final Color current = textColor ?? Theme.of(context).colorScheme.onSurface;
  return current.withValues(alpha: current.a * _kSpoilerHiddenColorMix);
}

const Color _kHiddenSpoilerTextColor = Color(0x00000000);

Paint _spoilerBackgroundPaint(Color color) => Paint()..color = color;

TextStyle hiddenSpoilerTextStyle(TextStyle base, Color hiddenBackground) {
  return base.copyWith(
    color: _kHiddenSpoilerTextColor,
    background: _spoilerBackgroundPaint(hiddenBackground),
    decoration: TextDecoration.none,
  );
}

TapGestureRecognizer obtainSpoilerTapRecognizer(
  BuildContext context,
  VoidCallback onTap,
) {
  final FluxerSpoilerRevealScope? scope = FluxerSpoilerRevealScope.maybeOf(
    context,
  );
  if (scope != null) {
    return scope.obtainRecognizer(onTap);
  }
  return TapGestureRecognizer()..onTap = onTap;
}

double _concealedWidgetSpanSize(WidgetSpan span, TextStyle baseStyle) {
  final Widget child = span.child;
  if (child is FluxerEmojiWidget) {
    return child.size;
  }
  return (baseStyle.fontSize ?? FluxerMarkupSpacing.rootFontSize) *
      (baseStyle.height ?? 1.2);
}

TextStyle _concealedSpoilerTextStyle(TextStyle? style, Color hiddenBackground) {
  return (style ?? const TextStyle()).copyWith(
    color: _kHiddenSpoilerTextColor,
    background: _spoilerBackgroundPaint(hiddenBackground),
    decoration: TextDecoration.none,
  );
}

class SpoilerSemanticsLabel {
  SpoilerSemanticsLabel(this._label);

  final String? _label;
  bool _taken = false;

  String? take() {
    final String? label = _label;
    if (label == null) {
      return null;
    }
    if (_taken) {
      return '';
    }
    _taken = true;
    return label;
  }
}

List<InlineSpan> concealSpoilerInlineSpans(
  List<InlineSpan> spans, {
  required SpoilerSemanticsLabel hiddenSemanticsLabel,
  required TextStyle hiddenStyle,
  required Color hiddenBackground,
  required TextStyle baseStyle,
  required TapGestureRecognizer Function(VoidCallback onTap)
  obtainTapRecognizer,
  VoidCallback? onTap,
}) {
  return spans
      .map(
        (InlineSpan span) => _concealSpoilerInlineSpan(
          span,
          hiddenSemanticsLabel: hiddenSemanticsLabel,
          hiddenStyle: hiddenStyle,
          hiddenBackground: hiddenBackground,
          baseStyle: baseStyle,
          obtainTapRecognizer: obtainTapRecognizer,
          onTap: onTap,
        ),
      )
      .toList();
}

InlineSpan _concealSpoilerInlineSpan(
  InlineSpan span, {
  required SpoilerSemanticsLabel hiddenSemanticsLabel,
  required TextStyle hiddenStyle,
  required Color hiddenBackground,
  required TextStyle baseStyle,
  required TapGestureRecognizer Function(VoidCallback onTap)
  obtainTapRecognizer,
  VoidCallback? onTap,
}) {
  if (span is TextSpan) {
    final List<InlineSpan>? children = span.children;
    if (children != null && children.isNotEmpty) {
      return TextSpan(
        style: _concealedSpoilerTextStyle(span.style, hiddenBackground),
        children: concealSpoilerInlineSpans(
          children,
          hiddenSemanticsLabel: hiddenSemanticsLabel,
          hiddenStyle: hiddenStyle,
          hiddenBackground: hiddenBackground,
          baseStyle: baseStyle,
          obtainTapRecognizer: obtainTapRecognizer,
          onTap: onTap,
        ),
      );
    }
    final String? text = span.text;
    if (text == null) {
      return TextSpan(
        style: _concealedSpoilerTextStyle(span.style, hiddenBackground),
        mouseCursor: onTap == null ? null : SystemMouseCursors.click,
        recognizer: onTap == null ? null : obtainTapRecognizer(onTap),
      );
    }
    return ConcealedSpoilerTextSpan(
      text: text,
      semanticsLabel: hiddenSemanticsLabel.take(),
      style: _concealedSpoilerTextStyle(span.style, hiddenBackground),
      mouseCursor: onTap == null ? null : SystemMouseCursors.click,
      recognizer: onTap == null ? null : obtainTapRecognizer(onTap),
    );
  }
  if (span is WidgetSpan) {
    final double size = _concealedWidgetSpanSize(span, baseStyle);
    return WidgetSpan(
      alignment: span.alignment,
      baseline: span.baseline,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: size,
          height: size,
          child: ColoredBox(color: hiddenBackground),
        ),
      ),
    );
  }
  return span;
}

List<InlineSpan> applySpoilerRevealOpacity(
  List<InlineSpan> spans, {
  required TextStyle baseStyle,
  required Color hiddenBackground,
  required double opacity,
}) {
  return spans
      .map(
        (InlineSpan span) => _applySpoilerRevealOpacityToSpan(
          span,
          baseStyle: baseStyle,
          hiddenBackground: hiddenBackground,
          opacity: opacity,
        ),
      )
      .toList();
}

InlineSpan _applySpoilerRevealOpacityToSpan(
  InlineSpan span, {
  required TextStyle baseStyle,
  required Color hiddenBackground,
  required double opacity,
}) {
  if (span is TextSpan) {
    final TextStyle? style = span.style;
    final Color? targetColor = style?.color ?? baseStyle.color;
    final Color? fadedColor = targetColor == null
        ? null
        : Color.lerp(_kHiddenSpoilerTextColor, targetColor, opacity);
    final TextStyle fadedStyle = (style ?? baseStyle).copyWith(
      color: fadedColor,
      background: opacity < 1.0
          ? _spoilerBackgroundPaint(
              Color.lerp(hiddenBackground, const Color(0x00000000), opacity)!,
            )
          : null,
    );
    final List<InlineSpan>? children = span.children;
    if (children != null && children.isNotEmpty) {
      return TextSpan(
        style: fadedStyle,
        children: applySpoilerRevealOpacity(
          children,
          baseStyle: baseStyle,
          hiddenBackground: hiddenBackground,
          opacity: opacity,
        ),
      );
    }
    return TextSpan(text: span.text, style: fadedStyle);
  }
  if (span is WidgetSpan) {
    return WidgetSpan(
      alignment: span.alignment,
      baseline: span.baseline,
      child: Opacity(opacity: opacity, child: span.child),
    );
  }
  return span;
}

class FluxerSpoilerSpan extends StatefulWidget {
  const FluxerSpoilerSpan({
    super.key,
    required this.child,
    required this.hiddenSemanticsLabel,
    required this.initiallyRevealed,
    required this.syncKeys,
    this.textColor,
    this.spoilerSyncController,
  });

  final Widget child;
  final String? hiddenSemanticsLabel;
  final bool initiallyRevealed;
  final Color? textColor;
  final FluxerSpoilerSyncController? spoilerSyncController;
  final List<String> syncKeys;

  @override
  State<FluxerSpoilerSpan> createState() => _FluxerSpoilerSpanState();
}

class _FluxerSpoilerSpanState extends State<FluxerSpoilerSpan>
    with SingleTickerProviderStateMixin {
  static const _kDuration = Duration(milliseconds: 200);

  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late bool _isRevealed;
  var _manuallyRevealed = false;

  bool get _sharedRevealed =>
      widget.spoilerSyncController?.isRevealed(widget.syncKeys) ?? false;

  bool get _shouldReveal =>
      widget.initiallyRevealed || _manuallyRevealed || _sharedRevealed;

  @override
  void initState() {
    super.initState();
    _isRevealed = _shouldReveal;
    widget.spoilerSyncController?.addListener(_applyRevealState);
    _controller = AnimationController(
      vsync: this,
      duration: _kDuration,
      value: _isRevealed ? 1 : 0,
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  }

  @override
  void didUpdateWidget(covariant FluxerSpoilerSpan oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spoilerSyncController != widget.spoilerSyncController) {
      oldWidget.spoilerSyncController?.removeListener(_applyRevealState);
      widget.spoilerSyncController?.addListener(_applyRevealState);
    }
    if (!listEquals(oldWidget.syncKeys, widget.syncKeys)) {
      _manuallyRevealed = false;
    }
    _applyRevealState();
  }

  @override
  void dispose() {
    widget.spoilerSyncController?.removeListener(_applyRevealState);
    _controller.dispose();
    super.dispose();
  }

  void _applyRevealState() {
    final shouldReveal = _shouldReveal;
    if (_isRevealed == shouldReveal) {
      return;
    }
    setState(() => _isRevealed = shouldReveal);
    unawaited(_isRevealed ? _controller.forward() : _controller.reverse());
  }

  void _reveal() {
    if (_isRevealed) {
      return;
    }
    setState(() {
      _manuallyRevealed = true;
      _isRevealed = true;
    });
    widget.spoilerSyncController?.reveal(widget.syncKeys);
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final Color hiddenBackground = spoilerHiddenBackground(
      context,
      textColor: widget.textColor,
    );
    final Widget body = ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Stack(
        children: [
          IgnorePointer(
            ignoring: !_isRevealed,
            child: FadeTransition(
              opacity: _opacity,
              child: _isRevealed
                  ? widget.child
                  : SelectionContainer.disabled(child: widget.child),
            ),
          ),
          if (!_isRevealed)
            Positioned.fill(child: ColoredBox(color: hiddenBackground)),
        ],
      ),
    );
    if (_isRevealed) {
      return body;
    }
    return Semantics(
      container: true,
      button: true,
      label: widget.hiddenSemanticsLabel,
      onTap: _reveal,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: _reveal,
        excludeFromSemantics: true,
        behavior: HitTestBehavior.opaque,
        child: body,
      ),
    );
  }
}
