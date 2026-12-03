import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';

void main() {
  ChannelResponse channel(String id, ChannelType type) =>
      ChannelResponse.fromJson(<String, Object?>{
        'id': id,
        'guild_id': 'g1',
        'name': id,
        'type': type.json,
      });

  VoiceState state(String userId, {required bool suppress}) => VoiceState(
    userId: userId,
    channelId: 'stage',
    guildId: 'g1',
    connectionId: '$userId-conn',
    suppress: suppress,
  );

  StageChannelIndex indexed() =>
      StageChannelIndex()..replaceGuild('g1', <ChannelResponse>[
        channel('stage', ChannelType.guildStageVoice),
        channel('voice', ChannelType.guildVoice),
      ]);

  test('drops audience voice states in stage channels except self', () {
    final StageChannelIndex index = indexed();
    expect(index.isStage('stage'), isTrue);
    expect(index.isStage('voice'), isFalse);
    expect(index.storedVoiceState(state('a', suppress: true), 'me'), isNull);
    expect(
      index.storedVoiceState(state('me', suppress: true), 'me'),
      isNotNull,
    );
    expect(
      index.storedVoiceState(state('b', suppress: false), 'me'),
      isNotNull,
    );
  });

  test('keeps suppressed voice states in regular voice channels', () {
    final StageChannelIndex index = indexed();
    const VoiceState voice = VoiceState(
      userId: 'a',
      channelId: 'voice',
      guildId: 'g1',
      suppress: true,
    );
    expect(index.storedVoiceState(voice, 'me'), same(voice));
  });

  test('forgets channels when they change type or their guild leaves', () {
    final StageChannelIndex index = indexed()
      ..upsertChannel(channel('stage', ChannelType.guildVoice));
    expect(index.isStage('stage'), isFalse);
    index
      ..upsertChannel(channel('stage', ChannelType.guildStageVoice))
      ..dropGuild('g1');
    expect(index.isStage('stage'), isFalse);
  });
}
