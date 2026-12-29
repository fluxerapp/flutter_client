import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_app/shared/utils/emoji/image_cache.dart';
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';

class SoundGlyph extends StatelessWidget {
  const SoundGlyph({
    required this.emojiId,
    required this.emojiName,
    required this.size,
    this.imageSize,
    this.animated = false,
    this.fallbackColor,
    super.key,
  });

  final String? emojiId;
  final String? emojiName;
  final double size;
  final double? imageSize;
  final bool animated;
  final Color? fallbackColor;

  @override
  Widget build(BuildContext context) {
    final String? id = emojiId;
    final String? name = emojiName;
    return ExcludeSemantics(
      child: id != null
          ? CachedEmojiImage(
              emojiId: id,
              animated: animated,
              requestSize: kCustomEmojiFetchSize,
              size: imageSize ?? size,
            )
          : name != null
          ? UnicodeEmojiWidget(emoji: name, size: size)
          : PhosphorIcon(
              PhosphorIconsFill.speakerHigh,
              size: size,
              color: fallbackColor ?? context.colors.textTertiary,
            ),
    );
  }
}
