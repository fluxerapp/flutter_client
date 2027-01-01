import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/ui/voice/stream_preview_image.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_shares_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetSharePreview extends StatelessWidget {
  const VoiceJoinSheetSharePreview({
    required this.share,
    required this.previewUrl,
    required this.onWatch,
    super.key,
  });

  final ChannelShare share;
  final String? previewUrl;
  final VoidCallback? onWatch;

  @override
  Widget build(BuildContext context) {
    final String? previewUrl = this.previewUrl;
    final VoidCallback? onWatch = this.onWatch;
    const Widget missing = _MissingPreview();
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ExcludeSemantics(
          child: previewUrl == null
              ? missing
              : VoiceStreamPreviewImage(
                  previewUrl: previewUrl,
                  fallback: missing,
                  dimmed: false,
                ),
        ),
        Padding(
          padding: EdgeInsets.all(context.layout.s2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Align(
                alignment: AlignmentDirectional.topStart,
                child: _ShareName(person: share.person),
              ),
              if (onWatch != null)
                Align(
                  alignment: AlignmentDirectional.bottomEnd,
                  child: _WatchButton(
                    name: share.person.displayName,
                    onPressed: onWatch,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ShareName extends StatelessWidget {
  const _ShareName({required this.person});

  final VoiceSidebarParticipant person;

  static const double _kFaceSize = 24;
  static const double _kFontSize = 14;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      label: '${person.displayName}, ${l10n.stageJoinSheetSharingScreen}',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.mediaOverlayFill,
          borderRadius: context.layout.radiusFull,
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            context.layout.s1,
            context.layout.s1,
            context.layout.s2,
            context.layout.s1,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.layout.s2,
            children: <Widget>[
              FluxerAvatar.user(
                userId: person.userId,
                imageUrl: person.avatarUrl,
                fallbackText: person.displayName,
                avatarColor: person.avatarColor,
                size: _kFaceSize,
                showStatus: false,
              ),
              Flexible(
                child: Text(
                  person.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.username.copyWith(
                    color: context.colors.mediaOverlayForeground,
                    fontSize: _kFontSize,
                    height: 1.3,
                  ),
                ),
              ),
              const FluxerLiveBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

class _WatchButton extends StatelessWidget {
  const _WatchButton({required this.name, required this.onPressed});

  final String name;
  final VoidCallback onPressed;

  static const double _kIconSize = 20;
  static const double _kFontSize = 15;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Color foreground = context.colors.mediaOverlayForeground;
    return FluxerTappable(
      onTap: onPressed,
      semanticLabel: l10n.voiceJoinSheetWatchPerson(name),
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusXl,
      builder: (BuildContext context, Set<WidgetState> _) => Container(
        constraints: BoxConstraints(minHeight: context.layout.touchTargetMin),
        padding: EdgeInsets.symmetric(
          horizontal: context.layout.s3,
          vertical: context.layout.s1,
        ),
        decoration: BoxDecoration(
          color: context.colors.mediaOverlayFill,
          borderRadius: context.layout.radiusXl,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.layout.s2,
            children: <Widget>[
              PhosphorIcon(
                PhosphorIconsFill.monitorPlay,
                size: _kIconSize,
                color: foreground,
              ),
              Text(
                l10n.voiceJoinSheetWatch,
                style: context.textStyles.channelName.copyWith(
                  color: foreground,
                  fontSize: _kFontSize,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MissingPreview extends StatelessWidget {
  const _MissingPreview();

  static const double _kIconSize = 32;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Color.alphaBlend(
      FluxerBottomSheet.cardColorOf(context),
      context.colors.backgroundSecondaryAlt,
    ),
    child: Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: context.layout.s2,
          children: <Widget>[
            PhosphorIcon(
              PhosphorIconsFill.monitor,
              size: _kIconSize,
              color: context.colors.textPrimaryMuted,
            ),
            Text(
              FluxerLocalizations.of(context).userProfileVoiceNoPreview,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textPrimaryMuted,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
