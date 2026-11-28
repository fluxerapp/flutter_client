import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_dart/gateway.dart';

List<VoiceState> _userVoiceActivities(
  Map<String, VoiceState> map,
  String userId,
) {
  final Map<String, VoiceState> byChannel = <String, VoiceState>{};
  for (final VoiceState state in map.values) {
    final String? channelId = state.channelId;
    if (state.userId != userId || channelId == null) {
      continue;
    }
    final String key = '${state.guildId ?? ''}:$channelId';
    final VoiceState? existing = byChannel[key];
    if (existing == null || (state.selfStream && !existing.selfStream)) {
      byChannel[key] = state;
    }
  }
  return byChannel.values.toList(growable: false);
}

String _fingerprint(List<VoiceState> states) => <String>[
  for (final VoiceState state in states)
    '${state.guildId}:${state.channelId}:${state.connectionId}:${state.selfStream}',
].join('|');

final ProviderFamily<List<VoiceState>, String> userVoiceActivityProvider =
    Provider.family<List<VoiceState>, String>((Ref ref, String userId) {
      ref.watch(
        voiceStatesMapProvider(watchAccountUserId(ref)).select(
          (Map<String, VoiceState> map) =>
              _fingerprint(_userVoiceActivities(map, userId)),
        ),
      );
      return _userVoiceActivities(
        ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
        userId,
      );
    });
