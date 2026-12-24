import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_peer.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_dart/gateway.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const String channelId = 'c1';
  const String self = 'conn-self';

  VoiceState voice(String connectionId, {bool p2p = true, String? channel}) {
    return VoiceState(
      userId: 'u-$connectionId',
      channelId: channel ?? channelId,
      connectionId: connectionId,
      p2p: p2p,
    );
  }

  group('voiceMeshRosterTargets', () {
    test('returns null when our own state is missing', () {
      expect(
        voiceMeshRosterTargets(
          states: <VoiceState>[voice('conn-a')],
          channelId: channelId,
          connectionId: self,
        ),
        isNull,
      );
    });

    test('returns null for an empty map after a gateway READY clear', () {
      expect(
        voiceMeshRosterTargets(
          states: const <VoiceState>[],
          channelId: channelId,
          connectionId: self,
        ),
        isNull,
      );
    });

    test('returns no peers once our own state leaves P2P', () {
      expect(
        voiceMeshRosterTargets(
          states: <VoiceState>[voice(self, p2p: false), voice('conn-a')],
          channelId: channelId,
          connectionId: self,
        ),
        isEmpty,
      );
    });

    test('returns P2P peers in the same channel only', () {
      final Map<String, VoiceState>? targets = voiceMeshRosterTargets(
        states: <VoiceState>[
          voice(self),
          voice('conn-a'),
          voice('conn-b', p2p: false),
          voice('conn-c', channel: 'other'),
        ],
        channelId: channelId,
        connectionId: self,
      );
      expect(targets?.keys, <String>['conn-a']);
    });
  });

  group('syncRoster', () {
    late VoiceMeshTransport mesh;

    setUp(() {
      mesh = VoiceMeshTransport(
        connectionId: self,
        userId: 'u-self',
        guildId: null,
        channelId: channelId,
        iceServers: const <VoiceIceServer>[],
        sendSignal:
            ({
              required String? guildId,
              required String channelId,
              required String to,
              required Map<String, Object?> data,
            }) => true,
        onRemoteAudioTrack: (_) {},
      );
    });

    tearDown(() => mesh.close());

    test('keeps peers while the call converts to a standard call', () {
      expect(mesh.syncRoster(<VoiceState>[voice(self), voice('conn-a')]), (
        added: 1,
        removed: 0,
      ));
      final VoiceMeshPeer peer = mesh.peers.single;
      expect(
        mesh.syncRoster(<VoiceState>[voice(self), voice('conn-a', p2p: false)]),
        (added: 0, removed: 0),
      );
      expect(
        mesh.syncRoster(<VoiceState>[
          voice(self, p2p: false),
          voice('conn-a', p2p: false),
          voice('conn-b'),
        ]),
        (added: 0, removed: 0),
      );
      expect(mesh.peers.single, same(peer));
      expect(mesh.participantCount, 2);
    });

    test('drops a peer that leaves the channel', () {
      mesh.syncRoster(<VoiceState>[voice(self), voice('conn-a')]);
      expect(
        mesh.syncRoster(<VoiceState>[
          voice(self),
          voice('conn-a', channel: 'other'),
        ]),
        (added: 0, removed: 1),
      );
      expect(mesh.peers, isEmpty);
    });
  });

  group('voiceMeshPeerRetryDelay', () {
    test('backs off and caps at the last delay', () {
      expect(voiceMeshPeerRetryDelay(0), kVoiceMeshPeerRetryDelays.first);
      expect(voiceMeshPeerRetryDelay(1), kVoiceMeshPeerRetryDelays[1]);
      expect(voiceMeshPeerRetryDelay(99), kVoiceMeshPeerRetryDelays.last);
      expect(voiceMeshPeerRetryDelay(-1), kVoiceMeshPeerRetryDelays.first);
    });
  });
}
