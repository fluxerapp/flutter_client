import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/music/note_painter.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageMusicToggle extends ConsumerWidget {
  const VoiceStageMusicToggle({super.key});

  static const double _kSize = 32;
  static const double _kIconSize = 20;
  static const double _kHoverMix = 0.1;
  static const Color _kClear = Color(0x00000000);

  String _label(FluxerLocalizations l10n, StageWaitingMusic music) =>
      switch (music.blocked) {
        StageMusicBlock.live => l10n.stageMusicLive,
        StageMusicBlock.deafened => l10n.stageMusicDeafened,
        StageMusicBlock.mic => l10n.stageMusicMicOn,
        StageMusicBlock.streamer => l10n.stageMusicStreamer,
        null => music.on ? l10n.stageMusicTurnOff : l10n.stageMusicTurnOn,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StageWaitingMusic music = ref.watch(stageWaitingMusicStateProvider);
    final bool blocked = music.blocked != null;
    final bool muted = blocked || !music.on;
    final String label = _label(FluxerLocalizations.of(context), music);
    final colors = context.colors;
    return FluxerTooltip(
      message: label,
      maxWidth: FluxerTooltipMaxWidth.xl,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: () {
          if (!blocked) {
            ref.read(stageWaitingMusicStateProvider.notifier).toggle();
          }
        },
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusMd,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          final Color foreground = blocked
              ? colors.textTertiary
              : hovered
              ? colors.controlButtonHoverText
              : colors.controlButtonNormalText;
          final Widget box = AnimatedContainer(
            duration: context.motion.fast,
            width: _kSize,
            height: _kSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hovered
                  ? fluxerCssColorMix(
                      colors.controlButtonNormalText,
                      _kClear,
                      _kHoverMix,
                    )
                  : _kClear,
              borderRadius: context.layout.radiusMd,
            ),
            child: CustomPaint(
              size: const Size.square(_kIconSize),
              painter: VoiceStageMusicNotePainter(
                color: foreground,
                muted: muted,
              ),
            ),
          );
          if (!blocked) {
            return box;
          }
          return MouseRegion(cursor: SystemMouseCursors.forbidden, child: box);
        },
      ),
    );
  }
}
