import 'package:flutter/foundation.dart';

enum EngineDirectMode { hosted, direct, mesh }

enum EngineDirectNotice {
  unsupported,
  peerWeb,
  peerUnsupported,
  disabled,
  thirdMember,
  failed,
  lost,
  moving,
  consent,
  grant,
}

enum EngineDirectLinkState { connecting, up, unreachable }

@immutable
class EngineDirectLink {
  const EngineDirectLink({
    required this.userId,
    required this.sessionId,
    required this.state,
    this.relayed = false,
  });

  final String userId;
  final String sessionId;
  final EngineDirectLinkState state;
  final bool relayed;

  @override
  bool operator ==(Object other) =>
      other is EngineDirectLink &&
      other.userId == userId &&
      other.sessionId == sessionId &&
      other.state == state &&
      other.relayed == relayed;

  @override
  int get hashCode => Object.hash(userId, sessionId, state, relayed);
}

@immutable
class EngineDirect {
  const EngineDirect({
    required this.mode,
    this.relayed,
    this.notice,
    this.screenHosted = false,
    this.consent = false,
    this.relayOnly = false,
    this.links = const <EngineDirectLink>[],
  });

  final EngineDirectMode mode;
  final bool? relayed;
  final EngineDirectNotice? notice;
  final bool screenHosted;
  final bool consent;
  final bool relayOnly;
  final List<EngineDirectLink> links;

  bool get isConnected => mode != EngineDirectMode.hosted && relayed != null;

  Iterable<EngineDirectLink> get unreachable => links.where(
    (EngineDirectLink link) => link.state == EngineDirectLinkState.unreachable,
  );

  @override
  bool operator ==(Object other) =>
      other is EngineDirect &&
      other.mode == mode &&
      other.relayed == relayed &&
      other.notice == notice &&
      other.screenHosted == screenHosted &&
      other.consent == consent &&
      other.relayOnly == relayOnly &&
      listEquals(other.links, links);

  @override
  int get hashCode => Object.hash(
    mode,
    relayed,
    notice,
    screenHosted,
    consent,
    relayOnly,
    Object.hashAll(links),
  );
}

typedef EngineDirectConsent = ({bool consent, bool relayOnly, int sequence});
