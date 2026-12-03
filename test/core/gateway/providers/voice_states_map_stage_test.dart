import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_dart/gateway.dart';

VoiceState _stageVoiceState({
  required bool suppress,
  required int version,
  String? requestedAt,
}) => VoiceState.fromJson(<String, dynamic>{
  'guild_id': 'g1',
  'channel_id': 'stage-1',
  'user_id': 'u1',
  'connection_id': 'conn-1',
  'session_id': 'session-u1',
  'mute': false,
  'deaf': false,
  'self_mute': true,
  'self_deaf': false,
  'self_video': false,
  'self_stream': false,
  'is_mobile': false,
  'suppress': suppress,
  'request_to_speak_timestamp': requestedAt,
  'version': version,
});

void main() {
  test(
    'a promoted speaker state replaces the listener despite a reset version',
    () {
      final ProviderContainer container = ProviderContainer();
      addTearDown(container.dispose);
      container.read(
          voiceStatesMapProvider(readAccountUserId(container)).notifier,
        )
        ..update(_stageVoiceState(suppress: true, version: 4))
        ..update(
          _stageVoiceState(
            suppress: false,
            version: 5,
            requestedAt: '2026-12-03T10:00:00.000Z',
          ),
        )
        ..update(_stageVoiceState(suppress: false, version: 0));
      final VoiceState live = container.read(
        voiceStatesMapProvider(readAccountUserId(container)),
      )['conn-1']!;
      expect(live.requestToSpeakTimestamp, isNull);
      expect(live.version, 0);
    },
  );

  test('an older state with the same role is still ignored', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(
        voiceStatesMapProvider(readAccountUserId(container)).notifier,
      )
      ..update(_stageVoiceState(suppress: true, version: 4))
      ..update(_stageVoiceState(suppress: true, version: 2));
    expect(
      container
          .read(voiceStatesMapProvider(readAccountUserId(container)))['conn-1']!
          .version,
      4,
    );
  });

  test('a stage sync never overwrites the current user', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(
        voiceStatesMapProvider(readAccountUserId(container)).notifier,
      )
      ..update(_stageVoiceState(suppress: false, version: 0))
      ..syncStageChannel(
        guildId: 'g1',
        channelId: 'stage-1',
        states: <VoiceState>[_stageVoiceState(suppress: true, version: 5)],
        currentUserId: 'u1',
      );
    final VoiceState live = container.read(
      voiceStatesMapProvider(readAccountUserId(container)),
    )['conn-1']!;
    expect(live.suppress, isFalse);
    expect(live.version, 0);
  });
}
