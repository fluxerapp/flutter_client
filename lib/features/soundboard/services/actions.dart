import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/cooldowns_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

const int _kTooManyRequests = 429;

final soundboardActionsProvider = Provider<SoundboardActions>(
  (Ref ref) => SoundboardActions(ref.container),
);

class SoundboardActions {
  const SoundboardActions(this._container);

  final ProviderContainer _container;

  Future<void> send(SoundboardSound sound) async {
    final String? channelId = _container.read(soundboardCallProvider);
    if (channelId == null ||
        _container.read(soundCooldownsProvider).containsKey(channelId)) {
      return;
    }
    final SoundCooldowns cooldowns = _container.read(
      soundCooldownsProvider.notifier,
    );
    final SoundCooldown cooldown = cooldowns.start(
      channelId,
      kSoundSendInterval,
    );
    try {
      await _container
          .read(fluxerClientProvider)
          .soundboard
          .sendSoundboardSound(
            channelId: channelId,
            body: SoundboardSoundSendRequest(
              soundId: sound.id,
              sourceGuildId: sound.guildId == null
                  ? const JsonNullable<String>.undefined()
                  : JsonNullable<String>.of(sound.guildId),
            ),
          );
    } on DioException catch (error) {
      if (error.response?.statusCode != _kTooManyRequests) {
        cooldowns.release(channelId, cooldown);
        rethrow;
      }
      cooldowns.extend(
        channelId,
        cooldown,
        Duration(milliseconds: retryAfterMsFromDioException(error) ?? 0),
      );
    }
  }

  Future<void> announceArrival() async {
    final VoiceSessionState session = _container.read(voiceSessionProvider);
    final String? guildId = session.guildId;
    final String? channelId = session.channelId;
    final Map<String?, JoinSound> sounds = _container.read(joinSoundsProvider);
    if (guildId == null ||
        channelId == null ||
        channelId != _container.read(soundboardCallProvider) ||
        !_container.read(userSoundboardActiveProvider) ||
        !_container.read(
          instanceFeatureEnabledProvider(LimitKeys.featureVoiceEntranceSounds),
        ) ||
        !(sounds.containsKey(guildId) || sounds.containsKey(null))) {
      return;
    }
    final String? userId = _container.read(currentUserIdProvider);
    final bool alreadyHere = _container
        .read(voiceStatesInChannelProvider(guildId, channelId))
        .any(
          (VoiceState state) =>
              state.userId == userId &&
              state.connectionId != session.activeConnectionId,
        );
    if (alreadyHere) {
      return;
    }
    try {
      await _container
          .read(fluxerClientProvider)
          .soundboard
          .sendCustomCallSound(channelId: channelId);
    } on Object catch (error) {
      talker.warning('[Soundboard] Entrance sound was not sent: $error');
    }
  }
}
