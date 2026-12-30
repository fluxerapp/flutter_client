import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/send_tokens_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

const int _kTooManyRequests = 429;
const String _kRateLimitScopeHeader = 'x-ratelimit-scope';
const String _kSharedScope = 'shared';

class SoundCallBusyException implements Exception {
  const SoundCallBusyException(this.retryAfter);

  final Duration retryAfter;

  @override
  String toString() => 'Too many sounds in this call, wait $retryAfter';
}

final soundboardActionsProvider = Provider<SoundboardActions>(
  (Ref ref) => SoundboardActions(ref.container),
);

class SoundboardActions {
  const SoundboardActions(this._container);

  final ProviderContainer _container;

  Future<void> send(SoundboardSound sound) async {
    final String? channelId = _container.read(soundboardCallProvider);
    if (channelId == null) {
      return;
    }
    final SoundSendTokens tokens = _container.read(
      soundSendTokensProvider.notifier,
    );
    final Duration busy = tokens.callBusyFor(channelId);
    if (busy > Duration.zero) {
      throw SoundCallBusyException(busy);
    }
    final int? epoch = tokens.take(channelId);
    if (epoch == null) {
      return;
    }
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
        tokens.refund(channelId, epoch);
        rethrow;
      }
      final Duration retryAfter = Duration(
        milliseconds: retryAfterMsFromDioException(error) ?? 0,
      );
      if (error.response?.headers.value(_kRateLimitScopeHeader) !=
          _kSharedScope) {
        tokens.exhaust(channelId, epoch, retryAfter);
        return;
      }
      tokens.markCallBusy(channelId, epoch, retryAfter);
      throw SoundCallBusyException(retryAfter);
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
