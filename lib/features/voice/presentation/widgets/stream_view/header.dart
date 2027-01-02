import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/voice/control_pill.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/glide.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamHeader extends StatelessWidget {
  const VoiceStreamHeader({
    required this.stream,
    required this.streamer,
    required this.filled,
    required this.switcherOpen,
    required this.onBack,
    required this.backLabel,
    required this.onToggleSwitcher,
    required this.onStop,
    required this.titleFocusNode,
    required this.rect,
    required this.space,
    super.key,
  });

  final VoiceState stream;
  final GuildUserDisplay? streamer;
  final bool filled;
  final bool switcherOpen;
  final VoidCallback onBack;
  final String backLabel;
  final VoidCallback onToggleSwitcher;
  final VoidCallback onStop;
  final FocusNode titleFocusNode;
  final Rect rect;
  final Size space;

  static const double _kShortStopWidth = 480;
  static const double _kIconStopWidth = 280;
  static const double _kGap = 8;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool rtl = Directionality.of(context) == TextDirection.rtl;
        final double scaled =
            constraints.maxWidth /
            MediaQuery.textScalerOf(context).scale(1).clamp(1, 3);
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        final Widget title = Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VoiceControlPillButton(
              icon: PhosphorIconsBold.caretDown,
              label: backLabel,
              onPressed: onBack,
            ),
            Flexible(
              child: _Title(
                stream: stream,
                streamer: streamer,
                switcherOpen: switcherOpen,
                focusNode: titleFocusNode,
                onPressed: onToggleSwitcher,
              ),
            ),
          ],
        );
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: _kGap,
          children: <Widget>[
            Flexible(
              child: VoiceStreamGlide(
                anchor: rtl ? rect.topRight : rect.topLeft,
                space: space,
                child: filled
                    ? VoiceControlPill(padding: EdgeInsets.zero, child: title)
                    : title,
              ),
            ),
            VoiceStreamGlide(
              anchor: rtl ? rect.topLeft : rect.topRight,
              space: space,
              child: _StopButton(
                label: scaled < _kIconStopWidth
                    ? null
                    : scaled < _kShortStopWidth
                    ? l10n.voiceStreamStop
                    : l10n.voiceStopWatching,
                onPressed: onStop,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    required this.stream,
    required this.streamer,
    required this.switcherOpen,
    required this.focusNode,
    required this.onPressed,
  });

  final VoiceState stream;
  final GuildUserDisplay? streamer;
  final bool switcherOpen;
  final FocusNode focusNode;
  final VoidCallback onPressed;

  static const double _kAvatarSize = 32;
  static const double _kCaretSize = 16;
  static const double _kGap = 10;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String name = streamer?.displayName ?? stream.userId;
    return FluxerTappable(
      focusNode: focusNode,
      semanticLabel: l10n.voiceA11yScreenOf(name),
      semanticHint: l10n.voiceStreamSwitch,
      expanded: switcherOpen,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusFull,
      onTap: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 14),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: _kGap,
          children: <Widget>[
            FluxerAvatar.user(
              userId: stream.userId,
              imageUrl: streamer?.avatarUrl,
              fallbackText: name,
              avatarColor: streamer?.avatarColor,
              size: _kAvatarSize,
              showStatus: false,
            ),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.voiceA11yScreenOf(name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                      height: 20 / 15,
                    ),
                  ),
                  StreamViewerCount(stream: stream),
                ],
              ),
            ),
            AnimatedRotation(
              turns: switcherOpen ? 0.5 : 0,
              duration: context.motion.normal,
              curve: context.motion.curve,
              child: PhosphorIcon(
                PhosphorIconsBold.caretDown,
                size: _kCaretSize,
                color: context.colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StreamViewerCount extends ConsumerWidget {
  const StreamViewerCount({required this.stream, super.key});

  final VoiceState stream;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? connectionId = stream.connectionId;
    final int count = connectionId == null
        ? 0
        : ref.watch(
            streamViewersProvider(
              connectionId,
            ).select((StreamViewers viewers) => viewers.count),
          );
    if (count == 0) {
      return const SizedBox.shrink();
    }
    return Text(
      FluxerLocalizations.of(context).voiceStreamViewersCount(count),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.textStyles.smallText.copyWith(
        color: context.colors.textSecondary,
      ),
    );
  }
}

class _StopButton extends StatelessWidget {
  const _StopButton({required this.label, required this.onPressed});

  final String? label;
  final VoidCallback onPressed;

  static const double _kIconSize = 20;
  static const double _kPressedOpacity = 0.6;

  @override
  Widget build(BuildContext context) {
    final String? label = this.label;
    return FluxerTappable(
      semanticLabel: FluxerLocalizations.of(context).voiceStopWatching,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusFull,
      onTap: onPressed,
      builder: (BuildContext context, Set<WidgetState> states) => Opacity(
        opacity: states.contains(WidgetState.pressed) ? _kPressedOpacity : 1,
        child: Container(
          constraints: const BoxConstraints(
            minWidth: VoiceControlPillButton.kSize,
            minHeight: VoiceControlPillButton.kSize,
          ),
          padding: EdgeInsets.symmetric(horizontal: label == null ? 0 : 16),
          decoration: BoxDecoration(
            color: context.colors.backgroundTertiary,
            borderRadius: context.layout.radiusFull,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: <Widget>[
              PhosphorIcon(
                PhosphorIconsFill.eyeSlash,
                size: _kIconSize,
                color: context.colors.textPrimary,
              ),
              if (label != null)
                Text(
                  label,
                  maxLines: 1,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
