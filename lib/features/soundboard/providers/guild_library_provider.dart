import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_library_provider.g.dart';

typedef SoundFields = ({
  String name,
  double volume,
  String? emojiId,
  String? emojiName,
});

@riverpod
class GuildSoundLibrary extends _$GuildSoundLibrary {
  SoundboardApi get _api => ref.read(fluxerClientProvider).soundboard;

  @override
  Future<List<SoundboardSound>> build(String guildId) async {
    ref.listen(
      guildSoundsProvider.select((GuildSoundsState s) => s.sounds[guildId]),
      (_, _) => ref.invalidateSelf(),
    );
    final GuildSoundboardSoundListResponse sounds = await _api
        .listGuildSoundboardSounds(guildId: guildId);
    return <SoundboardSound>[
      for (final SoundboardSoundResponse sound in sounds.items)
        SoundboardSound.fromResponse(sound, guildId: guildId),
    ];
  }

  Future<void> create(SoundFields fields, Uint8List ogg) async {
    await _api.createGuildSoundboardSound(
      guildId: guildId,
      body: GuildSoundboardSoundCreateRequest(
        name: fields.name,
        sound: 'data:audio/ogg;base64,${base64Encode(ogg)}',
        volume: JsonNullable<num>.of(fields.volume),
        emojiId: JsonNullable<String>.of(fields.emojiId),
        emojiName: JsonNullable<String>.of(fields.emojiName),
      ),
    );
    _refresh();
  }

  Future<void> edit(String soundId, SoundFields fields) async {
    await _api.updateGuildSoundboardSound(
      guildId: guildId,
      soundId: soundId,
      body: GuildSoundboardSoundUpdateRequest(
        name: fields.name,
        volume: JsonNullable<num>.of(fields.volume),
        emojiId: JsonNullable<String>.of(fields.emojiId),
        emojiName: JsonNullable<String>.of(fields.emojiName),
      ),
    );
    _refresh();
  }

  Future<void> delete(String soundId) async {
    await _api.deleteGuildSoundboardSound(guildId: guildId, soundId: soundId);
    _refresh();
  }

  void _refresh() {
    if (ref.mounted) {
      ref.invalidateSelf();
    }
  }
}
