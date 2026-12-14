import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_limit.dart';

void main() {
  Channel channel(ChannelType type, {int? limit}) => Channel(
    id: 'c1',
    guildId: 'g1',
    name: 'Channel',
    type: type,
    voiceConnectionLimit: limit,
  );

  test('reads the connection limit of the channel', () {
    expect(
      resolveVoiceConnectionLimit(channel(ChannelType.guildVoice, limit: 2)),
      2,
    );
    expect(
      resolveVoiceConnectionLimit(
        channel(ChannelType.guildStageVoice, limit: 1),
      ),
      1,
    );
  });

  test('falls back to one connection in a stage and five elsewhere', () {
    expect(
      resolveVoiceConnectionLimit(channel(ChannelType.guildStageVoice)),
      1,
    );
    expect(resolveVoiceConnectionLimit(channel(ChannelType.guildVoice)), 5);
    expect(resolveVoiceConnectionLimit(null), 5);
  });
}
