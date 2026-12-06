import 'package:flutter/widgets.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class UnicodeEmojiWidget extends StatelessWidget {
  const UnicodeEmojiWidget({
    required this.emoji,
    required this.size,
    this.semanticLabel,
    super.key,
  });

  final String emoji;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final unicode = resolveUnicodeEmoji(emoji);
    final url = getTwemojiUrl(unicode);
    final fallback = SystemEmojiFallback(emoji: unicode, size: size);
    final Widget body = url == null
        ? fallback
        : CachedEmojiAssetImage(url: url, size: size, fallback: fallback);
    return Semantics(
      label: semanticLabel ?? unicode,
      excludeSemantics: true,
      child: body,
    );
  }
}
