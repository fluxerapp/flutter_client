import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/utils/channel_details_handheld.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/domain/live_stream.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_sheet.dart';
import 'package:fluxer_app/features/voice/providers/live_streams_provider.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamSwitcherLayer extends StatelessWidget {
  const VoiceStreamSwitcherLayer({
    required this.isOpen,
    required this.header,
    required this.size,
    required this.watchedTileId,
    required this.stream,
    required this.onPick,
    required this.onClose,
    super.key,
  });

  final bool isOpen;
  final Rect header;
  final Size size;
  final String watchedTileId;
  final VoiceState stream;
  final ValueChanged<String> onPick;
  final VoidCallback onClose;

  static const double _kScaleFrom = 0.96;

  @override
  Widget build(BuildContext context) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        if (isOpen)
          ExcludeSemantics(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onClose,
            ),
          ),
        PositionedDirectional(
          start: rtl ? size.width - header.right : header.left,
          top: header.bottom + StreamViewLayout.kGap,
          width: math.min(
            VoiceStreamSwitcher.kWidth,
            math.max(0, header.width),
          ),
          child: AnimatedSwitcher(
            duration: context.motion.normal,
            switchInCurve: context.motion.curve,
            switchOutCurve: context.motion.curve,
            transitionBuilder: (Widget child, Animation<double> animation) =>
                FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(
                      begin: _kScaleFrom,
                      end: 1,
                    ).animate(animation),
                    alignment: rtl ? Alignment.topRight : Alignment.topLeft,
                    child: child,
                  ),
                ),
            child: !isOpen
                ? const SizedBox.shrink()
                : ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: math.max(
                        0,
                        size.height - header.bottom - StreamViewLayout.kGap * 2,
                      ),
                    ),
                    child: VoiceStreamSwitcher(
                      watchedTileId: watchedTileId,
                      stream: stream,
                      onPick: onPick,
                      onClose: onClose,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class VoiceStreamSwitcher extends ConsumerWidget {
  const VoiceStreamSwitcher({
    required this.watchedTileId,
    required this.stream,
    required this.onPick,
    required this.onClose,
    super.key,
  });

  final String watchedTileId;
  final VoiceState stream;
  final ValueChanged<String> onPick;
  final VoidCallback onClose;

  static const double kWidth = 300;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<LiveStream> streams = ref.watch(liveStreamsProvider);
    final String? channelId = stream.channelId;
    final Channel? channel = stream.guildId == null || channelId == null
        ? null
        : ref.watch(channelByIdProvider(channelId)).value;
    return Material(
      color: context.colors.backgroundFloating,
      shape: RoundedRectangleBorder(
        borderRadius: context.layout.radiusXxl,
        side: BorderSide(color: context.colors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(8),
        children: <Widget>[
          for (final LiveStream live in streams)
            _StreamRow(
              key: ValueKey<String>(live.tileId),
              stream: live.voice,
              watched: live.tileId == watchedTileId,
              onPressed: () => onPick(live.tileId),
            ),
          Divider(height: 9, color: context.colors.borderColor),
          _SpectatorsRow(
            onPressed: () {
              onClose();
              unawaited(showStreamViewersSheet(context, stream: stream));
            },
          ),
          if (channel != null)
            _ChannelRow(
              channel: channel,
              onPressed: () {
                onClose();
                unawaited(
                  openHandheldChannelDetailsAndJump(
                    context,
                    ref: ref,
                    container: ref.container,
                    channel: channel,
                    dm: null,
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.leading,
    required this.title,
    required this.semanticLabel,
    required this.onPressed,
    this.subtitle,
    this.trailing,
    this.selected = false,
  });

  final Widget leading;
  final String title;
  final String semanticLabel;
  final VoidCallback onPressed;
  final Widget? subtitle;
  final Widget? trailing;
  final bool selected;

  static const double _kHeight = 56;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      semanticLabel: semanticLabel,
      selected: selected,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusXl,
      onTap: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        constraints: const BoxConstraints(minHeight: _kHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? context.colors.backgroundModifierSelected
              : states.contains(WidgetState.pressed)
              ? context.colors.backgroundModifierHover
              : null,
          borderRadius: context.layout.radiusXl,
        ),
        child: Row(
          spacing: 12,
          children: <Widget>[
            SizedBox.square(dimension: 32, child: Center(child: leading)),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ?subtitle,
                ],
              ),
            ),
            if (selected)
              PhosphorIcon(
                PhosphorIconsBold.check,
                size: 20,
                color: context.colors.textPrimary,
              ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _StreamRow extends ConsumerWidget {
  const _StreamRow({
    required this.stream,
    required this.watched,
    required this.onPressed,
    super.key,
  });

  final VoiceState stream;
  final bool watched;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GuildUserDisplay? streamer = watchGuildScopedUserDisplay(
      ref: ref,
      userId: stream.userId,
      guildId: stream.guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    final String name = streamer?.displayName ?? stream.userId;
    return _Row(
      leading: FluxerAvatar.user(
        userId: stream.userId,
        imageUrl: streamer?.avatarUrl,
        fallbackText: name,
        avatarColor: streamer?.avatarColor,
        showStatus: false,
      ),
      title: l10n.voiceA11yScreenOf(name),
      semanticLabel: watched
          ? '${l10n.voiceA11yScreenOf(name)}, ${l10n.voiceStreamWatchingNow}'
          : l10n.voiceStreamWatchPerson(name),
      selected: watched,
      onPressed: onPressed,
      subtitle: watched
          ? Text(
              l10n.voiceStreamWatchingNow,
              style: context.textStyles.smallText.copyWith(
                color: context.colors.textSecondary,
              ),
            )
          : StreamViewerCount(stream: stream),
    );
  }
}

class _SpectatorsRow extends StatelessWidget {
  const _SpectatorsRow({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(context).voiceStreamSpectators;
    return _Row(
      leading: PhosphorIcon(
        PhosphorIconsFill.eye,
        size: 20,
        color: context.colors.textPrimary,
      ),
      title: label,
      semanticLabel: label,
      onPressed: onPressed,
    );
  }
}

class _ChannelRow extends StatelessWidget {
  const _ChannelRow({required this.channel, required this.onPressed});

  final Channel channel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final String hint = FluxerLocalizations.of(
      context,
    ).channelHeaderOpenDetails;
    return _Row(
      leading: ChannelIcon(
        type: channel.type,
        color: context.colors.textPrimary,
      ),
      title: channel.name,
      semanticLabel: '${channel.name}, $hint',
      onPressed: onPressed,
      trailing: PhosphorIcon(
        PhosphorIconsBold.caretRight,
        size: 16,
        color: context.colors.textSecondary,
      ),
    );
  }
}
