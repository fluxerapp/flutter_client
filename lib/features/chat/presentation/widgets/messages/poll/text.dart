import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_spoiler_sync_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/spoiler_reveal_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class PollText extends ConsumerWidget {
  const PollText({
    required this.text,
    required this.style,
    this.channelId,
    this.messageId,
    this.interactive = false,
    this.revealSpoilers = false,
    this.maxLines,
    super.key,
  });

  static const double _kSubtextScale = 0.8125;

  final String text;
  final TextStyle style;
  final String? channelId;
  final String? messageId;
  final bool interactive;
  final bool revealSpoilers;
  final int? maxLines;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? channelId = this.channelId;
    final ({String text, bool subtext}) parts = splitPollSubtext(text);
    return MessageMarkdown(
      data: parts.text,
      baseStyle: parts.subtext
          ? style.copyWith(
              color: context.colors.textTertiary,
              fontSize: (style.fontSize ?? 14) * _kSubtextScale,
              fontWeight: FontWeight.w400,
            )
          : style,
      channelId: channelId,
      messageId: messageId,
      markdownContext: FluxerMarkdownContext.restrictedPollText,
      interactive: interactive,
      revealSpoilers:
          revealSpoilers || watchRevealSpoilers(ref, channelId ?? ''),
      spoilerSyncController: channelId == null
          ? null
          : ref.watch(channelSpoilerSyncProvider(channelId)),
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
    );
  }
}
