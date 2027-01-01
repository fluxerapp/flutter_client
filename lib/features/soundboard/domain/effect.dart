import 'package:flutter/foundation.dart';
import 'package:fluxer_dart/gateway.dart';

@immutable
class SoundEffect {
  const SoundEffect({required this.token, this.emoji});

  final int token;
  final VoiceChannelEffectEmoji? emoji;
}
