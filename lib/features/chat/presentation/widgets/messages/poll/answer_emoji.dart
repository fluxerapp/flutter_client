import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_app/shared/utils/emoji/image_cache.dart';
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';

class PollAnswerEmoji extends StatelessWidget {
  const PollAnswerEmoji({required this.emoji, super.key});

  static const double _kSize = 20;

  final PollEmoji emoji;

  @override
  Widget build(BuildContext context) {
    final String? id = emoji.id;
    return ExcludeSemantics(
      child: id == null
          ? UnicodeEmojiWidget(emoji: emoji.name, size: _kSize)
          : CachedEmojiImage(
              emojiId: id,
              animated: emoji.animated,
              requestSize: kCustomEmojiFetchSize,
              size: _kSize,
            ),
    );
  }
}
