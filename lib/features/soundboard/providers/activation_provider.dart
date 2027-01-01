import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_dart/export.dart';

final soundboardEnabledProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    instanceRuntimeConfigProvider.select(
      (InstanceRuntimeConfig config) => config.soundboardEnabled,
    ),
  ),
);

final soundboardGuildsProvider = Provider<List<Guild>>((Ref ref) {
  if (!ref.watch(soundboardEnabledProvider)) {
    return const <Guild>[];
  }
  final Set<String> active = ref.watch(
    guildSoundsProvider.select((GuildSoundsState s) => s.activeGuildIds),
  );
  return ref
      .watch(guildListViewModelProvider)
      .guilds
      .where(
        (Guild guild) =>
            active.contains(guild.id) ||
            hasGuildFeature(guild.features, GuildFeatures.fluxerVoice),
      )
      .toList()
    ..sort(
      (Guild a, Guild b) =>
          a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
});

final userSoundboardActiveProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(soundboardEnabledProvider) &&
      (ref.watch(
            experimentsProvider.select(
              (ExperimentAssignmentsResponseAssignments? assignments) =>
                  assignments?.fluxerVoice?.soundboard ?? false,
            ),
          ) ||
          ref.watch(
            soundboardGuildsProvider.select(
              (List<Guild> guilds) => guilds.isNotEmpty,
            ),
          )),
);

final soundboardCallProvider = Provider<String?>((Ref ref) {
  final String? channelId = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          s.isConnected && s.engine != null ? s.channelId : null,
    ),
  );
  return channelId != null &&
          ref.watch(soundboardEnabledProvider) &&
          ref.watch(stageSessionChannelProvider) == null
      ? channelId
      : null;
});
