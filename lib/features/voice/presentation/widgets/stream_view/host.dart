import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/ended_stream.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_keys.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/ended_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/view.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/providers/watched_stream_tile_id_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/mode.dart';
import 'package:fluxer_app/material_ui.dart';

typedef VoiceStreamGridBuilder =
    Widget Function({
      required VoiceGridCardBuilder cardBuilder,
      required VoiceGridTileKeys tileKeys,
      required bool streamShown,
    });

class VoiceStreamHost extends ConsumerStatefulWidget {
  const VoiceStreamHost({
    required this.size,
    required this.tiles,
    required this.call,
    required this.cardBuilder,
    required this.gridBuilder,
    super.key,
  });

  final Size size;
  final List<VoiceGridTile> tiles;
  final VoiceGridCallData call;
  final VoiceGridCardBuilder cardBuilder;
  final VoiceStreamGridBuilder gridBuilder;

  @override
  ConsumerState<VoiceStreamHost> createState() => _VoiceStreamHostState();
}

class _VoiceStreamHostState extends ConsumerState<VoiceStreamHost> {
  final VoiceGridTileKeys _tileKeys = VoiceGridTileKeys();
  final VoiceGridTileKeys _mediaKeys = VoiceGridTileKeys();
  late final StreamView _streamView;
  VoiceGridTile? _stream;
  Rect? _entryRect;
  bool _closing = false;
  ValueNotifier<bool> _settled = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _streamView = ref.read(streamViewProvider.notifier)..attachScreen();
  }

  @override
  void didUpdateWidget(VoiceStreamHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tiles != widget.tiles) {
      _mediaKeys.retain(<String>{
        for (final VoiceGridTile tile in widget.tiles) tile.tileId,
        ?_stream?.tileId,
      });
      _dropMissingFullscreenTile();
    }
  }

  void _dropMissingFullscreenTile() {
    final VoiceScreenShareFullscreen fullscreen = ref.read(
      voiceScreenShareFullscreenProvider.notifier,
    );
    final String? expanded = ref
        .read(voiceScreenShareFullscreenProvider)
        .expandedTileId;
    if (expanded != null && widget.tiles.byId(expanded) == null) {
      unawaited(Future<void>.microtask(fullscreen.reset));
    }
  }

  @override
  void dispose() {
    _settled.dispose();
    unawaited(Future<void>.microtask(_streamView.detachScreen));
    super.dispose();
  }

  Rect? _tileRect(String tileId) {
    final RenderObject? tile = _tileKeys.renderObjectOf(tileId);
    final RenderObject? host = context.findRenderObject();
    if (tile is! RenderBox ||
        host is! RenderBox ||
        !tile.hasSize ||
        !tile.attached) {
      return null;
    }
    return tile.localToGlobal(Offset.zero, ancestor: host) & tile.size;
  }

  void _syncStream(VoiceGridTile? watched) {
    if (watched == null) {
      _closing = _stream != null;
      return;
    }
    if (_stream == null) {
      _entryRect = _tileRect(watched.tileId);
      _settled.dispose();
      _settled = ValueNotifier<bool>(_entryRect == null);
    }
    _closing = false;
    _stream = watched;
  }

  void _onClosed() {
    setState(() {
      _stream = null;
      _entryRect = null;
      _closing = false;
    });
  }

  Widget _gridCard(VoiceGridTile tile, VoiceGridCardSlot slot) =>
      widget.cardBuilder(
        tile,
        tile.isScreenShare
            ? slot.withMedia(
                key: _mediaKeys.of(tile.tileId),
                isElsewhere: _stream?.tileId == tile.tileId,
              )
            : slot,
      );

  @override
  Widget build(BuildContext context) {
    final StreamViewMode mode = watchStreamViewMode(context, ref);
    final EndedStream? ended = ref.watch(
      streamViewProvider.select((StreamViewState s) => s.ended),
    );
    final VoiceGridTile? watched = mode == StreamViewMode.call || ended != null
        ? null
        : widget.tiles.byId(ref.watch(watchedStreamTileIdProvider));
    _syncStream(watched);
    final VoiceGridTile? stream = _stream;
    return SizedBox.fromSize(
      size: widget.size,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ValueListenableBuilder<bool>(
            valueListenable: _settled,
            builder: (BuildContext _, bool settled, Widget? grid) =>
                stream == null || _closing || !settled
                ? grid!
                : const SizedBox.shrink(),
            child: widget.gridBuilder(
              cardBuilder: _gridCard,
              tileKeys: _tileKeys,
              streamShown: watched != null || ended != null,
            ),
          ),
          if (stream != null)
            VoiceStreamView(
              key: const ValueKey<String>('stream-view'),
              size: widget.size,
              mode: watched == null ? StreamViewMode.beside : mode,
              tile: stream,
              participants: <VoiceGridTile>[
                for (final VoiceGridTile tile in widget.tiles)
                  if (!tile.isScreenShare) tile,
              ],
              call: widget.call,
              cardBuilder: widget.cardBuilder,
              mediaKey: _mediaKeys.of(stream.tileId),
              entryRect: _entryRect,
              exitRect: () => _tileRect(stream.tileId),
              closing: _closing,
              onSettled: () => _settled.value = true,
              onClosed: _onClosed,
            ),
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: context.motion.panel,
              child: ended == null
                  ? const SizedBox.shrink()
                  : BlockSemantics(
                      key: ValueKey<String>(ended.tileId),
                      child: VoiceStreamEndedPanel(
                        ended: ended,
                        guildId: widget.call.guildId,
                        onWatch: ref
                            .read(voiceScreenShareWatchTileProvider.notifier)
                            .setActiveTileId,
                        onReturn: _streamView.close,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
