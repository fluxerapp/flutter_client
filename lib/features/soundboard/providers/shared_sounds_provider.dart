import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_dart/export.dart';

final defaultSoundsProvider = FutureProvider<List<SoundboardSound>>((
  Ref ref,
) async {
  final List<SoundboardSoundResponse> sounds = await ref
      .watch(fluxerClientProvider)
      .soundboard
      .listDefaultSoundboardSounds();
  return sounds.map(SoundboardSound.fromResponse).toList();
});

final legacySoundsProvider =
    AsyncNotifierProvider<LegacySounds, List<SoundboardSound>>(
      LegacySounds.new,
    );

class LegacySounds extends AsyncNotifier<List<SoundboardSound>> {
  @override
  Future<List<SoundboardSound>> build() async {
    final List<SoundboardSoundResponse> sounds = await ref
        .watch(fluxerClientProvider)
        .users
        .listLegacySounds();
    return sounds.map(SoundboardSound.fromResponse).toList();
  }

  Future<void> delete(String soundId) async {
    await ref
        .read(fluxerClientProvider)
        .users
        .deleteLegacySound(soundId: soundId);
    if (ref.mounted) {
      state = AsyncData<List<SoundboardSound>>(<SoundboardSound>[
        for (final SoundboardSound sound
            in state.value ?? const <SoundboardSound>[])
          if (sound.id != soundId) sound,
      ]);
    }
  }
}
