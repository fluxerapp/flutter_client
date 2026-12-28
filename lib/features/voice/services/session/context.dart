import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/audio_route_recovery.dart';
import 'package:fluxer_app/features/voice/services/session/connect_watchdogs.dart';
import 'package:fluxer_app/features/voice/services/session/connection.dart';
import 'package:fluxer_app/features/voice/services/session/e2ee_sync.dart';
import 'package:fluxer_app/features/voice/services/session/engine_link.dart';
import 'package:fluxer_app/features/voice/services/session/gateway_events.dart';
import 'package:fluxer_app/features/voice/services/session/livekit_connect.dart';
import 'package:fluxer_app/features/voice/services/session/local_audio.dart';
import 'package:fluxer_app/features/voice/services/session/mesh_link.dart';
import 'package:fluxer_app/features/voice/services/session/publish_permissions.dart';
import 'package:fluxer_app/features/voice/services/session/region_hot_swap.dart';
import 'package:fluxer_app/features/voice/services/session/remote_audio.dart';
import 'package:fluxer_app/features/voice/services/session/room_events.dart';
import 'package:fluxer_app/features/voice/services/session/screen_share.dart';
import 'package:fluxer_app/features/voice/services/session/self_media.dart';
import 'package:fluxer_app/features/voice/services/session/teardown.dart';
import 'package:fluxer_app/features/voice/services/session/transport_link.dart';
import 'package:fluxer_app/features/voice/services/session/transport_recovery.dart';
import 'package:fluxer_app/features/voice/utils/connection/join_timing.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class SessionContext {
  SessionContext({
    required this._read,
    required this._write,
    required this._ref,
  });

  final VoiceSessionState Function() _read;
  final void Function(VoiceSessionState) _write;
  final Ref Function() _ref;

  VoiceSessionState get state => _read();

  set state(VoiceSessionState value) => _write(value);

  Ref get ref => _ref();

  int connectGeneration = 0;

  String? expectedGuildId;

  String? expectedChannelId;

  DateTime? lastConnectRequestAt;

  bool pendingRingAfterConnect = false;

  bool pendingRingSilently = false;

  List<String>? outboundRingRecipients;

  bool togglingVideo = false;

  int? handledRoomConnectedAttempt;

  bool startWithVideoAfterConnect = false;

  DateTime? lastCameraOrientationRefresh;

  Listenable? observedLocalParticipant;

  Room? managedLiveKitRoom;

  VoiceTransport? managedTransport;

  String? voiceMovePreviousChannelId;

  bool intentionalLiveKitTeardown = false;

  Future<void>? connectLiveKitInFlight;

  Future<void>? leaveVoiceInFlight;

  Completer<void> connectAbort = Completer<void>();

  bool endCallRequested = false;

  String? leaveChannelId;

  int? boundRoomAttemptId;

  String? activeConnectionGuildId;

  bool pendingSelfMute = false;

  bool pendingSelfDeaf = false;

  bool mutedBeforeDeafen = false;

  int? lastChannelBitrate;

  String? voiceServerRoom;

  VoiceJoinTiming? joinTiming;

  Future<void>? liveKitTeardownTail;

  bool preJoinPermissionsInFlight = false;

  final Set<Room> roomsInTeardown = <Room>{};

  final Expando<Future<void>> roomTeardowns = Expando<Future<void>>(
    'voiceRoomTeardown',
  );

  late final VoiceConnection connection = VoiceConnection(this);
  late final ConnectWatchdogs watchdogs = ConnectWatchdogs(this);
  late final MeshLink mesh = MeshLink(this);
  late final EngineLink engine = EngineLink(this);
  late final TransportLink transports = TransportLink(this);
  late final GatewayEvents events = GatewayEvents(this);
  late final E2eeSync e2ee = E2eeSync(this);
  late final LiveKitConnect livekit = LiveKitConnect(this);
  late final RegionHotSwap hotSwap = RegionHotSwap(this);
  late final SessionTeardown teardown = SessionTeardown(this);
  late final SelfMedia media = SelfMedia(this);
  late final ScreenShare screenShare = ScreenShare(this);
  late final TransportRecovery recovery = TransportRecovery(this);
  late final AudioRouteRecovery audioRoutes = AudioRouteRecovery(this);
  late final LocalAudio localAudio = LocalAudio(this);
  late final RemoteAudio remoteAudio = RemoteAudio(this);
  late final PublishPermissions permissions = PublishPermissions(this);
  late final RoomEvents roomEvents = RoomEvents(this);
}
