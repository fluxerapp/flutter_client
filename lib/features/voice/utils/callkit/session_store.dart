import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';

class VoiceCallKitSessionStore {
  VoiceCallKitSessionStore({this.onSessionEnded});

  final void Function(String channelId)? onSessionEnded;
  final Map<String, VoiceCallKitSession> _sessionsByCallKitId =
      <String, VoiceCallKitSession>{};
  final Map<String, String> _callKitIdByChannelId = <String, String>{};
  final Set<String> _presentedIncomingChannelIds = <String>{};
  final Set<String> _connectedCallKitIds = <String>{};

  bool get isEmpty => _sessionsByCallKitId.isEmpty;

  bool get hasIncomingRing => _sessionsByCallKitId.values.any(
    (VoiceCallKitSession session) =>
        session.kind == VoiceCallKitSessionKind.incomingRing,
  );

  bool get hasActiveVoiceSession => _sessionsByCallKitId.values.any(
    (VoiceCallKitSession session) =>
        session.kind == VoiceCallKitSessionKind.activeVoice,
  );

  String? get soleActiveVoiceChannelId {
    String? channelId;
    for (final VoiceCallKitSession session in _sessionsByCallKitId.values) {
      if (session.kind != VoiceCallKitSessionKind.activeVoice) {
        continue;
      }
      if (channelId != null) {
        return null;
      }
      channelId = session.channelId;
    }
    return channelId;
  }

  List<String> get callKitIds =>
      List<String>.unmodifiable(_sessionsByCallKitId.keys);

  Iterable<MapEntry<String, String>> get channelEntries =>
      _callKitIdByChannelId.entries;

  List<String> incomingRingChannelIdsAbsentFrom(Set<String> liveChannelIds) {
    final List<String> stale = <String>[];
    for (final MapEntry<String, String> entry
        in _callKitIdByChannelId.entries) {
      final VoiceCallKitSession? session = _sessionsByCallKitId[entry.value];
      if (session == null ||
          session.kind != VoiceCallKitSessionKind.incomingRing) {
        continue;
      }
      if (!liveChannelIds.contains(entry.key)) {
        stale.add(entry.key);
      }
    }
    return stale;
  }

  bool containsChannel(String channelId) =>
      _callKitIdByChannelId.containsKey(channelId);

  String? callKitIdForChannel(String channelId) =>
      _callKitIdByChannelId[channelId];

  VoiceCallKitSession? sessionForCallKitId(String callKitId) =>
      _sessionsByCallKitId[callKitId];

  bool isCallKitConnected(String callKitId) =>
      _connectedCallKitIds.contains(callKitId);

  bool wasIncomingPresented(String channelId) =>
      _presentedIncomingChannelIds.contains(channelId);

  void markIncomingPresented(String channelId) {
    _presentedIncomingChannelIds.add(channelId);
  }

  void markCallKitConnected(String callKitId) {
    _connectedCallKitIds.add(callKitId);
  }

  void clearCallKitConnected(String callKitId) {
    _connectedCallKitIds.remove(callKitId);
  }

  String registerSession({
    required String channelId,
    required VoiceCallKitSessionKind kind,
    String? callKitId,
    String? messageId,
    String? connectionId,
    String? targetUserId,
    String? guildId,
  }) {
    final String? existingId = _callKitIdByChannelId[channelId];
    if (existingId != null) {
      final VoiceCallKitSession? existing = _sessionsByCallKitId[existingId];
      if (existing != null) {
        final String? nextTarget = existing.targetUserId ?? targetUserId;
        final String? nextGuild = existing.guildId ?? guildId;
        if (nextTarget != existing.targetUserId ||
            nextGuild != existing.guildId) {
          _sessionsByCallKitId[existingId] = VoiceCallKitSession(
            callKitId: existing.callKitId,
            channelId: existing.channelId,
            kind: existing.kind,
            messageId: existing.messageId,
            connectionId: existing.connectionId,
            targetUserId: nextTarget,
            guildId: nextGuild,
          );
        }
      }
      return existingId;
    }
    final String resolvedId = callKitId ?? resolveVoiceCallKitSessionId();
    final VoiceCallKitSession session = VoiceCallKitSession(
      callKitId: resolvedId,
      channelId: channelId,
      kind: kind,
      messageId: messageId,
      connectionId: connectionId,
      targetUserId: targetUserId,
      guildId: guildId,
    );
    _sessionsByCallKitId[resolvedId] = session;
    _callKitIdByChannelId[channelId] = resolvedId;
    return resolvedId;
  }

  void registerExistingSession(VoiceCallKitSession session) {
    _sessionsByCallKitId[session.callKitId] = session;
    _callKitIdByChannelId[session.channelId] = session.callKitId;
  }

  void unregisterSession(String callKitId, {required String channelId}) {
    final VoiceCallKitSession? ended = _sessionsByCallKitId.remove(callKitId);
    _connectedCallKitIds.remove(callKitId);
    final String? mapped = _callKitIdByChannelId[channelId];
    if (mapped == callKitId) {
      _callKitIdByChannelId.remove(channelId);
    }
    _presentedIncomingChannelIds.remove(channelId);
    if (ended != null) {
      onSessionEnded?.call(ended.channelId);
    }
  }

  void promoteSessionToActiveVoice({
    required String callKitId,
    required String channelId,
    required VoiceCallKitVoiceSnapshot voice,
  }) {
    final VoiceCallKitSession? existing = _sessionsByCallKitId[callKitId];
    if (existing == null ||
        existing.kind == VoiceCallKitSessionKind.activeVoice) {
      return;
    }
    _sessionsByCallKitId[callKitId] = VoiceCallKitSession(
      callKitId: callKitId,
      channelId: channelId,
      kind: VoiceCallKitSessionKind.activeVoice,
      messageId: existing.messageId,
      connectionId: voice.activeConnectionId,
      targetUserId: existing.targetUserId,
      guildId: existing.guildId,
    );
    _presentedIncomingChannelIds.remove(channelId);
  }

  void clearPresentedIncoming(String channelId) {
    _presentedIncomingChannelIds.remove(channelId);
  }

  void clearAll() {
    final List<String> endedChannelIds = _callKitIdByChannelId.keys.toList();
    _sessionsByCallKitId.clear();
    _callKitIdByChannelId.clear();
    _presentedIncomingChannelIds.clear();
    _connectedCallKitIds.clear();
    for (final String channelId in endedChannelIds) {
      onSessionEnded?.call(channelId);
    }
  }
}
