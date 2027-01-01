import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

void handleSoundboardEvent(ProviderContainer container, GatewayEvent event) {
  late final GuildSounds sounds = container.read(guildSoundsProvider.notifier);
  switch (event) {
    case final ReadyEvent event:
      sounds.handleReady(event.guilds);
      container
          .read(joinSoundsProvider.notifier)
          .handleReady(
            event.userGuildSettings ?? const <UserGuildSettingsResponse>[],
          );
    case GuildCreateEvent(:final GuildCreateData guild) ||
        GuildSyncEvent(:final GuildCreateData guild):
      sounds.handleGuildCreate(guild);
    case final GuildUpdateEvent event:
      sounds.handleGuildUpdate(event.guild);
    case final GuildDeleteEvent event:
      sounds.removeGuild(event.guildId);
    case final GuildSoundboardSoundUpsertEvent event:
      sounds.upsert(
        event.guildId,
        event.sounds,
        enablesSoundboard: event.enablesSoundboard,
      );
    case final GuildSoundboardSoundDeleteEvent event:
      sounds.delete(event.guildId, event.soundId);
    case final SoundboardSoundsEvent event:
      sounds.replace(event.guildId, event.sounds);
    case final UserGuildSettingsUpdateEvent event:
      container
          .read(joinSoundsProvider.notifier)
          .handleUpdate(event.guildId, event.data);
    case final VoiceChannelEffectSendEvent event:
      unawaited(container.read(soundboardPlaybackProvider).handleEffect(event));
    default:
      break;
  }
}
