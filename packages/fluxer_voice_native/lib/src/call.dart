import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/client.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/src/direct.dart';
import 'package:fluxer_voice_native/src/event.dart';
import 'package:fluxer_voice_native/src/host.dart';
import 'package:fluxer_voice_native/src/identity.dart';
import 'package:fluxer_voice_native/src/input_level.dart';
import 'package:fluxer_voice_native/src/microphone.dart';
import 'package:fluxer_voice_native/src/participant.dart';
import 'package:fluxer_voice_native/src/quality.dart';
import 'package:fluxer_voice_native/src/want.dart';

abstract interface class EngineCallObserver {
  void onConnected();

  void onReconnecting();

  void onReconnected();

  void onGrantExpired();

  void onClosed(EngineCloseReason reason);

  void onAudioFault(EngineAudioFault fault);

  void onCameraEncodeFailed();

  void onQualityNotice(EngineQualityNotice notice);

  void onIdentity(EngineIdentity identity);

  void onParticipantJoined(
    EngineParticipant participant, {
    required bool existing,
  });

  void onParticipantLeft(EngineParticipant participant);
}

class EngineCall extends ChangeNotifier {
  EngineCall({
    required this._client,
    required EngineGrant grant,
    required this._observer,
  }) : _grant = grant,
       local = EngineParticipant(
         userId: grant.userId,
         sessionId: grant.sessionId,
       );

  final EngineClient _client;
  EngineGrant _grant;
  final EngineCallObserver _observer;
  final EngineParticipant local;

  final Map<String, EngineParticipant> _known = <String, EngineParticipant>{};
  final Map<String, EngineParticipant> _remote = <String, EngineParticipant>{};
  final Set<String> _speaking = <String>{};
  final Set<String> _prioritySpeaking = <String>{};
  StreamSubscription<EngineEvent>? _subscription;
  int? _connection;
  EngineConnectionState _state = EngineConnectionState.connecting;
  MicrophoneState _microphone = const MicrophoneState();
  Map<String, int> _cameraWants = const <String, int>{};
  List<EngineVideoWant> _sentWants = const <EngineVideoWant>[];
  Timer? _wantsTimer;
  int? _audioUse;
  late bool _receiveOnly = grant.receiveOnly;
  bool _cameraOn = false;
  EngineVideoEncoder? _cameraEncoder;
  bool _everConnected = false;
  bool _closed = false;
  bool _audioHeld = false;
  String? _privacyCode;
  EngineCallQuality _quality = const EngineCallQuality();
  EngineDirect? _direct;
  EngineDirectConsent? _directConsent;
  bool _isTalkingWhileMuted = false;
  bool _usesSystemProcessing = false;
  bool _systemReducesNoise = false;

  EngineGrant get grant => _grant;

  late final EngineInputLevel _inputLevel = EngineInputLevel(_setInputMeter);

  ValueListenable<double> get inputLevel => _inputLevel;

  void _setInputMeter({required bool enabled}) {
    if (!_closed) {
      _client.setInputMeter(enabled: enabled);
    }
  }

  int? get connection => _connection;

  EngineConnectionState get state => _state;

  bool get everConnected => _everConnected;

  bool get isAlone =>
      _state == EngineConnectionState.connected && _remote.isEmpty;

  String? get privacyCode => _privacyCode;

  EngineCallQuality get quality => _quality;

  EngineVideoEncoder? get cameraEncoder => _cameraEncoder;

  EngineDirect? get direct => _direct;

  MicrophoneState get microphone => _microphone;

  int? get microphoneSession => _client.microphoneSession;

  bool get isTalkingWhileMuted => _isTalkingWhileMuted;

  bool get usesSystemProcessing => _usesSystemProcessing;

  bool get systemReducesNoise => _systemReducesNoise;

  late final Map<String, EngineParticipant> remote = UnmodifiableMapView(
    _remote,
  );

  late final Set<String> speaking = UnmodifiableSetView(_speaking);

  late final Set<String> prioritySpeaking = UnmodifiableSetView(
    _prioritySpeaking,
  );

  EngineParticipant participant({
    required String userId,
    required String sessionId,
  }) => _known[sessionId] ??= EngineParticipant(
    userId: userId,
    sessionId: sessionId,
  );

  void connect({bool speaker = true}) {
    _audioUse = _client.startAudio(speaker: speaker);
    _subscription = _client.events.listen(_onEvent);
    final int connection = _connection = _client.connect(grant);
    if (_receiveOnly != grant.receiveOnly) {
      _client.setReceiveOnly(connection, receiveOnly: _receiveOnly);
    }
    if (_directConsent case final EngineDirectConsent consent) {
      _client.setDirectConsent(connection, consent);
    }
  }

  void renewGrant({required String endpoint, required String token}) {
    final int? connection = _connection;
    if (_closed || token == _grant.token) {
      return;
    }
    _grant = _grant.renewed(endpoint: endpoint, token: token);
    if (connection != null) {
      _client.renewGrant(connection, endpoint: endpoint, token: token);
    }
  }

