import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/voice_stream_preview_tile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const Duration _kOpenDelay = Duration(milliseconds: 200);
const Duration _kCloseDelay = Duration(milliseconds: 150);
const double _kCardWidth = 240;
const double _kPreviewHeight = 120;
const double _kGap = 16;

class VoiceStreamHoverCardRegion extends StatelessWidget {
  const VoiceStreamHoverCardRegion({
    required this.enabled,
    required this.previewUrl,
    required this.isWatching,
    required this.onWatch,
    required this.child,
    super.key,
  });

  final bool enabled;
  final String? previewUrl;
  final bool isWatching;
  final Future<void> Function()? onWatch;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Future<void> Function()? onWatch = this.onWatch;
    return FluxerHoverPopout(
      enabled: enabled,
      openDelay: _kOpenDelay,
      closeDelay: _kCloseDelay,
      targetAnchor: Alignment.centerRight,
      followerAnchor: Alignment.centerLeft,
      offset: const Offset(_kGap, 0),
      popoutBuilder: (BuildContext _, VoidCallback hide) =>
          VoiceStreamHoverCard(
            previewUrl: previewUrl,
            isWatching: isWatching,
            onWatch: onWatch == null
                ? null
                : () async {
                    hide();
                    await onWatch();
                  },
          ),
      child: child,
    );
  }
}

class VoiceStreamHoverCard extends StatelessWidget {
  const VoiceStreamHoverCard({
    required this.previewUrl,
    required this.isWatching,
    required this.onWatch,
    super.key,
  });

  final String? previewUrl;
  final bool isWatching;
  final Future<void> Function()? onWatch;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Container(
      width: _kCardWidth,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusMd,
        boxShadow: fluxerDesktopPanelShadow(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          VoiceStreamPreviewTile(
            previewUrl: previewUrl,
            isWatching: isWatching,
            onWatch: onWatch,
            height: _kPreviewHeight,
            borderRadius: BorderRadius.zero,
          ),
          ColoredBox(
            color: colors.backgroundTertiary,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 13.6,
                vertical: 12,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  FluxerButton.primary(
                    label: isWatching
                        ? l10n.userProfileVoiceWatching
                        : l10n.voiceWatchStream,
                    icon: PhosphorIconsFill.monitorPlay,
                    size: FluxerButtonSize.compact,
                    onPressedAsync: isWatching ? null : onWatch,
                  ),
                  const SizedBox(height: 6.4),
                  Text(
                    l10n.voiceStreamDoubleClickTip,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodySmall.copyWith(
                      fontSize: 11.2,
                      height: 1.3,
                      color: colors.textPrimaryMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
