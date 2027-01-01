import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

const Duration _kRequestRetryInterval = Duration(seconds: 10);

@immutable
class GuildSoundsState {
  const GuildSoundsState({
    this.activeGuildIds = const <String>{},
    this.sounds = const <String, List<SoundboardSound>>{},
  });

  final Set<String> activeGuildIds;
  final Map<String, List<SoundboardSound>> sounds;

  List<SoundboardSound> of(String guildId) =>
      sounds[guildId] ?? const <SoundboardSound>[];
}

final guildSoundsProvider = NotifierProvider<GuildSounds, GuildSoundsState>(
  GuildSounds.new,
);

class GuildSounds extends Notifier<GuildSoundsState> {
  final Map<String, DateTime> _requestedAt = <String, DateTime>{};

  @override
  GuildSoundsState build() {
    ref.watch(currentUserIdProvider);
    _requestedAt.clear();
    return const GuildSoundsState();
  }

  void handleReady(Iterable<GuildCreateData> guilds) {
    final Iterable<GuildCreateData> active = guilds.where(
      (GuildCreateData guild) =>
          !guild.unavailable && (guild.soundboard ?? false),
    );
    _requestedAt.clear();
    state = GuildSoundsState(
      activeGuildIds: <String>{
        for (final GuildCreateData guild in active) guild.guild.id,
      },
      sounds: <String, List<SoundboardSound>>{
        for (final GuildCreateData guild in active)
          guild.guild.id: _fromWire(guild.guild.id, guild.soundboardSounds),
      },
    );
  }

  void handleGuildCreate(GuildCreateData guild) {
    final String guildId = guild.guild.id;
    if (guild.soundboard ?? false) {
      _activate(guildId, _fromWire(guildId, guild.soundboardSounds));
    } else {
      removeGuild(guildId);
    }
  }

  void handleGuildUpdate(GuildCreateData guild) {
    switch (guild.soundboard) {
      case true:
        _activate(guild.guild.id, state.sounds[guild.guild.id]);
      case false:
        removeGuild(guild.guild.id);
      case null:
        break;
    }
  }

  void removeGuild(String guildId) {
    _requestedAt.remove(guildId);
    if (state.activeGuildIds.contains(guildId) ||
        state.sounds.containsKey(guildId)) {
      state = GuildSoundsState(
        activeGuildIds: <String>{...state.activeGuildIds}..remove(guildId),
        sounds: <String, List<SoundboardSound>>{...state.sounds}
          ..remove(guildId),
      );
    }
  }

  void replace(String guildId, List<SoundboardSoundResponse> sounds) {
    _requestedAt.remove(guildId);
    _setSounds(guildId, _fromWire(guildId, sounds));
  }

  void upsert(
    String guildId,
    List<SoundboardSoundResponse> sounds, {
    bool enablesSoundboard = false,
  }) {
    if (enablesSoundboard) {
      _activate(guildId, state.sounds[guildId]);
    }
    final List<SoundboardSound>? loaded = state.sounds[guildId];
    if (loaded != null) {
      _setSounds(
        guildId,
        <String, SoundboardSound>{
          for (final SoundboardSound sound in loaded) sound.id: sound,
          for (final SoundboardSound sound in _fromWire(guildId, sounds))
            sound.id: sound,
        }.values.toList(),
      );
    }
  }

  void delete(String guildId, String soundId) {
    final List<SoundboardSound>? loaded = state.sounds[guildId];
    if (loaded != null) {
      _setSounds(
        guildId,
        loaded.where((SoundboardSound sound) => sound.id != soundId).toList(),
      );
    }
  }

  void request(Iterable<String> guildIds) {
    final DateTime now = DateTime.now();
    final List<String> wanted = guildIds.where((String guildId) {
      final DateTime? asked = _requestedAt[guildId];
      return !state.sounds.containsKey(guildId) &&
          (asked == null || now.difference(asked) >= _kRequestRetryInterval);
    }).toList();
    if (wanted.isNotEmpty &&
        ref.read(gatewayConnectionProvider).requestSoundboardSounds(wanted)) {
      for (final String guildId in wanted) {
        _requestedAt[guildId] = now;
      }
    }
  }

  void _activate(String guildId, List<SoundboardSound>? sounds) {
    if (state.activeGuildIds.contains(guildId) &&
        identical(state.sounds[guildId], sounds)) {
      return;
    }
    state = GuildSoundsState(
      activeGuildIds: <String>{...state.activeGuildIds, guildId},
      sounds: <String, List<SoundboardSound>>{
        ...state.sounds,
        guildId: ?sounds,
      },
    );
  }

  void _setSounds(String guildId, List<SoundboardSound> sounds) {
    state = GuildSoundsState(
      activeGuildIds: state.activeGuildIds,
      sounds: <String, List<SoundboardSound>>{...state.sounds, guildId: sounds},
    );
  }

  List<SoundboardSound> _fromWire(
    String guildId,
    List<SoundboardSoundResponse> sounds,
  ) => <SoundboardSound>[
    for (final SoundboardSoundResponse sound in sounds)
      SoundboardSound.fromResponse(sound, guildId: guildId),
  ];
}
