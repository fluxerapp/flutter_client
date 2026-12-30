import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/guild_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'afk_channels_provider.g.dart';

typedef AfkChannel = ({String channelId, Duration timeout});

@Riverpod(keepAlive: true)
class AfkChannels extends _$AfkChannels {
  @override
  Map<String, AfkChannel> build(String accountId) =>
      const <String, AfkChannel>{};

  void replaceAll(Iterable<GuildCreateData> guilds) {
    state = <String, AfkChannel>{
      for (final GuildCreateData guild in guilds)
        if (!guild.unavailable) guild.guild.id: ?_channelOf(guild.guild),
    };
  }

  void update(GuildResponse guild) {
    final AfkChannel? channel = _channelOf(guild);
    if (channel == state[guild.id]) {
      return;
    }
    final Map<String, AfkChannel> next = <String, AfkChannel>{...state}
      ..remove(guild.id);
    if (channel != null) {
      next[guild.id] = channel;
    }
    state = next;
  }

  void remove(String guildId) {
    if (state.containsKey(guildId)) {
      state = <String, AfkChannel>{...state}..remove(guildId);
    }
  }

  AfkChannel? _channelOf(GuildResponse guild) {
    final String? channelId = guild.afkChannelId;
    return channelId == null || channelId.isEmpty || guild.afkTimeout <= 0
        ? null
        : (channelId: channelId, timeout: Duration(seconds: guild.afkTimeout));
  }
}
