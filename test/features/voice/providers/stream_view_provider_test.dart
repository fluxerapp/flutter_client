import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/providers/watched_stream_tile_id_provider.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/mode.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
    addTearDown(container.dispose);
    container
      ..listen(streamViewProvider, (_, _) {})
      ..listen(voiceScreenShareFullscreenProvider, (_, _) {});
  });

  StreamViewState view() => container.read(streamViewProvider);
  StreamView notifier() => container.read(streamViewProvider.notifier);
  VoiceScreenShareWatchTile watched() =>
      container.read(voiceScreenShareWatchTileProvider.notifier);

  test('opens when a stream starts and closes when you stop it', () {
    expect(view().isOpen, isFalse);
    watched().watch('a|screen');
    expect(view().isOpen, isTrue);
    expect(container.read(watchedStreamTileIdProvider), 'a|screen');
    watched().unwatch('a|screen');
    expect(view().isOpen, isFalse);
    expect(view().ended, isNull);
  });

  test('closing keeps watching, and switching opens it again', () {
    watched().watch('a|screen');
    notifier().close();
    expect(view().isOpen, isFalse);
    expect(container.read(watchedStreamTileIdProvider), 'a|screen');
    watched().watch('b|screen');
    expect(view().isOpen, isTrue);
  });

  test('a stream the streamer ends stays on screen as ended', () {
    notifier().attachScreen();
    watched().watch('a|screen');
    notifier().streamEnded((tileId: 'a|screen', userId: 'mira'));
    watched().retainTileIds(const <String>{});
    expect(view().isOpen, isTrue);
    expect(view().ended, (tileId: 'a|screen', userId: 'mira'));
    watched().watch('b|screen');
    expect(view().ended, isNull);
  });

  test('leaving the call screen forgets an ended stream', () {
    notifier().attachScreen();
    watched().watch('a|screen');
    notifier().streamEnded((tileId: 'a|screen', userId: 'mira'));
    watched().retainTileIds(const <String>{});
    notifier().detachScreen();
    expect(view().isOpen, isFalse);
    expect(view().ended, isNull);
  });

  test('a stream that ends away from the call screen closes quietly', () {
    watched().watch('a|screen');
    notifier().streamEnded((tileId: 'a|screen', userId: 'mira'));
    watched().retainTileIds(const <String>{});
    expect(view().isOpen, isFalse);
  });

  test('a stream that ends behind the call grid closes quietly', () {
    notifier().attachScreen();
    watched().watch('a|screen');
    notifier()
      ..close()
      ..streamEnded((tileId: 'a|screen', userId: 'mira'));
    watched().retainTileIds(const <String>{});
    expect(view().isOpen, isFalse);
    expect(view().ended, isNull);
  });

  test('only one panel is open at a time', () {
    notifier().togglePanel(StreamViewPanel.chat);
    expect(view().panel, StreamViewPanel.chat);
    notifier().togglePanel(StreamViewPanel.participants);
    expect(view().panel, StreamViewPanel.participants);
    notifier().togglePanel(StreamViewPanel.participants);
    expect(view().panel, StreamViewPanel.none);
  });

  test('full screen follows the stream you switch to', () {
    watched().watch('a|screen');
    container
        .read(voiceScreenShareFullscreenProvider.notifier)
        .expandTile('a|screen');
    watched().setActiveTileId('b|screen');
    expect(
      container.read(voiceScreenShareFullscreenProvider).expandedTileId,
      'b|screen',
    );
    watched().unwatch('b|screen');
    expect(
      container.read(voiceScreenShareFullscreenProvider).userExpanded,
      isFalse,
    );
  });

  test('the size comes from watching, open and full screen', () {
    StreamViewMode mode({
      bool watching = true,
      bool open = true,
      bool full = false,
    }) => resolveStreamViewMode(
      isWatching: watching,
      isOpen: open,
      isFullscreen: full,
    );
    expect(mode(watching: false, full: true), StreamViewMode.call);
    expect(mode(open: false), StreamViewMode.call);
    expect(mode(), StreamViewMode.beside);
    expect(mode(full: true), StreamViewMode.full);
  });
}
