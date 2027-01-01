import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/stream_viewers.dart';
import 'package:fluxer_dart/gateway.dart';

VoiceState _voice(
  String connection, {
  String? user,
  String? guildId = 'g',
  bool streams = false,
  List<String> watches = const <String>[],
}) => VoiceState(
  userId: user ?? 'user-$connection',
  guildId: guildId,
  channelId: 'c',
  connectionId: connection,
  selfStream: streams,
  viewerStreamKeys: watches,
);

const String _byConnection = 'g:c:sharer';
const String _byOwner = 'guild:g:c:user-sharer';

void main() {
  final VoiceState stream = _voice('sharer', streams: true);

  test('both kinds of stream keys name the same stream', () {
    expect(watchesStream(_voice('a', watches: [_byConnection]), stream), true);
    expect(watchesStream(_voice('a', watches: [_byOwner]), stream), true);
    expect(watchesStream(_voice('a', watches: ['g:c:other']), stream), false);
    expect(watchesStream(_voice('a'), stream), false);
    final VoiceState call = _voice('sharer', guildId: null, streams: true);
    for (final String key in <String>['dm:c:sharer', 'call:c:user-sharer']) {
      expect(
        watchesStream(_voice('a', guildId: null, watches: [key]), call),
        true,
      );
    }
  });

  test('neither the streamer nor this device counts as a viewer', () {
    bool counts(VoiceState viewer) =>
        isViewerOf(viewer, stream, localConnectionId: 'mine');
    expect(counts(_voice('a', watches: [_byOwner])), true);
    expect(counts(_voice('mine', watches: [_byOwner])), false);
    expect(
      counts(_voice('phone', user: 'user-sharer', watches: [_byOwner])),
      false,
    );
  });

  group('viewer sounds', () {
    FluxerSfxClip? sound(List<VoiceState> previous, List<VoiceState> next) =>
        viewerSound(
          previous: previous,
          next: next,
          localConnectionId: 'mine',
          localUserId: 'user-mine',
        );
    final VoiceState mine = _voice('mine', streams: true);
    const String myStream = 'g:c:mine';

    test('play for the own stream', () {
      final VoiceState idle = _voice('a');
      final VoiceState watching = _voice('a', watches: [myStream]);
      expect(sound([mine, idle], [mine, watching]), FluxerSfxClip.viewerJoin);
      expect(sound([mine, watching], [mine, idle]), FluxerSfxClip.viewerLeave);
      expect(sound([mine, watching], [mine, watching]), null);
    });

    test('play for a stream watched here, not for others', () {
      final VoiceState watcher = _voice('mine', watches: [_byOwner]);
      final VoiceState bystander = _voice('mine');
      final List<VoiceState> before = <VoiceState>[stream, _voice('a')];
      final List<VoiceState> after = <VoiceState>[
        stream,
        _voice('a', watches: [_byOwner]),
      ];
      expect(
        sound([watcher, ...before], [watcher, ...after]),
        FluxerSfxClip.viewerJoin,
      );
      expect(sound([bystander, ...before], [bystander, ...after]), null);
    });

    test('stay silent when the stream itself ends', () {
      expect(
        sound(
          [
            mine,
            _voice('a', watches: [myStream]),
          ],
          [_voice('mine'), _voice('a')],
        ),
        null,
      );
    });
  });
}