  void setDirectConsent(EngineDirectConsent consent) {
    if (_closed || grant.stage || consent == _directConsent) {
      return;
    }
    _directConsent = consent;
    if (_connection case final int connection) {
      _client.setDirectConsent(connection, consent);
    }
  }

  void setMicrophone(MicrophoneState next) {
    if (_closed || next == _microphone) {
      return;
    }
    _microphone = next;
    _client.setMicrophone(next);
  }

  void restartMicrophone() {
    if (!_closed && _microphone.open) {
      _client.restartMicrophone();
    }
  }

  void setReceiveOnly({required bool receiveOnly}) {
    if (_closed || receiveOnly == _receiveOnly) {
      return;
    }
    _receiveOnly = receiveOnly;
    if (_connection case final int connection) {
      _client.setReceiveOnly(connection, receiveOnly: receiveOnly);
    }
  }

  void setAudioHeld({required bool held}) {
    if (_closed || held == _audioHeld) {
      return;
    }
    _audioHeld = held;
    _client.setAudioHeld(held: held);
  }

  void setDeafened({required bool deafened}) {
    if (!_closed) {
      _client.setDeafened(deafened: deafened);
    }
  }

  void setVolume(
    String userId,
    double volume, {
    EngineAudioSource source = EngineAudioSource.microphone,
    String? sessionId,
  }) {
    if (!_closed) {
      _client.setVolume(
        userId: userId,
        sessionId: sessionId,
        source: source,
        volume: volume,
      );
    }
  }

  void setBalance(String userId, double balance) {
    if (!_closed) {
      _client.setBalance(userId, balance);
    }
  }

  void setCameraWants(Map<String, int> qualities) {
    _cameraWants = Map<String, int>.of(qualities);
    _sendCameraWants();
  }

  void _scheduleCameraWants() {
    _wantsTimer ??= Timer(kWantsDelay, _sendCameraWants);
  }

  void _sendCameraWants() {
    _wantsTimer?.cancel();
    _wantsTimer = null;
    final int? connection = _connection;
    if (_closed || connection == null) {
      return;
    }
    final List<EngineVideoWant> wants = <EngineVideoWant>[
      for (final MapEntry<String, int> want in _cameraWants.entries)
        if (_remote[want.key] case final EngineParticipant participant)
          wantFor(
            participant.camera,
            userId: participant.userId,
            sessionId: participant.sessionId,
            quality: want.value,
            focused: want.value == kFullQuality,
          ),
    ];
    if (!listEquals(wants, _sentWants)) {
      _sentWants = wants;
      _client.setVideoWants(connection, wants);
    }
  }

  Future<void> startCamera(String trackId, CaptureSettings settings) async {
    final int? connection = _connection;
    if (_closed || connection == null) {
      return;
    }
    await _client.startTrack(connection, trackId, settings);
    if (_closed) {
      await _client.stopCapture(connection);
      return;
    }
    _cameraOn = true;
    _client.setVideoPublished(connection, published: true);
    notifyListeners();
  }

  Future<void> stopCamera() async {
    final int? connection = _connection;
    if (connection == null || !_cameraOn) {
      return;
    }
    _cameraOn = false;
    _cameraEncoder = null;
    if (!_closed) {
      _client.setVideoPublished(connection, published: false);
      notifyListeners();
    }
    await _client.stopCapture(connection);
  }

  Future<String?> verificationCode(EngineParticipant peer) async {
    final String? publicKey = local.publicKey;
    final String? peerPublicKey = peer.publicKey;
    if (_closed || publicKey == null || peerPublicKey == null) {
      return null;
    }
    return _client.verificationCode(
      userId: local.userId,
      publicKey: publicKey,
      peerUserId: peer.userId,
      peerPublicKey: peerPublicKey,
    );
  }

  void setInputDevice(
    String? label, {
    EngineInputChannels channels = EngineInputChannels.firstTwo,
  }) {
    if (!_closed) {
      _client.setInputDevice(label, channels: channels);
    }
  }

  void setOutputDevice(String? label) {
    if (!_closed) {
      _client.setOutputDevice(label);
    }
  }

  void setStreamOutput(String? label, {required bool sameAsVoice}) {
    if (!_closed) {
      _client.setStreamOutput(label, sameAsVoice: sameAsVoice);
    }
  }

