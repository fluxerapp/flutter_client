import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/voice/domain/ended_stream.dart';
import 'package:fluxer_app/features/voice/domain/live_stream.dart';
import 'package:fluxer_app/features/voice/providers/live_streams_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

class VoiceStreamEndedPanel extends ConsumerWidget {
  const VoiceStreamEndedPanel({
    required this.ended,
    required this.guildId,
    required this.onWatch,
    required this.onReturn,
    super.key,
  });

  final EndedStream ended;
  final String? guildId;
  final ValueChanged<String> onWatch;
  final VoidCallback onReturn;

  static const double _kAvatarSize = 56;
  static const int _kOffersMax = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final GuildUserDisplay? streamer = watchGuildScopedUserDisplay(
      ref: ref,
      userId: ended.userId,
      guildId: guildId,
      currentUserId: currentUserId,
    );
    final String name = streamer?.displayName ?? ended.userId;
    final List<LiveStream> others = <LiveStream>[
      for (final LiveStream live in ref.watch(liveStreamsProvider))
        if (live.tileId != ended.tileId) live,
    ];
    return ColoredBox(
      color: context.colors.chatBackground,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: <Widget>[
                FluxerAvatar.user(
                  userId: ended.userId,
                  imageUrl: streamer?.avatarUrl,
                  fallbackText: name,
                  avatarColor: streamer?.avatarColor,
                  size: _kAvatarSize,
                  showStatus: false,
                ),
                Semantics(
                  liveRegion: true,
                  header: true,
                  child: Text(
                    l10n.voiceStreamEnded(name),
                    textAlign: TextAlign.center,
                    style: context.textStyles.heading.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                if (others.isNotEmpty)
                  Text(
                    l10n.voiceStreamOthersLive(others.length),
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: <Widget>[
                    for (final (int index, LiveStream live)
                        in others.take(_kOffersMax).indexed)
                      _WatchButton(
                        live: live,
                        primary: index == 0,
                        onPressed: () => onWatch(live.tileId),
                      ),
                    FluxerButton.secondary(
                      fitContent: true,
                      label: l10n.voicePipReturnToCallLabel,
                      onPressed: onReturn,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WatchButton extends ConsumerWidget {
  const _WatchButton({
    required this.live,
    required this.primary,
    required this.onPressed,
  });

  final LiveStream live;
  final bool primary;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GuildUserDisplay? streamer = watchGuildScopedUserDisplay(
      ref: ref,
      userId: live.voice.userId,
      guildId: live.voice.guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    final String label = FluxerLocalizations.of(
      context,
    ).voiceStreamWatchPerson(streamer?.displayName ?? live.voice.userId);
    return primary
        ? FluxerButton.primary(
            label: label,
            fitContent: true,
            onPressed: onPressed,
          )
        : FluxerButton.secondary(
            label: label,
            fitContent: true,
            onPressed: onPressed,
          );
  }
}
