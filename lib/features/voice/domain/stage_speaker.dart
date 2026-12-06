import 'package:flutter/foundation.dart';
import 'package:fluxer_dart/gateway.dart';

@immutable
class StageSpeaker {
  const StageSpeaker({
    required this.userId,
    required this.displayName,
    required this.identity,
    required this.voiceState,
    this.avatarUrl,
    this.avatarColor,
    this.tileColor,
  });

  final String userId;
  final String displayName;
  final String identity;
  final VoiceState voiceState;
  final String? avatarUrl;
  final int? avatarColor;
  final int? tileColor;

  bool get serverMuted => voiceState.mute;

  bool get muted => voiceState.selfMute || voiceState.mute;
}
