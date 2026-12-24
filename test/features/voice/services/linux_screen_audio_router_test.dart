import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/services/linux_screen_audio_router.dart';

void main() {
  group('LinuxScreenAudioRouter parsing & link planning', () {
    test('excludes Fluxer Oxygen streams and plans stereo + mono links', () {
      final String dump = jsonEncode(<Map<String, Object?>>[
        <String, Object?>{
          'id': 83,
          'type': 'PipeWire:Interface:Node',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'media.class': 'Stream/Output/Audio',
              'node.name': 'WEBRTC VoiceEngine',
              'application.name': 'WEBRTC VoiceEngine',
              'application.process.binary': 'fluxer_oxygen',
              'pipewire.access.portal.app_id': 'com.fluxer.oxygen.custom',
            },
          },
        },
        <String, Object?>{
          'id': 90,
          'type': 'PipeWire:Interface:Node',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'media.class': 'Stream/Output/Audio',
              'node.name': 'Firefox',
              'application.name': 'Mozilla Firefox',
              'application.process.binary': 'firefox',
            },
          },
        },
        <String, Object?>{
          'id': 91,
          'type': 'PipeWire:Interface:Node',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'media.class': 'Stream/Output/Audio',
              'node.name': 'mono-game',
              'application.name': 'Retro Game',
              'application.process.binary': 'retro',
            },
          },
        },
        <String, Object?>{
          'id': 180,
          'type': 'PipeWire:Interface:Node',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'media.class': 'Audio/Sink',
              'node.name': 'fluxer_screen_audio_42',
            },
          },
        },
        <String, Object?>{
          'id': 1001,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 83,
              'port.direction': 'out',
              'port.name': 'output_FL',
              'audio.channel': 'FL',
            },
          },
        },
        <String, Object?>{
          'id': 1002,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 90,
              'port.direction': 'out',
              'port.name': 'output_FL',
              'audio.channel': 'FL',
            },
          },
        },
        <String, Object?>{
          'id': 1003,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 90,
              'port.direction': 'out',
              'port.name': 'output_FR',
              'audio.channel': 'FR',
            },
          },
        },
        <String, Object?>{
          'id': 1004,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 91,
              'port.direction': 'out',
              'port.name': 'output_MONO',
              'audio.channel': 'MONO',
            },
          },
        },
        <String, Object?>{
          'id': 2001,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 180,
              'port.direction': 'in',
              'port.name': 'playback_FL',
              'audio.channel': 'FL',
            },
          },
        },
        <String, Object?>{
          'id': 2002,
          'type': 'PipeWire:Interface:Port',
          'info': <String, Object?>{
            'props': <String, Object?>{
              'node.id': 180,
              'port.direction': 'in',
              'port.name': 'playback_FR',
              'audio.channel': 'FR',
            },
          },
        },
      ]);

      final PipeWireGraphSnapshot graph = parsePipeWireGraph(
        dump,
        sinkName: 'fluxer_screen_audio_42',
        flatpakId: 'com.fluxer.oxygen.custom',
        currentPid: 42,
      );

      final List<LinuxAudioPlaybackApp> apps = playbackAppsFromGraph(graph);
      expect(apps.map((LinuxAudioPlaybackApp a) => a.displayName), <String>[
        'Mozilla Firefox',
        'Retro Game',
      ]);

      // All non-Fluxer apps routed: Firefox FL/FR + Retro Game MONO -> FL & FR.
      final ({Set<(int, int)> toAdd, Set<(int, int)> toRemove}) allDiff =
          computeScreenAudioLinkDiff(graph);
      expect(allDiff.toRemove, isEmpty);
      expect(allDiff.toAdd, <(int, int)>{
        (1002, 2001),
        (1003, 2002),
        (1004, 2001),
        (1004, 2002),
      });

      // Specific app filter routes only Firefox.
      final ({Set<(int, int)> toAdd, Set<(int, int)> toRemove}) firefoxDiff =
          computeScreenAudioLinkDiff(graph, targetAppKey: 'bin:firefox');
      expect(firefoxDiff.toAdd, <(int, int)>{(1002, 2001), (1003, 2002)});

      // Muted sentinel tears down existing links and adds none.
      final PipeWireGraphSnapshot linkedGraph = PipeWireGraphSnapshot(
        playbackNodes: graph.playbackNodes,
        sinkInputPorts: graph.sinkInputPorts,
        existingLinks: const <(int, int)>{(1002, 2001), (1003, 2002)},
      );
      final ({Set<(int, int)> toAdd, Set<(int, int)> toRemove}) mutedDiff =
          computeScreenAudioLinkDiff(
            linkedGraph,
            targetAppKey: kLinuxScreenAudioMutedKey,
          );
      expect(mutedDiff.toAdd, isEmpty);
      expect(mutedDiff.toRemove, <(int, int)>{(1002, 2001), (1003, 2002)});
    });

    test('matches flutter_webrtc loopback source-output IDs only for this app', () {
      const String pactl = '''
Source Output #41
\tDriver: PipeWire
\tProperties:
\t\tmedia.name = "recStream"
\t\tapplication.name = "WEBRTC VoiceEngine"
\t\tapplication.process.binary = "fluxer_oxygen"
\t\tpipewire.access.portal.app_id = "com.fluxer.oxygen.custom"

Source Output #52
\tDriver: PipeWire
\tProperties:
\t\tmedia.name = "System audio loopback"
\t\tapplication.name = "flutter_webrtc"
\t\tapplication.process.binary = "fluxer_oxygen"
\t\tpipewire.access.portal.app_id = "com.fluxer.oxygen.custom"

Source Output #53
\tDriver: PipeWire
\tProperties:
\t\tmedia.name = "System audio loopback"
\t\tapplication.name = "flutter_webrtc"
\t\tapplication.process.binary = "fluxer_oxygen"
\t\tpipewire.access.portal.app_id = "com.fluxer.oxygen.canary"
''';

      expect(
        findLoopbackSourceOutputIds(
          pactl,
          flatpakId: 'com.fluxer.oxygen.custom',
        ),
        <int>[52],
      );
    });
  });
}
