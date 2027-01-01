import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/chat_button.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetHeader extends ConsumerWidget {
  const VoiceJoinSheetHeader({
    required this.channelId,
    required this.type,
    required this.title,
    this.subtitle,
    this.live = false,
    super.key,
  });

  final String channelId;
  final ChannelType type;
  final String title;
  final String? subtitle;
  final bool live;

  static const String kLiveSlot = '\u0000';

  static const double _kTileSize = 48;
  static const double _kIconSize = 26;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool showChat =
        ref.watch(voiceChannelTextChatSupportedProvider(channelId)).value ??
        false;
    final String? subtitle = this.subtitle;
    return Row(
      spacing: context.layout.s3,
      children: <Widget>[
        ExcludeSemantics(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: live
                  ? context.colors.onlineTintFill
                  : context.colors.backgroundTertiary,
              borderRadius: context.layout.radiusXl,
            ),
            child: SizedBox.square(
              dimension: _kTileSize,
              child: Center(
                child: ChannelIcon(
                  type: type,
                  size: _kIconSize,
                  color: live
                      ? context.colors.onlineTintForeground
                      : context.colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 2,
            children: <Widget>[
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: context.textStyles.heading.copyWith(height: 1.25),
                ),
              ),
              if (subtitle != null)
                Text.rich(
                  _subtitleSpan(context, subtitle),
                  style: context.textStyles.bodySmall.copyWith(height: 1.35),
                ),
            ],
          ),
        ),
        if (showChat) VoiceJoinSheetChatButton(channelId: channelId),
      ],
    );
  }

  TextSpan _subtitleSpan(BuildContext context, String text) {
    final TextSpan liveWord = TextSpan(
      text: FluxerLocalizations.of(context).voiceLiveBadge,
      style: TextStyle(
        color: context.colors.onlineTintForeground,
        fontWeight: FontWeight.w600,
      ),
    );
    return TextSpan(
      children: <InlineSpan>[
        for (final (int index, String part)
            in text.split(kLiveSlot).indexed) ...<InlineSpan>[
          if (index > 0) liveWord,
          TextSpan(text: part),
        ],
      ],
    );
  }
}
