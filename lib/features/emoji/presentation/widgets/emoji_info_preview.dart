import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_image_cache.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';

class EmojiInfoPreview extends StatelessWidget {
  const EmojiInfoPreview({required this.emoji, required this.size, super.key});

  final EmojiInfoData emoji;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: size,
        height: size,
        child: emoji.isCustom
            ? CachedEmojiImage(
                emojiId: emoji.id!,
                animated: emoji.animated,
                requestSize: kCustomEmojiFetchSize,
                size: size,
              )
            : UnicodeEmojiWidget(emoji: emoji.unicodeSurrogate, size: size),
      ),
    );
  }
}
