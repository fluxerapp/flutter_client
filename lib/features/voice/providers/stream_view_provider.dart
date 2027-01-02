import 'package:fluxer_app/features/voice/domain/ended_stream.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stream_view_provider.g.dart';

@Riverpod(keepAlive: true)
class StreamView extends _$StreamView {
  int _screens = 0;

  @override
  StreamViewState build() {
    ref.listen<Set<String>>(voiceScreenShareWatchTileProvider, _onWatched);
    return StreamViewState(
      isOpen: ref.read(voiceScreenShareWatchTileProvider).isNotEmpty,
    );
  }

  void _onWatched(Set<String>? previous, Set<String> next) {
    final Set<String> before = previous ?? const <String>{};
    if (next.any((String tileId) => !before.contains(tileId))) {
      state = state.copyWith(isOpen: true, clearEnded: true);
      return;
    }
    if (next.isEmpty && state.ended == null) {
      state = const StreamViewState();
    }
  }

  void open() {
    if (!state.isOpen) {
      state = state.copyWith(isOpen: true);
    }
  }

  void close() => state = const StreamViewState();

  void togglePanel(StreamViewPanel panel) {
    state = state.copyWith(
      panel: state.panel == panel ? StreamViewPanel.none : panel,
    );
  }

  void toggleCallBar() =>
      state = state.copyWith(callBarOpen: !state.callBarOpen);

  void hideCallBar() {
    if (state.callBarOpen) {
      state = state.copyWith(callBarOpen: false);
    }
  }

  void hideParticipants() {
    if (state.panel == StreamViewPanel.participants) {
      state = state.copyWith(panel: StreamViewPanel.none);
    }
  }

  void attachScreen() => _screens++;

  void detachScreen() {
    _screens--;
    if (ref.mounted && _screens == 0 && state.ended != null) {
      close();
    }
  }

  void streamEnded(EndedStream ended) {
    if (state.isOpen && _screens > 0) {
      state = StreamViewState(isOpen: true, ended: ended);
    }
  }
}
