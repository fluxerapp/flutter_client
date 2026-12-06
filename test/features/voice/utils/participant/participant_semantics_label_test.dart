import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_semantics_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

VoiceState _voice({
  bool selfMute = false,
  bool selfVideo = false,
  bool selfStream = false,
}) => VoiceState.fromJson(<String, dynamic>{
  'guild_id': null,
  'channel_id': 'c1',
  'user_id': 'u1',
  'connection_id': 'conn-1',
  'session_id': 'session-u1',
  'member': null,
  'mute': false,
  'deaf': false,
  'self_mute': selfMute,
  'self_deaf': false,
  'self_video': selfVideo,
  'self_stream': selfStream,
  'is_mobile': false,
  'suppress': false,
  'viewer_stream_keys': <String>[],
  'e2ee_capable': false,
  'region_id': null,
  'server_id': null,
  'version': 1,
});

void main() {
  final FluxerLocalizations l10n = lookupFluxerLocalizations(
    const Locale('en'),
  );

  test('speaks you, camera, screen share and focus on camera tiles', () {
    expect(
      voiceParticipantSemanticsLabel(
        l10n: l10n,
        display: 'Alex',
        voice: _voice(selfMute: true, selfVideo: true, selfStream: true),
        speaking: false,
        isSelf: true,
        focused: true,
      ),
      'Alex, you, Muted, camera on, sharing screen, focused',
    );
  });

  test('names screen share tiles as the person screen', () {
    expect(
      voiceParticipantSemanticsLabel(
        l10n: l10n,
        display: 'Alex',
        voice: _voice(selfStream: true),
        speaking: true,
        isScreenShare: true,
      ),
      "Alex's screen",
    );
  });

  test('keeps the plain label for others without extra state', () {
    expect(
      voiceParticipantSemanticsLabel(
        l10n: l10n,
        display: 'Sam',
        voice: _voice(),
        speaking: true,
      ),
      'Sam, Speaking',
    );
  });
}
