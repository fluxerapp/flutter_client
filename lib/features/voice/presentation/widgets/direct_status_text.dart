import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/providers/direct_connection_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/direct_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class DirectStatusText extends ConsumerWidget {
  const DirectStatusText({
    this.detailed = false,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final bool detailed;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final EngineDirect? direct = ref.watch(directConnectionProvider);
    if (direct == null || !showsDirectStatus(direct)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? guildId = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
    );
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final String label = directStatusLabel(l10n, direct);
    final String details = directStatusDetails(
      l10n,
      direct,
      displayName: (String userId) =>
          watchGuildScopedUserDisplay(
            ref: ref,
            userId: userId,
            guildId: guildId,
            currentUserId: currentUserId,
          )?.displayName ??
          userId,
    ).join(' ');
    final colors = context.colors;
    final Color color = isDirectBroken(direct)
        ? colors.statusDanger
        : direct.isConnected
        ? colors.statusOnline
        : colors.textSecondary;
    final TextStyle style = context.textStyles.timestamp.copyWith(
      color: color,
      fontWeight: FontWeight.w500,
      height: 16 / 12,
    );
    final Widget text = Text.rich(
      TextSpan(
        children: <InlineSpan>[
          TextSpan(text: label),
          if (detailed && details.isNotEmpty)
            TextSpan(
              text: '\n$details',
              style: TextStyle(color: colors.textSecondary),
            ),
        ],
      ),
      style: style,
      maxLines: detailed ? null : 1,
      overflow: detailed ? null : TextOverflow.ellipsis,
    );
    final Widget status = Semantics(
      container: true,
      liveRegion: !detailed,
      label: details.isEmpty ? label : '$label. $details',
      excludeSemantics: true,
      child: text,
    );
    return Padding(
      padding: padding,
      child: detailed || details.isEmpty
          ? status
          : Tooltip(
              message: details,
              excludeFromSemantics: true,
              child: status,
            ),
    );
  }
}
