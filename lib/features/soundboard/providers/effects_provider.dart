import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/domain/effect.dart';
import 'package:fluxer_dart/gateway.dart';

final soundEffectsProvider =
    NotifierProvider<SoundEffects, Map<String, SoundEffect>>(SoundEffects.new);

class SoundEffects extends Notifier<Map<String, SoundEffect>> {
  int _lastToken = 0;

  @override
  Map<String, SoundEffect> build() => const <String, SoundEffect>{};

  int show(String userId, VoiceChannelEffectEmoji? emoji) {
    final int token = ++_lastToken;
    state = <String, SoundEffect>{
      ...state,
      userId: SoundEffect(token: token, emoji: emoji),
    };
    return token;
  }

  void clear(String userId, int token) {
    if (ref.mounted && state[userId]?.token == token) {
      state = <String, SoundEffect>{...state}..remove(userId);
    }
  }
}
