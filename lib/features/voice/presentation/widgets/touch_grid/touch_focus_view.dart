import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_filmstrip.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/focus_layout_metrics.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_config.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/media/watched_video_tile.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceTouchFocusView extends StatelessWidget {
  const VoiceTouchFocusView({
    required this.size,
    required this.main,
    required this.secondary,
    required this.compact,
    required this.call,
    required this.cardBuilder,
    this.embedded = false,
    super.key,
  });

  final Size size;
  final VoiceGridTile main;
  final List<VoiceGridTile> secondary;
  final bool compact;
  final VoiceGridCallData call;
  final VoiceGridCardBuilder cardBuilder;
  final bool embedded;

  double get _inset =>
      embedded ? voiceFocusEmbeddedInset : voiceGridEdgePaddingPx;

  bool get _landscape =>
      embedded ? voiceFocusEmbeddedLandscape(size) : size.width > size.height;

  @override
  Widget build(BuildContext context) {
    final bool showsVideo = voiceFocusMainSupportsVideoFullscreen(
      source: main.source,
      voice: main.data.voice,
      isWatching: call.isWatching(main),
    );
    if (showsVideo && call.screenShareExpanded) {
      return SizedBox.fromSize(
        size: size,
        child: cardBuilder(
          main,
          VoiceGridCardSlot(isFocusMain: true, edgeToEdge: true, size: size),
        ),
      );
    }
    final Widget stage = _buildStage();
    if (showsVideo && (!embedded || _landscape)) {
      return SizedBox.fromSize(
        size: size,
        child: secondary.isEmpty ? stage : _overlayFilmstrip(stage),
      );
    }
    return Flex(
      direction: _landscape ? Axis.horizontal : Axis.vertical,
      spacing: voiceFocusFilmstripGap,
      children: <Widget>[
        Expanded(child: stage),
        if (secondary.isNotEmpty)
          Padding(
            padding: _landscape
                ? EdgeInsetsDirectional.only(end: _inset)
                : EdgeInsets.only(bottom: _inset),
            child: _buildFilmstrip(),
          ),
      ],
    );
  }

  Widget _buildStage() {
    final bool hasSecondary = secondary.isNotEmpty;
    final double sidePadding = embedded || (main.isScreenShare && !_landscape)
        ? 0
        : voiceGridEdgePaddingPx;
    final double verticalPadding = embedded ? 0 : voiceGridEdgePaddingPx;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        sidePadding,
        verticalPadding,
        _landscape && hasSecondary ? 0 : sidePadding,
        !_landscape && hasSecondary ? 0 : verticalPadding,
      ),
      child: Center(
        child: AspectRatio(
          aspectRatio: voiceGridTileAspectRatio,
          child: RepaintBoundary(
            child: cardBuilder(
              main,
              VoiceGridCardSlot(
                isFocusMain: true,
                edgeToEdge: sidePadding == 0,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _overlayFilmstrip(Widget stage) {
    return Stack(
      children: <Widget>[
        Positioned.fill(child: stage),
        if (_landscape)
          PositionedDirectional(
            top: 0,
            bottom: 0,
            end: _inset,
            child: _buildFilmstrip(),
          )
        else
          Positioned(
            left: 0,
            right: 0,
            bottom: _inset,
            child: _buildFilmstrip(),
          ),
      ],
    );
  }

  Widget _buildFilmstrip() {
    return VoiceTouchFilmstrip(
      axis: _landscape ? Axis.vertical : Axis.horizontal,
      crossAxisExtent: voiceFocusFilmstripCrossAxis(
        compact: compact,
        landscape: _landscape,
      ),
      edgePadding: _inset,
      gridColumns:
          !embedded &&
              !_landscape &&
              voiceFocusShouldUseMiniGrid(
                compact: compact,
                containerWidth: size.width,
                secondaryCount: secondary.length,
              )
          ? voiceFocusMiniGridColumnCount(size.width)
          : null,
      tiles: secondary,
      cardBuilder: cardBuilder,
    );
  }
}
