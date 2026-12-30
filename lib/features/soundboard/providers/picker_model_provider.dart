import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/send_bucket.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/send_tokens_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/shared_sounds_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';

@immutable
class SoundGuildIds {
  const SoundGuildIds(this.ids);

  final List<String> ids;

  @override
  bool operator ==(Object other) =>
      other is SoundGuildIds && listEquals(other.ids, ids);

  @override
  int get hashCode => Object.hashAll(ids);
}

final soundPickerGuildsProvider = Provider<SoundGuildIds>(
  (Ref ref) => SoundGuildIds(
    visibleSoundGuilds(
      channelGuildId: ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
      ),
      memberGuildIds: <String>[
        for (final Guild guild in ref.watch(soundboardGuildsProvider)) guild.id,
      ],
      hasGlobalExpressions: ref.watch(
        instanceFeatureEnabledProvider(LimitKeys.featureGlobalExpressions),
      ),
    ),
  ),
);

final activeSoundCooldownProvider = Provider<SoundCooldown?>((Ref ref) {
  final String? channelId = ref.watch(soundboardCallProvider);
  return ref.watch(
    soundSendTokensProvider.select(
      (Map<String, SoundSendBucket> buckets) => buckets[channelId]?.cooldown,
    ),
  );
});

final soundPickerLoadingProvider = Provider<bool>((Ref ref) {
  final GuildSoundsState sounds = ref.watch(guildSoundsProvider);
  return ref.watch(defaultSoundsProvider).isLoading ||
      ref
          .watch(soundPickerGuildsProvider)
          .ids
          .any(
            (String id) =>
                sounds.activeGuildIds.contains(id) &&
                !sounds.sounds.containsKey(id),
          );
});

final soundPickerModelProvider = Provider<SoundPickerModel>((Ref ref) {
  final String? channelId = ref.watch(soundboardCallProvider);
  final String? guildId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
  );
  final int permissions = guildId == null || channelId == null
      ? 0
      : ref.watch(
          channelPermissionCacheProvider(
            watchAccountUserId(ref),
          ).select((ChannelPermissionCaches caches) => caches[channelId] ?? 0),
        );
  final VoiceState? self = ref.watch(activeSelfVoiceStateProvider);
  final GuildSoundsState sounds = ref.watch(guildSoundsProvider);
  return buildSoundPickerModel(
    channelGuildId: guildId,
    visibleGuildIds: ref.watch(soundPickerGuildsProvider).ids,
    guildSounds: sounds.of,
    defaultSounds:
        ref.watch(defaultSoundsProvider).value ?? const <SoundboardSound>[],
    canUseSoundboard:
        channelId != null &&
        (guildId == null ||
            hasPermission(permissions, PermissionBits.speak) &&
                hasPermission(permissions, PermissionBits.useSoundboard)),
    canUseExternalSounds:
        guildId == null ||
        hasPermission(permissions, PermissionBits.useExternalSounds),
    voiceBlocked:
        self != null &&
        (self.selfDeaf || self.mute || self.deaf || self.suppress),
    coolingDown: ref.watch(activeSoundCooldownProvider) != null,
  );
});
