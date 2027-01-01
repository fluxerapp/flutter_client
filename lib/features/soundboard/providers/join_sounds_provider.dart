import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_dart/export.dart';

final joinSoundsProvider =
    NotifierProvider<JoinSounds, Map<String?, JoinSound>>(JoinSounds.new);

class JoinSounds extends Notifier<Map<String?, JoinSound>> {
  @override
  Map<String?, JoinSound> build() {
    ref.watch(currentUserIdProvider);
    return const <String?, JoinSound>{};
  }

  void handleReady(Iterable<UserGuildSettingsResponse> settings) {
    state = <String?, JoinSound>{
      for (final UserGuildSettingsResponse entry in settings)
        entry.guildId: ?entry.joinSound,
    };
  }

  void handleUpdate(String? guildId, Map<String, dynamic> settings) {
    if (settings.containsKey('join_sound')) {
      final Object? sound = settings['join_sound'];
      _set(
        guildId,
        sound is Map ? JoinSound.fromJson(sound.cast<String, Object?>()) : null,
      );
    }
  }

  Future<void> choose(String? guildId, JoinSound? sound) async {
    final UsersApi users = ref.read(fluxerClientProvider).users;
    final UserGuildSettingsUpdateRequest body = UserGuildSettingsUpdateRequest(
      joinSound: JsonNullable<JoinSoundInput>.of(
        sound == null
            ? null
            : JoinSoundInput(soundId: sound.soundId, guildId: sound.guildId),
      ),
    );
    await (guildId == null
        ? users.updateDmNotificationSettings(body: body)
        : users.updateGuildSettingsForUser(guildId: guildId, body: body));
    if (ref.mounted) {
      _set(guildId, sound);
    }
  }

  void forgetLegacySound(String soundId) {
    state = <String?, JoinSound>{
      for (final MapEntry<String?, JoinSound> entry in state.entries)
        if (entry.value.soundId != soundId ||
            entry.value.guildId != kDefaultSoundsGuildId)
          entry.key: entry.value,
    };
  }

  void _set(String? guildId, JoinSound? sound) {
    final Map<String?, JoinSound> next = <String?, JoinSound>{...state};
    if (sound == null) {
      next.remove(guildId);
    } else {
      next[guildId] = sound;
    }
    state = next;
  }
}
