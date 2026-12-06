import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/widgets/emoji_info_preview.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const double _kPreviewSize = 32;
const double _kMaxWidth = 264;

class MessageEmojiTooltipContent extends StatelessWidget {
  const MessageEmojiTooltipContent({required this.emoji, super.key});

  final EmojiInfoData emoji;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _kMaxWidth),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          EmojiInfoPreview(emoji: emoji, size: _kPreviewSize),
          SizedBox(width: context.layout.s2),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  emoji.displayName,
                  textAlign: TextAlign.start,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.messageEmojiTooltipHint,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: context.colors.textPrimaryMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
