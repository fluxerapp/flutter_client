import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/guilds/providers/guild_voice_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_guild_line.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart' as wire;
import 'package:riverpod/src/framework.dart' show Override;

const Channel _kStage = Channel(
  id: 'stage',
  guildId: 'g1',
  name: 'town-hall',
  type: ChannelType.guildStageVoice,
);

const StageSpeaker _kSpeaker = StageSpeaker(
  userId: 'speaker',
  displayName: 'Ann',
  identity: 'conn-speaker',
  voiceState: VoiceState(userId: 'speaker', channelId: 'stage'),
);

void main() {
  Future<ProviderContainer> setUpContainer({
    required bool live,
    String topic = '  ',
  }) async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        stageLiveInstancesProvider('g1').overrideWithValue(<StageInstance>[
          if (live)
            StageInstance(
              id: 'i1',
              guildId: 'g1',
              channelId: 'stage',
              topic: topic,
            ),
        ]),
        channelByIdProvider(
          'stage',
        ).overrideWith((Ref ref) => Stream<Channel?>.value(_kStage)),
        stageSpeakersProvider(
          'g1',
          'stage',
        ).overrideWithValue(const <StageSpeaker>[_kSpeaker]),
        stageListenerCountProvider('stage').overrideWithValue(7),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(stageChannelIndexProvider(readAccountUserId(container)))
        .replaceGuild('g1', <ChannelResponse>[
          ChannelResponse.fromJson(<String, Object?>{
            'id': 'stage',
            'guild_id': 'g1',
            'name': 'town-hall',
            'type': wire.ChannelType.guildStageVoice.json,
          }),
        ]);
    container
      ..listen(guildStageLinesProvider('g1'), (_, _) {})
      ..listen(channelByIdProvider('stage'), (_, _) {});
    await container.read(channelByIdProvider('stage').future);
    return container;
  }

  void join(
    ProviderContainer container,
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

  test('a stage that is not live does not badge the guild', () async {
    final ProviderContainer container = await setUpContainer(live: false);
    join(container, 'speaker', 'stage', video: true);
    expect(
      container.read(guildVoiceActivityProvider('g1')),
      VoiceActivityType.none,
    );
    join(container, 'caller', 'lobby', video: true);
    expect(
      container.read(guildVoiceActivityProvider('g1')),
      VoiceActivityType.video,
    );
  });

  test('a visible live stage outranks every other activity', () async {
    final ProviderContainer container = await setUpContainer(live: true);
    join(container, 'caller', 'lobby', video: true);
    expect(
      container.read(guildVoiceActivityProvider('g1')),
      VoiceActivityType.stage,
    );
  });

  test('stage lines fall back to the channel name', () async {
    final ProviderContainer container = await setUpContainer(live: true);
    final List<StageGuildLine> lines = container.read(
      guildStageLinesProvider('g1'),
    );
    expect(lines, hasLength(1));
    expect(lines.single.title, 'town-hall');
    expect(lines.single.speakers.single.displayName, 'Ann');
    expect(lines.single.listenerCount, 7);
  });
}
