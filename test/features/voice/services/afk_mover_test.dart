import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/idle/away_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/afk_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/afk_mover.dart';
import 'package:fluxer_dart/gateway.dart';

class _Away extends DesktopAway {
  Duration idle = Duration.zero;
  bool readable = true;

  @override
  bool build() => false;

  @override
  bool get knowsSystemIdle => readable;

  @override
  Duration get inactiveFor => idle;

  @override
  Future<void> check() async {}
}

class _Channels extends AfkChannels {
  @override
  Map<String, AfkChannel> build(String accountId) => const <String, AfkChannel>{
    'g': (channelId: 'afk', timeout: Duration(minutes: 1)),
  };
}

class _Session extends VoiceSession {
  _Session(this.initial);

  final VoiceSessionState initial;
  final List<String> joined = <String>[];

  @override
  VoiceSessionState build() => initial;

  @override
  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    joined.add('$guildId/$channelId');
    return true;
  }
}

VoiceSessionState _call({String guildId = 'g', String channelId = 'c'}) =>
    VoiceSessionState(
      isConnected: true,
      guildId: guildId,
      channelId: channelId,
      activeConnectionId: 'mine',
    );

void main() {
  late _Away away;
  late _Session session;

  void run(
    void Function(FakeAsync async) body, {
    VoiceSessionState? call,
    VoiceState? self,
    bool canJoin = true,
  }) => fakeAsync((FakeAsync async) {
    away = _Away();
    session = _Session(call ?? _call());
    final ProviderContainer container = ProviderContainer(
      overrides: [
        desktopAwayProvider.overrideWith(() => away),
        voiceSessionProvider.overrideWith(() => session),
        activeSelfVoiceStateProvider.overrideWithValue(self),
        afkChannelsProvider.overrideWith2((String _) => _Channels()),
        afkJoinCheckProvider.overrideWithValue(
          ({required String? guildId, required String channelId}) => canJoin,
        ),
      ],
    );
    expect(readAccountUserId(container), isNotNull);
    container.read(afkMoverProvider);
    body(async);
    container.dispose();
  });

  setUp(() => debugSetFluxerRuntimeMobileFormFactor(value: false));
  tearDown(() => debugSetFluxerRuntimeMobileFormFactor(value: null));

  test('an idle member moves once after the timeout', () {
    run((FakeAsync async) {
      away.idle = const Duration(seconds: 50);
      async.elapse(const Duration(seconds: 10));
      expect(session.joined, isEmpty);
      away.idle = const Duration(seconds: 60);
      async.elapse(const Duration(seconds: 30));
      expect(session.joined, <String>['g/afk']);
      away.idle = Duration.zero;
      async.elapse(const Duration(seconds: 10));
      away.idle = const Duration(seconds: 60);
      async.elapse(const Duration(seconds: 10));
      expect(session.joined, hasLength(2));
    });
  });

  test('sharing or showing a camera keeps a member in the call', () {
    for (final VoiceState self in const <VoiceState>[
      VoiceState(userId: '1', selfStream: true),
      VoiceState(userId: '1', selfVideo: true),
    ]) {
      run((FakeAsync async) {
        away.idle = const Duration(hours: 1);
        async.elapse(const Duration(minutes: 1));
        expect(session.joined, isEmpty);
      }, self: self);
    }
  });

  test('nobody moves without an AFK channel or from inside it', () {
    for (final VoiceSessionState call in <VoiceSessionState>[
      _call(channelId: 'afk'),
      _call(guildId: 'other'),
      _call(guildId: ''),
    ]) {
      run((FakeAsync async) {
        away.idle = const Duration(hours: 1);
        async.elapse(const Duration(minutes: 1));
        expect(session.joined, isEmpty);
      }, call: call);
    }
  });

  test('a channel that cannot be joined is left alone', () {
    run((FakeAsync async) {
      away.idle = const Duration(hours: 1);
      async.elapse(const Duration(minutes: 1));
      expect(session.joined, isEmpty);
    }, canJoin: false);
  });

  test('nobody moves while activity in other apps is unknown', () {
    run((FakeAsync async) {
      away
        ..readable = false
        ..idle = const Duration(hours: 1);
      async.elapse(const Duration(minutes: 1));
      expect(session.joined, isEmpty);
    });
  });

  test('phones never move', () {
    debugSetFluxerRuntimeMobileFormFactor(value: true);
    run((FakeAsync async) {
      away.idle = const Duration(hours: 1);
      async.elapse(const Duration(minutes: 1));
      expect(session.joined, isEmpty);
    });
  });
}