  void _onEvent(EngineEvent event) {
    if (_closed ||
        event is EngineConnectionEvent && event.connection != _connection) {
      return;
    }
    switch (event) {
      case final EngineStateEvent event:
        _onState(event);
      case EngineGrantExpiredEvent():
        _observer.onGrantExpired();
      case final EngineParticipantJoinedEvent event:
        final EngineParticipant joined = participant(
          userId: event.userId,
          sessionId: event.sessionId,
        );
        _remote[event.sessionId] = joined;
        _sendCameraWants();
        notifyListeners();
        _observer.onParticipantJoined(joined, existing: event.existing);
      case final EngineParticipantLeftEvent event:
        final EngineParticipant? participant = _remote.remove(event.sessionId);
        _speaking.remove(event.sessionId);
        _prioritySpeaking.remove(event.sessionId);
        if (participant != null) {
          participant
            ..camera = null
            ..publicKey = null;
          notifyListeners();
          _observer.onParticipantLeft(participant);
        }
      case final EngineSpeakingEvent event:
        if (event.source == EngineAudioSource.microphone &&
            _remote.containsKey(event.sessionId)) {
          _setMember(_speaking, event.sessionId, present: event.speaking);
        }
      case final EnginePrioritySpeakingEvent event:
        if (_remote.containsKey(event.sessionId)) {
          _setMember(
            _prioritySpeaking,
            event.sessionId,
            present: event.speaking,
          );
        }
      case final EngineLocalSpeakingEvent event:
        _setMember(_speaking, local.sessionId, present: event.speaking);
      case final EngineMutedSpeechEvent event:
        _isTalkingWhileMuted = event.speaking;
        notifyListeners();
      case EngineMicrophoneSessionEvent():
        notifyListeners();
      case final EngineInputLevelEvent event:
        _inputLevel.report(event.level);
      case final EngineSystemProcessingEvent event:
        _usesSystemProcessing = event.active;
        notifyListeners();
      case final EngineSystemNoiseReductionEvent event:
        _systemReducesNoise = event.active;
        notifyListeners();
      case final EngineEncryptedEvent event:
        _privacyCode = event.code;
        notifyListeners();
      case final EngineLocalIdentityEvent event:
        local.publicKey = event.identity.publicKey;
        notifyListeners();
        _observer.onIdentity(event.identity);
      case final EnginePeerIdentityEvent event:
        participant(
          userId: event.userId,
          sessionId: event.sessionId,
        ).publicKey = event.publicKey;
        notifyListeners();
      case final EngineVideoStatusEvent event:
        _remote[event.sessionId]?.camera?.status = event.status;
      case EngineEncodeFailedEvent():
        if (_cameraOn) {
          _observer.onCameraEncodeFailed();
        }
      case final EngineQualityEvent event:
        _observer.onQualityNotice(event.notice);
      case final EngineVideoEncoderEvent event:
        _cameraEncoder = _cameraOn ? event.encoder : null;
      case final EngineDirectEvent event:
        _onDirect(event.direct);
      case final EngineStatsEvent event:
        _quality = event.quality;
      case final EngineAudioFaultEvent event:
        _observer.onAudioFault(event.fault);
      case final EngineParticipantVideoEvent event:
        _onVideo(event);
      case EngineCaptureEndedEvent() ||
          EngineCaptureStalledEvent() ||
          EngineCaptureVisibilityEvent() ||
          EngineFramerateLoweredEvent() ||
          EngineViewSizeEvent() ||
          EngineInputChannelsEvent() ||
          EngineSoundEndedEvent() ||
          EngineVerificationCodeEvent():
        break;
    }
  }

  void _onState(EngineStateEvent event) {
    final bool resumed = _state == EngineConnectionState.reconnecting;
    _state = event.state;
    notifyListeners();
    switch (event.state) {
      case EngineConnectionState.connected when resumed:
        _observer.onReconnected();
      case EngineConnectionState.connected:
        _everConnected = true;
        _observer.onConnected();
      case EngineConnectionState.reconnecting:
        _observer.onReconnecting();
      case EngineConnectionState.closed:
        _observer.onClosed(event.reason ?? EngineCloseReason.internal);
      case EngineConnectionState.connecting:
        break;
    }
  }

  void _onDirect(EngineDirect direct) {
    _direct = direct;
    final Set<String> unreachable = <String>{
      for (final EngineDirectLink link in direct.unreachable) link.sessionId,
    };
    for (final EngineParticipant participant in _known.values) {
      participant.isUnreachable = unreachable.contains(participant.sessionId);
    }
    notifyListeners();
  }

  void _onVideo(EngineParticipantVideoEvent event) {
    final EngineParticipant? participant = _remote[event.sessionId];
    if (participant == null) {
      return;
    }
    if (!event.active) {
      participant.camera = null;
    } else {
      participant.camera ??= _client.openVideo(
        event.connection,
        event.sessionId,
      )..extent.addListener(_scheduleCameraWants);
    }
    notifyListeners();
  }

  void _setMember(
    Set<String> members,
    String sessionId, {
    required bool present,
  }) {
    if (present ? members.add(sessionId) : members.remove(sessionId)) {
      notifyListeners();
    }
  }

  Future<void> close() async {
    if (_closed) {
      return;
    }
    _setInputMeter(enabled: false);
    _closed = true;
    _inputLevel.value = 0;
    _wantsTimer?.cancel();
    final int? connection = _connection;
    if (connection != null) {
      _client
        ..setMicrophone(const MicrophoneState())
        ..disconnect(connection);
    }
    for (final EngineParticipant participant in _remote.values) {
      participant.camera = null;
    }
    _remote.clear();
    _speaking.clear();
    _prioritySpeaking.clear();
    await _subscription?.cancel();
    await stopCamera();
    if (_audioUse case final int use) {
      await _client.stopAudio(use);
    }
  }
}
