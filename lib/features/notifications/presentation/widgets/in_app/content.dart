import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/countdown.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/markdown/message_markdown_settings.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class InAppNotificationContent extends ConsumerWidget {
  const InAppNotificationContent({
    required this.message,
    this.progress,
    super.key,
  });

  static const double _kAvatarSize = 36;
  static const double _kLineGap = 2;

  final InAppMessage message;
  final Animation<double>? progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final layout = context.layout;
    final textStyles = context.textStyles;
    final TextStyle titleStyle = textStyles.label.copyWith(
      fontWeight: FontWeight.w600,
      color: colors.textPrimary,
    );
    final TextStyle subtitleStyle = textStyles.bodySmall.copyWith(
      color: colors.textTertiary,
    );
    final TextStyle bodyStyle = textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
    );
    final String? subtitle = message.subtitle;
    return Padding(
      padding: EdgeInsets.all(layout.s3),
      child: Row(
        children: <Widget>[
          InAppNotificationCountdown(
            progress: progress,
            child: FluxerAvatar(
              imageUrl: message.avatarUrl,
              fallbackText: message.title,
              size: _kAvatarSize,
            ),
          ),
          SizedBox(width: layout.s3),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(text: message.title, style: titleStyle),
                      if (subtitle != null && subtitle.isNotEmpty)
                        TextSpan(text: ' · $subtitle', style: subtitleStyle),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: _kLineGap),
                _body(context, ref, bodyStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, WidgetRef ref, TextStyle style) {
    final String? markdown = message.markdown;
    if (markdown == null) {
      return Text(
        message.body,
        style: style,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
    final MessageMarkdownSettings settings =
        MessageMarkdownSettingsScope.maybeOf(context) ??
        MessageMarkdownSettings.watch(ref, context);
    return IgnorePointer(
      child: SizedBox(
        width: double.infinity,
        child: MessageMarkdownSettingsScope(
          settings: MessageMarkdownSettings(
            use12Hour: settings.use12Hour,
            alwaysUnderlineLinks: settings.alwaysUnderlineLinks,
            dimStrikethroughText: settings.dimStrikethroughText,
            animateCustomEmoji: false,
            enableTextSelection: false,
            searchEngines: settings.searchEngines,
          ),
          child: MessageMarkdown(
            data: markdown,
            channelId: message.channelId,
            guildId: message.guildId,
            messageId: message.messageId,
            mentionChannels: message.mentionChannels,
            markdownContext: FluxerMarkdownContext.restrictedInlineReply,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            baseStyle: style,
          ),
        ),
      ),
    );
  }
}
