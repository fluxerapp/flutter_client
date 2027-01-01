import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/unread_or_last_known_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/channel_join_sheet_result.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_unread_badge.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetChatButton extends ConsumerWidget {
  const VoiceJoinSheetChatButton({required this.channelId, super.key});

  final String channelId;

  static const double _kIconSize = 22;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String label = voiceChatAccessibilityLabel(
      l10n: FluxerLocalizations.of(context),
      unread: ref.watch(channelUnreadOrLastKnownProvider(channelId)),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        FluxerTooltip(
          message: label,
          excludeFromSemantics: true,
          child: FluxerTappable(
            onTap: () =>
                Navigator.of(context).pop(const VoiceChannelJoinOpenChat()),
            semanticLabel: label,
            excludeChildSemantics: true,
            focusRingRadius: context.layout.radiusFull,
            builder: (BuildContext context, Set<WidgetState> states) =>
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colors.buttonSecondaryFill,
                  ),
                  child: SizedBox.square(
                    dimension: context.layout.touchTargetMin,
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIconsFill.chatTeardrop,
                        size: _kIconSize,
                        color: context.colors.buttonSecondaryText,
                      ),
                    ),
                  ),
                ),
          ),
        ),
        VoiceChatUnreadBadge(channelId: channelId),
      ],
    );
  }
}
