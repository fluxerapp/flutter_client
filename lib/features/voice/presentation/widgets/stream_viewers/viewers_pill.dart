import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_style.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_anchor.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:intl/intl.dart';

class VoiceStreamViewersPill extends ConsumerWidget {
  const VoiceStreamViewersPill({
    required this.stream,
    this.compact = false,
    this.dense = false,
    super.key,
  });

  final VoiceState stream;
  final bool compact;
  final bool dense;

  static const double _kHeight = 24;
  static const double _kCompactHeight = 22;
  static const double _kRadius = 8;
  static const double _kCompactRadius = 7;
  static const double _kPadding = 6;
  static const double _kGap = 3;
  static const double _kIconSize = 14;
  static const double _kFontSize = 10;

  double get _height => dense
      ? kVoiceTileHudChipHeight
      : compact
      ? _kCompactHeight
      : _kHeight;

  double get _radius => dense
      ? kVoiceTileHudChipRadius
      : compact
      ? _kCompactRadius
      : _kRadius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? connectionId = stream.connectionId;
    final StreamViewers viewers = connectionId == null
        ? StreamViewers.none
        : ref.watch(streamViewersProvider(connectionId));
    if (viewers.isEmpty) {
      return const SizedBox.shrink();
    }
    final String count = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    ).format(viewers.count);
    return VoiceStreamViewersAnchor(
      stream: stream,
      viewers: viewers,
      touchAlignment: AlignmentDirectional.topEnd,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool highlighted =
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused);
        return AnimatedContainer(
          duration: context.motion.fast,
          height: _height,
          constraints: BoxConstraints(minWidth: _height),
          padding: const EdgeInsets.symmetric(horizontal: _kPadding),
          decoration: voiceTileHudChipDecoration(
            color: highlighted
                ? VoiceDesktopStage.kSurfaceHover
                : VoiceDesktopStage.kSurface,
            radius: _radius,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: _kGap,
            children: <Widget>[
              const PhosphorIcon(
                PhosphorIconsFill.eye,
                size: _kIconSize,
                color: Colors.white,
              ),
              Text(
                count,
                style:
                    voiceDesktopTileTextStyle(
                      context,
                      fontSize: _kFontSize,
                      fontWeight: FontWeight.w600,
                    ).copyWith(
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
