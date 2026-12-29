import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/shared_sounds_provider.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'join_sound_options_provider.g.dart';

enum JoinSoundSource { standard, guild, earlier }

@immutable
class JoinSoundOption {
  const JoinSoundOption({
    required this.sound,
    required this.source,
    this.guildName,
  });

  final SoundboardSound sound;
  final JoinSoundSource source;
  final String? guildName;

  JoinSound get joinSound => JoinSound(
    soundId: sound.id,
    guildId: sound.guildId ?? kDefaultSoundsGuildId,
  );

  bool matches(JoinSound? other) =>
      other != null &&
      other.soundId == sound.id &&
      other.guildId == joinSound.guildId;
}

@riverpod
List<String> joinSoundGuildIds(Ref ref, String? guildId) => visibleSoundGuilds(
  channelGuildId: guildId,
  memberGuildIds: <String>[
    for (final Guild guild in ref.watch(soundboardGuildsProvider)) guild.id,
  ],
  hasGlobalExpressions: ref.watch(
    instanceFeatureEnabledProvider(LimitKeys.featureGlobalExpressions),
  ),
);

@riverpod
List<JoinSoundOption> joinSoundOptions(Ref ref, String? guildId) {
  final GuildSoundsState sounds = ref.watch(guildSoundsProvider);
  final Map<String, String> guildNames = <String, String>{
    for (final Guild guild in ref.watch(soundboardGuildsProvider))
      guild.id: guild.name,
  };
  return <JoinSoundOption>[
    for (final SoundboardSound sound
        in ref.watch(defaultSoundsProvider).value ?? const <SoundboardSound>[])
      JoinSoundOption(sound: sound, source: JoinSoundSource.standard),
    for (final String id in ref.watch(joinSoundGuildIdsProvider(guildId)))
      for (final SoundboardSound sound in sounds.of(id))
        if (sound.available)
          JoinSoundOption(
            sound: sound,
            source: JoinSoundSource.guild,
            guildName: guildNames[id],
          ),
    for (final SoundboardSound sound
        in ref.watch(legacySoundsProvider).value ?? const <SoundboardSound>[])
      JoinSoundOption(sound: sound, source: JoinSoundSource.earlier),
  ];
}
