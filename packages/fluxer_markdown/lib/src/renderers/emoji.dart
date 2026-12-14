import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/renderers/fluxer_markdown_element_tags.dart';
import 'package:fluxer_markdown/src/utils/jumbo_emoji.dart';
import 'package:fluxer_markdown/src/widgets/animated_emoji_image.dart';
import 'package:fluxer_markdown/src/widgets/emoji_asset_image.dart';
import 'package:fluxer_markdown/src/widgets/emoji_frame_boundary.dart';
import 'package:fluxer_markdown/src/widgets/system_emoji_fallback.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

class _EmojiOnlyAnalysis {
  const _EmojiOnlyAnalysis({
    required this.isEmojiOnly,
    required this.emojiCount,
  });

  final bool isEmojiOnly;
  final int emojiCount;
}

_EmojiOnlyAnalysis _analyzeEmojiOnlyNodes(List<md.Node> nodes) {
  var emojiCount = 0;
  for (final node in nodes) {
    if (node is md.Text) {
      if (node.text.trim().isNotEmpty) {
        return const _EmojiOnlyAnalysis(isEmojiOnly: false, emojiCount: 0);
      }
      continue;
    }
    if (node is! md.Element) {
      return const _EmojiOnlyAnalysis(isEmojiOnly: false, emojiCount: 0);
    }
    if (node.tag == FluxerMarkdownElementTags.emojiUnicode ||
        node.tag == FluxerMarkdownElementTags.emojiCustom) {
      emojiCount++;
      continue;
    }
    return const _EmojiOnlyAnalysis(isEmojiOnly: false, emojiCount: 0);
  }
  return _EmojiOnlyAnalysis(isEmojiOnly: true, emojiCount: emojiCount);
}

bool allNodesAreEmoji(List<md.Node> nodes) {
  final _EmojiOnlyAnalysis analysis = _analyzeEmojiOnlyNodes(nodes);
  return analysis.isEmojiOnly &&
      analysis.emojiCount > 0 &&
      analysis.emojiCount <= kFluxerMarkdownJumboMaxCount;
}

class FluxerEmojiWidget extends StatelessWidget {
  const FluxerEmojiWidget({
    required this.element,
    required this.baseStyle,
    required this.unicodeEmojiUrlBuilder,
    required this.customEmojiUrlBuilder,
    this.animateCustomEmoji = true,
    this.emojiInteractionBuilder,
    this.inlinePreview = false,
    this.jumbo = false,
    this.fitToLineHeight = false,
    super.key,
  });

  final md.Element element;
  final TextStyle baseStyle;
  final bool jumbo;
  final bool fitToLineHeight;
  final bool animateCustomEmoji;
  final FluxerUnicodeEmojiUrlBuilder unicodeEmojiUrlBuilder;
  final FluxerCustomEmojiUrlBuilder customEmojiUrlBuilder;
  final FluxerEmojiInteractionBuilder? emojiInteractionBuilder;
  final bool inlinePreview;

  double get size => fluxerMarkdownEmojiSize(
    fontSize: baseStyle.fontSize,
    height: baseStyle.height,
    jumbo: jumbo,
    fitToLineHeight: fitToLineHeight,
  );

  @override
  Widget build(BuildContext context) {
    final double size = this.size;
    final Widget emoji;
    if (element.tag == FluxerMarkdownElementTags.emojiCustom) {
      emoji = _buildCustom(context, size);
    } else {
      emoji = _buildUnicode(size);
    }
    return _wrapInteraction(context, emoji);
  }

  Widget _wrapInteraction(BuildContext context, Widget emoji) {
    final FluxerEmojiInteractionBuilder? builder = emojiInteractionBuilder;
    if (builder == null) {
      return emoji;
    }
    return builder(
      context,
      element.tag == FluxerMarkdownElementTags.emojiCustom
          ? FluxerMarkdownEmoji(
              id: element.attributes['id'],
              name: element.textContent,
              animated:
                  animateCustomEmoji &&
                  element.attributes['animated'] == 'true',
            )
          : FluxerMarkdownEmoji(
              name: element.attributes['surrogate'] ?? element.textContent,
            ),
      emoji,
      inlinePreview: inlinePreview,
    );
  }

  Widget _buildSystemUnicodeEmoji(String surrogate, double size) {
    return SystemEmojiFallback(emoji: surrogate, size: size);
  }

  Widget _buildUnicode(double size) {
    final surrogate = element.attributes['surrogate'] ?? element.textContent;
    final url = unicodeEmojiUrlBuilder(surrogate);
    final fallback = _buildSystemUnicodeEmoji(surrogate, size);
    if (url == null) {
      return fallback;
    }
    return CachedEmojiAssetImage(url: url, size: size, fallback: fallback);
  }

  Widget _buildCustom(BuildContext context, double size) {
    final id = element.attributes['id'] ?? '';
    final name = element.textContent;
    final animated =
        animateCustomEmoji && element.attributes['animated'] == 'true';
    final cdnSize = jumbo ? 240 : 96;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final px = (size * dpr).round();
    final Widget staticImage = _buildStaticCustomImage(
      id: id,
      cdnSize: cdnSize,
      size: size,
      px: px,
      errorChild: Text(':$name:'),
    );
    if (!animated) {
      return SizedBox(width: size, height: size, child: staticImage);
    }
    // Failed animated emoji fall back to the static frame, not clipped text: https://feedback.fluxer.com/p/2156
    return FluxerEmojiFrameBoundary(
      size: size,
      child: _allowImageFrameAnimation(
        context,
        FluxerAnimatedEmojiImage(
          url: customEmojiUrlBuilder(id: id, animated: true, size: cdnSize),
          cacheKey: 'emoji_${id}_a2_$cdnSize',
          size: size,
          fallback: staticImage,
        ),
      ),
    );
  }

  Widget _buildStaticCustomImage({
    required String id,
    required int cdnSize,
    required double size,
    required int px,
    required Widget errorChild,
  }) {
    return CachedNetworkImage(
      imageUrl: customEmojiUrlBuilder(id: id, animated: false, size: cdnSize),
      cacheKey: 'emoji_${id}_s_$cdnSize',
      width: size,
      height: size,
      // Capping both decode axes stretches non-square emoji: https://feedback.fluxer.com/p/1836
      memCacheWidth: px,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => errorChild,
    );
  }
}

Widget _allowImageFrameAnimation(BuildContext context, Widget child) {
  if (!MediaQuery.disableAnimationsOf(context)) {
    return child;
  }
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: false),
    child: child,
  );
}
