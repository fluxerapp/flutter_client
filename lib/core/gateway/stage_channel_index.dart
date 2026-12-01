import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';

class StageChannelIndex {
  final Map<String, Set<String>> _byGuild = <String, Set<String>>{};
  final Set<String> _channelIds = <String>{};

  bool isStage(String? channelId) =>
      channelId != null && _channelIds.contains(channelId);

  void replaceGuild(String guildId, Iterable<ChannelResponse> channels) {
    dropGuild(guildId);
    for (final ChannelResponse channel in channels) {
      if (channel.type == ChannelType.guildStageVoice) {
        _add(guildId, channel.id);
      }
    }
  }

  void upsertChannel(ChannelResponse channel) {
    final String? guildId = channel.guildId;
    if (channel.type == ChannelType.guildStageVoice && guildId != null) {
      _add(guildId, channel.id);
    } else {
      removeChannel(channel.id);
    }
  }

  void removeChannel(String channelId) {
    if (!_channelIds.remove(channelId)) {
      return;
    }
    for (final Set<String> ids in _byGuild.values) {
      ids.remove(channelId);
    }
  }

  void dropGuild(String guildId) {
    final Set<String>? ids = _byGuild.remove(guildId);
    if (ids != null) {
      _channelIds.removeAll(ids);
    }
  }

  void clear() {
    _byGuild.clear();
    _channelIds.clear();
  }

  VoiceState? storedVoiceState(VoiceState voiceState, String? currentUserId) {
    final String? channelId = voiceState.channelId;
    if (channelId == null || voiceState.userId == currentUserId) {
      return voiceState;
    }
    if (!isStage(channelId)) {
      return voiceState;
    }
    if (resolveStageRole(voiceState) != StageRole.audience) {
      return voiceState;
    }
    return null;
  }

  List<VoiceState> filterStored(
    List<VoiceState> voiceStates,
    String? currentUserId,
  ) {
    if (_channelIds.isEmpty) {
      return voiceStates;
    }
    return <VoiceState>[
      for (final VoiceState voiceState in voiceStates)
        if (storedVoiceState(voiceState, currentUserId) != null) voiceState,
    ];
  }

  void _add(String guildId, String channelId) {
    (_byGuild[guildId] ??= <String>{}).add(channelId);
    _channelIds.add(channelId);
  }
}
