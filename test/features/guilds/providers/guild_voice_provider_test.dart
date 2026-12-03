import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/features/guilds/providers/guild_voice_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(stageChannelIndexProvider(readAccountUserId(container)))
        .replaceGuild('g1', <ChannelResponse>[
          ChannelResponse.fromJson(<String, Object?>{
            'id': 'stage',
            'guild_id': 'g1',
            'name': 'stage',
            'type': ChannelType.guildStageVoice.json,
          }),
        ]);
  });

  void join(
    String userId,
    String channelId, {
    bool video = false,
    bool stream = false,
  }) {
    container
        .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
        .update(
          VoiceState(
            userId: userId,
            guildId: 'g1',
            channelId: channelId,
            connectionId: 'conn-$userId',
            selfVideo: video,
            selfStream: stream,
          ),
        );
  }

  VoiceActivityType activity() =>
      container.read(guildVoiceActivityProvider('g1'));

  test('a camera on stage still shows the stage badge', () {
    join('speaker', 'stage', video: true, stream: true);
    expect(activity(), VoiceActivityType.stage);
  });

  test('a stage outranks every other activity', () {
    join('caller', 'lobby', video: true);
    expect(activity(), VoiceActivityType.video);
    join('speaker', 'stage');
    expect(activity(), VoiceActivityType.stage);
  });
}
