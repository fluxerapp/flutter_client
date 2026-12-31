import 'dart:async';

// LiveKit CallKit audio ownership APIs are marked @experimental.
// ignore_for_file: experimental_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show BuildContext, WidgetsBinding;
import 'package:flutter_callkit_incoming/entities/call_event.dart';
import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/audio/chat_attachment/audio_session.dart';
import 'package:fluxer_app/core/audio/system_voice_call_guard.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/push/apns/voip_mobile_device_registration.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/foreign_incoming_call_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/incoming_call_sheet.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_foreign_call_join_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_in_progress_marker.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_ring.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_params.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:fluxer_app/features/voice/utils/callkit/foreign_account_call_ring.dart';
import 'package:fluxer_app/features/voice/utils/callkit/incoming_call_actions.dart';
import 'package:fluxer_app/features/voice/utils/callkit/session_store.dart';
import 'package:fluxer_app/features/voice/utils/callkit/task_removed_watcher.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_voice_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod/riverpod.dart' show ProviderSubscription;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'callkit_coordinator.g.dart';

const MethodChannel _iosVoipCallKit = MethodChannel('fluxer_app/voip_callkit');

const MethodChannel _androidVoiceTaskRemovedChannel = MethodChannel(
  'fluxer_app/voice_task_removed',
);

VoiceCallKitVoiceSnapshot _voiceCallKitVoiceSnapshot(VoiceSessionState state) {
  return (
    isInVoice: state.isInVoice,
    isConnected: state.isConnected,
    isConnecting: state.isConnecting,
    channelId: state.channelId,
    activeConnectionId: state.activeConnectionId,
  );
}

bool get _isIOS => defaultTargetPlatform == TargetPlatform.iOS;

bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;

@Riverpod(keepAlive: true)
void voiceCallKitCoordinator(Ref ref) {
  if (!isNativeVoiceCallKitPlatform) {
    return;
  }
  final VoiceCallKitCoordinatorLogic logic = VoiceCallKitCoordinatorLogic(ref)
    ..init();
  ref.onDispose(logic.dispose);
}

class VoiceCallKitCoordinatorLogic {
  VoiceCallKitCoordinatorLogic(this._ref)
    : _accounts = _ref.read(accountSessionsProvider),
      _accountId = _ref.read(sessionAccountIdProvider),
      _isMobileCallKitPlatform = _isIOS || _isAndroid;

  static final Set<VoiceCallKitCoordinatorLogic> _running =
      <VoiceCallKitCoordinatorLogic>{};

  static final Stream<CallEvent?> _callEvents = FlutterCallkitIncoming.onEvent;

  final Ref _ref;
  final AccountSessionsController? _accounts;
  final String? _accountId;
  final bool _isMobileCallKitPlatform;
  late final VoiceCallKitSessionStore _sessions = VoiceCallKitSessionStore(
    onSessionEnded: _dismissForeignSheet,
  );
  StreamSubscription<CallEvent?>? _eventSubscription;
  Future<void> _syncQueue = Future<void>.value();
  bool _permissionsRequested = false;
  bool _isEndingProgrammatically = false;
  bool _isApplyingCallKitMuteToVoice = false;
  bool _callKitOwnsAudioSession = false;
  DateTime? _suppressUserEndHandlingUntil;
  final Map<String, DateTime> _programmaticEndAt = <String, DateTime>{};
  DateTime? _programmaticEndAllUntil;
  DateTime? _gatewayReadyAt;
  Timer? _ringSweepTimer;
  Timer? _activeCallsSettleTimer;
  Timer? _foregroundServiceReassertTimer;
  final Set<String> _heldCallKitIds = <String>{};
  bool _mutedForHold = false;
  final Set<String> _acceptInFlight = <String>{};
  final Set<String> _foreignJoinChannels = <String>{};
  final Map<String, Completer<void>> _foreignSheets =
      <String, Completer<void>>{};
  final Set<String> _pendingRingsSeen = <String>{};
  final Set<String> _handledAcceptIds = <String>{};
  final Set<String> _handledEndIds = <String>{};
  Timer? _audioSessionRecoveryTimer;
  final List<Timer> _speakerReapplyTimers = <Timer>[];
  String? _interruptedChannelIdPendingLeave;

  bool get _otherAccountInCall =>
      _accounts?.callLease.otherHolder(_accountId) != null;

  bool get _isOpenAccount =>
      _accounts == null || _accounts.active.accountId == _accountId;

  bool get _holdsCall => _ref.read(voiceSessionProvider).isInVoice;

  Iterable<VoiceCallKitCoordinatorLogic> get _otherAccounts => _running.where(
    (VoiceCallKitCoordinatorLogic logic) => !identical(logic, this),
  );

  bool get _otherAccountHasCalls =>
      _otherAccountInCall ||
      _otherAccounts.any(
        (VoiceCallKitCoordinatorLogic logic) => !logic._sessions.isEmpty,
      );

  bool get _isAnswering =>
      _acceptInFlight.isNotEmpty ||
      _foreignJoinChannels.isNotEmpty ||
      _ref.read(pendingForeignCallJoinProvider) != null;

  bool get _callUsesAudioSession =>
      _sessions.hasActiveVoiceSession ||
      _otherAccounts.any(
        (VoiceCallKitCoordinatorLogic logic) =>
            logic._sessions.hasActiveVoiceSession ||
            logic._callKitOwnsAudioSession,
      );

  bool _isInVoiceOn(String channelId) =>
      _holdsCall && _ref.read(voiceSessionProvider).channelId == channelId;

  bool _isOtherAccountsActiveCall(String callKitId) => _otherAccounts.any(
    (VoiceCallKitCoordinatorLogic logic) =>
        logic._sessions.sessionForCallKitId(callKitId)?.kind ==
        VoiceCallKitSessionKind.activeVoice,
  );

  bool _handlesEvent(CallEvent event) {
    if (event is CallEventActionDidUpdateDevicePushTokenVoip) {
      return _isOpenAccount;
    }
    final String? callKitId = _callKitIdOf(event);
    if (callKitId == null) {
      return _holdsCall || _isOpenAccount && !_otherAccountInCall;
    }
    for (final VoiceCallKitCoordinatorLogic logic in _running) {
      if (logic._sessions.sessionForCallKitId(callKitId) != null) {
        return identical(logic, this);
      }
    }
    return _isOpenAccount;
  }

  void init() {
    _running.add(this);
    if (_isAndroid) {
      _androidVoiceTaskRemovedChannel.setMethodCallHandler((
        MethodCall call,
      ) async {
        if (call.method != 'notifyTaskRemoved') {
          return;
        }
        for (final VoiceCallKitCoordinatorLogic logic in _running.toList()) {
          await logic._enqueueSync(logic._handleAppTaskRemoved);
        }
      });
    }
    _ref.listen<PendingForeignCallJoin?>(pendingForeignCallJoinProvider, (
      PendingForeignCallJoin? _,
      PendingForeignCallJoin? next,
    ) {
      if (next == null || !_ref.read(gatewayReadyProvider)) {
        return;
      }
      if (_ref.read(currentUserIdProvider) != next.accountUserId) {
        return;
      }
      _scheduleSync(_flushForeignCallJoin);
    });
    _eventSubscription = _callEvents.listen(_handleCallEvent);
    unawaited(_attachNativeCalls());
    _ref
      ..listen<List<String>>(pendingIncomingVoiceChannelIdsProvider, (
        List<String>? _,
        List<String> next,
      ) {
        _scheduleSync(
          () => _syncIncomingPresentation(
            next,
            activeVoice: _voiceCallKitVoiceSnapshot(
              _ref.read(voiceSessionProvider),
            ),
          ),
        );
      })
      ..listen<Map<String, CallState>>(
        activeCallsProvider(readAccountUserId(_ref)),
        (Map<String, CallState>? _, Map<String, CallState> _) {
          if (_sessions.isEmpty) {
            return;
          }
          _scheduleSync(_syncStaleCallKitSessions);
        },
      )
      ..listen<VoiceSessionState>(voiceSessionProvider, (
        VoiceSessionState? previous,
        VoiceSessionState next,
      ) {
        final VoiceCallKitVoiceSnapshot? previousSnapshot = previous == null
            ? null
            : _voiceCallKitVoiceSnapshot(previous);
        final VoiceCallKitVoiceSnapshot nextSnapshot =
            _voiceCallKitVoiceSnapshot(next);
        if (previousSnapshot == nextSnapshot) {
          return;
        }
        if (_isAndroid) {
          _recordVoiceCallInProgress(previousSnapshot, nextSnapshot);
        }
        _scheduleSync(() => _syncVoiceSession(previousSnapshot, nextSnapshot));
      })
      ..listen<bool>(gatewayReadyProvider, (bool? previous, bool next) {
        if (!next) {
          _gatewayReadyAt = null;
          _cancelRingSweep();
          _activeCallsSettleTimer?.cancel();
          _activeCallsSettleTimer = null;
          return;
        }
        if (previous ?? false) {
          return;
        }
        _gatewayReadyAt = DateTime.now();
        _armActiveCallsSettleSync();
        _scheduleRingSweepAfterReady();
        _scheduleSync(() async {
          await _flushForeignCallJoin();
          await _leaveInterruptedVoiceSessionIfNeeded();
        });
      })
      ..listen<int>(gatewayFullRecoveryProvider, (int? previous, int next) {
        if (next <= 0 || previous == next) {
          return;
        }
        _pendingRingsSeen.clear();
        _scheduleRingSweepAfterReady();
      })
      ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
        if (previous == next) {
          return;
        }
        _scheduleSync(() => _syncForegroundChange(isForeground: next));
      })
      ..listen<Map<String, VoiceState>>(
        voiceStatesMapProvider(readAccountUserId(_ref)),
        (Map<String, VoiceState>? previous, Map<String, VoiceState> next) {
          if (_interruptedChannelIdPendingLeave != null) {
            _scheduleSync(_leaveInterruptedVoiceSessionIfNeeded);
          }
          if (_sessions.isEmpty) {
            return;
          }
          _scheduleSync(
            () =>
                _syncCallKitMuteFromVoiceStates(previous: previous, next: next),
          );
        },
      );
  }

  void dispose() {
    _running.remove(this);
    if (_isAndroid) {
      if (_running.isEmpty) {
        _androidVoiceTaskRemovedChannel.setMethodCallHandler(null);
      }
    }
    _cancelAudioSessionRecovery();
    _cancelSpeakerOutputReapply();
    _cancelRingSweep();
    _activeCallsSettleTimer?.cancel();
    _activeCallsSettleTimer = null;
    _foregroundServiceReassertTimer?.cancel();
    _foregroundServiceReassertTimer = null;
    unawaited(_eventSubscription?.cancel());
    if (!_sessions.isEmpty) {
      unawaited(_endAllCallKitSessions());
    }
  }

  void _cancelRingSweep() {
    _ringSweepTimer?.cancel();
    _ringSweepTimer = null;
  }

  void _scheduleRingSweepAfterReady() {
    _cancelRingSweep();
    _ringSweepTimer = Timer(kVoiceCallKitGatewayRingSyncDelay, () {
      _ringSweepTimer = null;
      _scheduleSync(_endRingsMissingFromGateway);
    });
  }

  void _armActiveCallsSettleSync() {
    _activeCallsSettleTimer?.cancel();
    _activeCallsSettleTimer = Timer(kVoiceCallKitActiveCallsSettleDelay, () {
      _activeCallsSettleTimer = null;
      if (_sessions.isEmpty) {
        return;
      }
      _scheduleSync(_syncStaleCallKitSessions);
    });
  }

  void _cancelAudioSessionRecovery() {
    _audioSessionRecoveryTimer?.cancel();
    _audioSessionRecoveryTimer = null;
  }

  void _cancelSpeakerOutputReapply() {
    for (final Timer timer in _speakerReapplyTimers) {
      timer.cancel();
    }
    _speakerReapplyTimers.clear();
  }

  void _scheduleSpeakerOutputReapply() {
    _cancelSpeakerOutputReapply();
    for (final Duration delay in kVoiceCallKitSpeakerReapplyDelays) {
      _speakerReapplyTimers.add(
        Timer(delay, () {
          _scheduleSync(
            () => _applySpeakerOutputForCallKitAudioSession(
              reason: 'speaker reapply',
            ),
          );
        }),
      );
    }
  }

  void _scheduleAudioSessionRecovery() {
    _cancelAudioSessionRecovery();
    _audioSessionRecoveryTimer = Timer(
      kVoiceCallKitAudioSessionRecoveryDelay,
      () {
        _scheduleSync(_recoverCallKitAudioSessionIfNeeded);
      },
    );
  }

  Future<void> _recoverCallKitAudioSessionIfNeeded() async {
    if (!_sessions.hasActiveVoiceSession || _heldCallKitIds.isNotEmpty) {
      return;
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (!voice.isInVoice) {
      return;
    }
    await _enterCallKitAudioOwnership();
    try {
      await AudioManager.instance.setEngineAvailability(
        AudioEngineAvailability.defaultAvailability,
      );
      _ref
          .read(voiceCallKitEngineSuppressedProvider.notifier)
          .setSuppressed(suppressed: false);
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] audio session recovery setEngineAvailability failed: $error',
      );
    }
    await _applySpeakerOutputForCallKitAudioSession(
      reason: 'audio session recovery',
    );
  }

  Future<void> _enterCallKitAudioOwnership() async {
    if (_callKitOwnsAudioSession || _isAndroid) {
      return;
    }
    _callKitOwnsAudioSession = true;
    try {
      await AudioManager.instance.setAudioSessionManagementMode(
        AudioSessionManagementMode.externalCallSystem,
      );
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] enter external audio ownership failed: $error',
      );
    }
  }

  Future<void> _exitCallKitAudioOwnership() async {
    if (!shouldRestoreLiveKitAutomaticAudioSession(
      callKitOwnsAudio: _callKitOwnsAudioSession,
      hasCallKitSessions: !_sessions.isEmpty,
    )) {
      return;
    }
    _callKitOwnsAudioSession = false;
    final bool ownedByOtherAccount = _otherAccounts.any(
      (VoiceCallKitCoordinatorLogic logic) => logic._callKitOwnsAudioSession,
    );
    try {
      if (!ownedByOtherAccount) {
        await AudioManager.instance.setEngineAvailability(
          AudioEngineAvailability.defaultAvailability,
        );
      }
      if (_ref.mounted) {
        _ref
            .read(voiceCallKitEngineSuppressedProvider.notifier)
            .setSuppressed(suppressed: false);
      }
      if (ownedByOtherAccount) {
        return;
      }
      await AudioManager.instance.setAudioSessionManagementMode(
        AudioSessionManagementMode.automatic,
      );
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] restore automatic audio ownership failed: $error',
      );
    }
  }

  Future<void> _handleToggleAudioSession({required bool isActive}) async {
    if (isActive) {
      final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
        _ref.read(voiceSessionProvider),
      );
      if (!voice.isInVoice) {
        return;
      }
      _cancelAudioSessionRecovery();
      await _enterCallKitAudioOwnership();
      await _setEngineAvailabilityForCallKitAudioSession(isActive: true);
      await _applySpeakerOutputAndRetry(reason: 'audio session activate');
      return;
    }
    await _setEngineAvailabilityForCallKitAudioSession(
      isActive: !_callUsesAudioSession,
    );
    if (shouldScheduleCallKitAudioSessionRecovery(
      isAudioSessionActive: false,
      hasActiveVoiceSession: _sessions.hasActiveVoiceSession,
    )) {
      _scheduleAudioSessionRecovery();
      return;
    }
    await _exitCallKitAudioOwnership();
  }

  Future<void> _setEngineAvailabilityForCallKitAudioSession({
    required bool isActive,
  }) async {
    final bool enableEngine = shouldEnableLiveKitEngineForCallKitAudioSession(
      isAudioSessionActive: isActive,
    );
    try {
      await AudioManager.instance.setEngineAvailability(
        enableEngine
            ? AudioEngineAvailability.defaultAvailability
            : AudioEngineAvailability.none,
      );
      _ref
          .read(voiceCallKitEngineSuppressedProvider.notifier)
          .setSuppressed(suppressed: !enableEngine);
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] setEngineAvailability failed: $error');
      return;
    }
  }

  Future<bool> _shouldApplySpeakerOutput() async {
    if (!shouldApplySpeakerOutputWhileInVoice(
      hasActiveVoiceSession: _sessions.hasActiveVoiceSession,
      isInVoice: _voiceCallKitVoiceSnapshot(
        _ref.read(voiceSessionProvider),
      ).isInVoice,
    )) {
      return false;
    }
    if (await isExternalSystemVoiceCallActive()) {
      return false;
    }
    return true;
  }

  Future<void> _applySpeakerOutputAndRetry({required String reason}) async {
    if (!await _shouldApplySpeakerOutput()) {
      return;
    }
    await _applySpeakerOutputForCallKitAudioSession(reason: reason);
    if (!await _shouldApplySpeakerOutput()) {
      return;
    }
    _scheduleSpeakerOutputReapply();
  }

  Future<void> _applySpeakerOutputForCallKitAudioSession({
    required String reason,
  }) async {
    if (!await _shouldApplySpeakerOutput()) {
      return;
    }
    try {
      await _ref
          .read(voiceSettingsApplicatorProvider)
          .applySpeakerOutput(settings: _ref.read(voiceSettingsProvider));
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] $reason applySpeakerOutput failed: $error',
      );
    }
  }

  void _scheduleSync(Future<void> Function() work) {
    unawaited(_enqueueSync(work));
  }

  Future<void> _enqueueSync(Future<void> Function() work) {
    final Future<void> scheduled = _syncQueue.then((_) => work());
    _syncQueue = scheduled.catchError((Object error, StackTrace stackTrace) {
      talker.warning('[VoiceCallKit] sync failed: $error\n$stackTrace');
    });
    return scheduled;
  }

  Future<void> _ensureAndroidPermissions() async {
    if (!_isAndroid || _permissionsRequested) {
      return;
    }
    final bool inVoice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    ).isInVoice;
    _permissionsRequested = true;
    try {
      await FlutterCallkitIncoming.requestNotificationPermission(
        <String, dynamic>{
          'title': 'Notification permission',
          'rationaleMessagePermission':
              'Notification permission is required to show incoming calls.',
          'postNotificationMessageRequired':
              'Notification permission is required. Allow it in Settings.',
        },
      );
      final bool canUseFullScreen =
          await FlutterCallkitIncoming.canUseFullScreenIntent();
      if (!canUseFullScreen) {
        if (inVoice) {
          _permissionsRequested = false;
        } else {
          await FlutterCallkitIncoming.requestFullIntentPermission();
        }
      }
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] Android permission request failed: $error',
      );
    }
  }

  Future<void> _syncIncomingPresentation(
    List<String> pendingChannelIds, {
    VoiceCallKitVoiceSnapshot? activeVoice,
  }) async {
    final Set<String> pendingSet = pendingChannelIds.toSet();
    final List<String> staleIncomingRingChannelIds = <String>[];
    for (final MapEntry<String, String> entry in _sessions.channelEntries) {
      final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
        entry.value,
      );
      if (session == null) {
        continue;
      }
      if (pendingSet.contains(entry.key)) {
        _pendingRingsSeen.add(entry.key);
        continue;
      }
      if (!_pendingRingsSeen.contains(entry.key)) {
        continue;
      }
      if (shouldEndIncomingRingCallKitSession(
        session: session,
        pendingIncomingChannelIds: pendingSet,
        acceptInFlight: _acceptInFlight,
      )) {
        staleIncomingRingChannelIds.add(entry.key);
      }
    }
    for (final String channelId in staleIncomingRingChannelIds) {
      await _endCallKitForChannel(channelId);
    }

    final bool isForeground = _ref.read(appUiForegroundProvider);
    if (!isForeground && pendingChannelIds.isNotEmpty && _isIOS) {
      await _adoptNativeCallsForChannels(pendingSet);
    }
    if (!shouldPresentIncomingVoiceCallKit(
      isMobileCallKitPlatform: _isMobileCallKitPlatform,
      isForeground: isForeground,
      hasPendingIncoming: pendingChannelIds.isNotEmpty,
    )) {
      return;
    }
    final VoiceCallKitVoiceSnapshot voiceSnapshot =
        activeVoice ??
        _voiceCallKitVoiceSnapshot(_ref.read(voiceSessionProvider));
    for (final String channelId in pendingChannelIds) {
      if (shouldSuppressIncomingVoiceCallKitForChannel(
        channelId: channelId,
        activeVoice: voiceSnapshot,
      )) {
        continue;
      }
      if (_sessions.wasIncomingPresented(channelId)) {
        continue;
      }
      await _ensureAndroidPermissions();
      await _showIncomingCallKit(channelId: channelId);
      return;
    }
  }

  Future<void> _syncStaleCallKitSessions() async {
    if (_sessions.isEmpty) {
      return;
    }
    if (isWithinCallKitActiveCallsSettleWindow(
      gatewayReady: _ref.read(gatewayReadyProvider),
      readyAt: _gatewayReadyAt,
      now: DateTime.now(),
    )) {
      return;
    }
    final Map<String, CallState> activeCalls = _ref.read(
      activeCallsProvider(readAccountUserId(_ref)),
    );
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final String? liveVoiceChannelId = voice.isInVoice ? voice.channelId : null;
    final List<String> staleChannelIds = <String>[];
    for (final MapEntry<String, String> entry in _sessions.channelEntries) {
      final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
        entry.value,
      );
      if (session == null) {
        continue;
      }
      if (session.kind == VoiceCallKitSessionKind.incomingRing) {
        continue;
      }
      if (shouldEndCallKitSessionForActiveCallsChange(
        session: session,
        activeCallChannelIds: activeCalls.keys.toSet(),
        liveVoiceChannelId: liveVoiceChannelId,
        acceptInFlight: _acceptInFlight,
      )) {
        staleChannelIds.add(entry.key);
      }
    }
    for (final String channelId in staleChannelIds) {
      await _endCallKitForChannel(channelId);
    }
  }

  void _recordVoiceCallInProgress(
    VoiceCallKitVoiceSnapshot? previous,
    VoiceCallKitVoiceSnapshot next,
  ) {
    if (!next.isInVoice) {
      if (previous?.isInVoice ?? false) {
        unawaited(clearVoiceCallInProgress());
      }
      return;
    }
    if (didJoinVoiceCall(previous: previous, next: next)) {
      unawaited(markVoiceCallInProgress(next.channelId!));
    }
  }

  Future<void> _syncVoiceSession(
    VoiceCallKitVoiceSnapshot? previous,
    VoiceCallKitVoiceSnapshot next,
  ) async {
    final bool otherAccountTookOver = !next.isInVoice && _otherAccountInCall;
    if (_isAndroid && !otherAccountTookOver) {
      await syncAndroidVoiceTaskRemovedWatcher(active: next.isInVoice);
    }
    if (!next.isInVoice) {
      _mutedForHold = false;
      _heldCallKitIds.clear();
      _cancelSpeakerOutputReapply();
      if (!otherAccountTookOver) {
        ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();
      }
      if (previous?.isInVoice ?? false) {
        final String? leftChannelId = previous?.channelId;
        if (_sessions.hasIncomingRing && leftChannelId != null) {
          await _endCallKitForChannel(leftChannelId);
        } else {
          await _endAllCallKitSessions();
        }
      }
      return;
    }
    if (previous == null || !previous.isInVoice) {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
    }
    if (didJoinVoiceCall(previous: previous, next: next)) {
      final String? previousChannelId = previous?.channelId;
      if (previous != null &&
          previous.isInVoice &&
          previousChannelId != null &&
          previousChannelId != next.channelId) {
        await _endCallKitForChannel(previousChannelId);
      }
      if (shouldStartCallKitOnVoiceJoin(voice: next)) {
        await _startCallKitOnVoiceJoin(next);
        await _syncCallKitConnectedState(next);
      }
      return;
    }
    if (next.isConnected && previous?.isConnected != true) {
      await _ensureCallKitSessionForVoice(next);
      await _syncCallKitConnectedState(next);
    }
  }

  Future<void> _syncForegroundChange({required bool isForeground}) async {
    if (isForeground) {
      final VoiceCallKitVoiceSnapshot current = _voiceCallKitVoiceSnapshot(
        _ref.read(voiceSessionProvider),
      );
      final String? currentChannelId = current.channelId;
      if (shouldStartMissingCallKitOnForeground(
        isMobileCallKitPlatform: _isMobileCallKitPlatform,
        voice: current,
        hasSessionForChannel:
            currentChannelId != null &&
            _sessions.containsChannel(currentChannelId),
      )) {
        await _ensureCallKitSessionForVoice(current);
        await _syncCallKitConnectedState(current);
      }
      if (_sessions.hasIncomingRing) {
        return;
      }
      if (_isIOS && await _iosHasUnansweredCall()) {
        return;
      }
      final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
        _ref.read(voiceSessionProvider),
      );
      if (_isAnswering ||
          !shouldDismissCallKitOnForeground(
            isInVoice: voice.isInVoice,
            lifecycleState: WidgetsBinding.instance.lifecycleState,
          )) {
        return;
      }
      await _endAllCallKitSessions();
      return;
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (shouldMaintainBackgroundVoiceCallKit(
      isMobileCallKitPlatform: _isMobileCallKitPlatform,
      isForeground: false,
      isInVoice: voice.isInVoice,
    )) {
      await _ensureCallKitSessionForVoice(voice, allowBackgroundStart: true);
      await _syncCallKitConnectedState(voice);
    }
    final List<String> pending = _ref.read(
      pendingIncomingVoiceChannelIdsProvider,
    );
    await _syncIncomingPresentation(pending, activeVoice: voice);
  }

  void _publishIncomingHold() {
    _ref
        .read(callKitIncomingHoldProvider.notifier)
        .setActive(value: _sessions.hasIncomingRing);
  }

  Future<void> _attachNativeCalls() async {
    if (_isIOS) {
      try {
        await _iosVoipCallKit.invokeMethod<void>('listening');
      } on Object catch (error) {
        talker.warning('[VoiceCallKit] listening failed: $error');
      }
    }
    final String? interruptedChannelId = _isAndroid && !_otherAccountInCall
        ? await takeInterruptedVoiceCallChannelId()
        : null;
    _interruptedChannelIdPendingLeave = interruptedChannelId;
    await _adoptNativeCalls(interruptedChannelId: interruptedChannelId);
    if (interruptedChannelId != null && _ref.read(gatewayReadyProvider)) {
      _scheduleSync(_leaveInterruptedVoiceSessionIfNeeded);
    }
  }

  Future<List<CallKitParams>> _reportedCalls() async {
    if (_isIOS) {
      try {
        final Object? raw = await _iosVoipCallKit.invokeMethod<Object>(
          'currentCalls',
        );
        return callKitParamsFromNativeVoipCalls(raw);
      } on Object {
        return const <CallKitParams>[];
      }
    }
    try {
      return await FlutterCallkitIncoming.activeCalls();
    } on Object {
      return const <CallKitParams>[];
    }
  }

  Future<void> _adoptNativeCalls({
    required String? interruptedChannelId,
  }) async {
    final List<CallKitParams> calls = await _reportedCalls();
    for (final CallKitParams params in calls) {
      if (_isOtherAccountsActiveCall(params.id)) {
        continue;
      }
      if (_isAndroid &&
          isStaleNativeVoiceCallOnLaunch(
            extra: params.extra,
            channelId: _resolveChannelId(callKitId: params.id, params: params),
            interruptedChannelId: interruptedChannelId,
          )) {
        await _discardStaleNativeCall(params);
        continue;
      }
      if (_isIOS && isNativeActiveVoiceCallKitCall(params.extra)) {
        await _discardStaleNativeCall(params);
        continue;
      }
      final bool accepted = await _adoptCall(params);
      if (accepted) {
        _startAccept(params);
      }
    }
  }

  Future<void> _discardStaleNativeCall(CallKitParams params) async {
    talker.info(
      '[VoiceCallKit] ending call left over from an interrupted session '
      '(callKitId=${params.id})',
    );
    _handledAcceptIds.add(params.id);
    _handledEndIds.add(params.id);
    _markProgrammaticEnd(params.id);
    await _runProgrammaticCallKitEnd(() => _endNativeCall(params.id));
  }

  Future<void> _adoptNativeCallsForChannels(Set<String> channelIds) async {
    if (channelIds.isEmpty) {
      return;
    }
    final List<CallKitParams> calls = await _reportedCalls();
    for (final CallKitParams params in calls) {
      final String? channelId = _resolveChannelId(
        callKitId: params.id,
        params: params,
      );
      if (channelId == null ||
          !channelIds.contains(channelId) ||
          isNativeActiveVoiceCallKitCall(params.extra)) {
        continue;
      }
      if (params.isAccepted) {
        _startAccept(params);
        continue;
      }
      if (_sessions.containsChannel(channelId)) {
        continue;
      }
      await _adoptCall(params);
    }
  }

  Future<bool> _adoptCall(CallKitParams params) async {
    final String? channelId = _resolveChannelId(
      callKitId: params.id,
      params: params,
    );
    if (channelId == null) {
      return false;
    }
    if (params.isAccepted &&
        shouldDismissCallKitOnForeground(
          isInVoice: false,
          lifecycleState: WidgetsBinding.instance.lifecycleState,
        )) {
      return true;
    }
    final String? targetUserId = _callKitExtra(
      params,
      kVoiceCallKitExtraTargetUserId,
    );
    final String? guildId = _callKitExtra(params, kVoiceCallKitExtraGuildId);
    final String? messageId = _callKitExtra(
      params,
      kVoiceCallKitExtraMessageId,
    );
    final bool isOwnRing =
        !params.isAccepted &&
        !incomingRingBelongsToOtherAccount(
          ringTargetUserId: targetUserId,
          activeUserId: _ref.read(currentUserIdProvider),
        );
    if (isOwnRing && _isInVoiceOn(channelId)) {
      _scheduleSync(
        () => _endRingForJoinedChannel(params.id, channelId: channelId),
      );
      return false;
    }
    _sessions
      ..registerSession(
        channelId: channelId,
        callKitId: params.id,
        messageId: messageId,
        kind: VoiceCallKitSessionKind.incomingRing,
        targetUserId: targetUserId,
        guildId: guildId,
      )
      ..markIncomingPresented(channelId);
    _publishIncomingHold();
    if (isOwnRing && _isPendingOnGateway(channelId, messageId: messageId)) {
      _pendingRingsSeen.add(channelId);
    }
    await nudgeGatewayReconnect(
      _ref.read(gatewayConnectionProvider),
      probeTimeout: kGatewayLivenessTimeout,
    );
    if (!_ref.mounted) {
      return false;
    }
    if (isOwnRing &&
        !_pendingRingsSeen.contains(channelId) &&
        _ref.read(gatewayReadyProvider)) {
      _scheduleRingSweepAfterReady();
    }
    if (!params.isAccepted &&
        !_isIOS &&
        _ref.read(appUiForegroundProvider) &&
        incomingRingBelongsToOtherAccount(
          ringTargetUserId: targetUserId,
          activeUserId: _ref.read(currentUserIdProvider),
        )) {
      unawaited(
        _presentForeignIncomingSheet(
          channelId: channelId,
          callKitId: params.id,
          targetUserId: targetUserId!,
          guildId: guildId,
          callerName: params.nameCaller ?? '',
          avatarUrl: params.avatar,
        ),
      );
    }
    return params.isAccepted;
  }

  bool _isPendingOnGateway(String channelId, {required String? messageId}) {
    if (!_ref.read(gatewayReadyProvider) ||
        !_ref
            .read(pendingIncomingVoiceChannelIdsProvider)
            .contains(channelId)) {
      return false;
    }
    final String? pendingMessageId = _ref
        .read(activeCallsProvider(readAccountUserId(_ref)))[channelId]
        ?.messageId;
    return messageId == null ||
        pendingMessageId == null ||
        messageId == pendingMessageId;
  }

  Future<void> _endRingForJoinedChannel(
    String callKitId, {
    required String channelId,
  }) async {
    if (!_isInVoiceOn(channelId) ||
        _acceptInFlight.contains(callKitId) ||
        _acceptInFlight.contains(channelId) ||
        _foreignJoinChannels.contains(channelId)) {
      return;
    }
    final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
      callKitId,
    );
    if (session?.kind == VoiceCallKitSessionKind.activeVoice) {
      return;
    }
    if (session != null) {
      await _endCallKitSession(callKitId, channelId: channelId);
      return;
    }
    _markProgrammaticEnd(callKitId);
    await _runProgrammaticCallKitEnd(() => _endNativeCall(callKitId));
  }

  Future<void> _endRingsMissingFromGateway() async {
    if (!_ref.read(gatewayReadyProvider)) {
      return;
    }
    final List<String> stale = _sessions.incomingRingChannelIdsAbsentFrom(
      _ref.read(pendingIncomingVoiceChannelIdsProvider).toSet(),
    );
    if (stale.isNotEmpty &&
        _ref.read(gatewayConnectionProvider).state != GatewayState.connected) {
      _scheduleRingSweepAfterReady();
      return;
    }
    final String? activeUserId = _ref.read(currentUserIdProvider);
    final String? pendingChannelId = _ref
        .read(pendingForeignCallJoinProvider)
        ?.channelId;
    for (final String channelId in stale) {
      final String? callKitId = _sessions.callKitIdForChannel(channelId);
      if (_acceptInFlight.contains(channelId) ||
          _acceptInFlight.contains(callKitId) ||
          _foreignJoinChannels.contains(channelId) ||
          channelId == pendingChannelId) {
        continue;
      }
      final VoiceCallKitSession? session = callKitId == null
          ? null
          : _sessions.sessionForCallKitId(callKitId);
      if (incomingRingBelongsToOtherAccount(
        ringTargetUserId: session?.targetUserId,
        activeUserId: activeUserId,
      )) {
        continue;
      }
      await _endCallKitForChannel(channelId);
    }
    _publishIncomingHold();
  }

  Future<void> _showIncomingCallKit({required String channelId}) async {
    if (_isIOS) {
      return;
    }
    if (_sessions.containsChannel(channelId)) {
      _sessions.markIncomingPresented(channelId);
      return;
    }
    final CallState? callState = _ref.read(
      activeCallsProvider(readAccountUserId(_ref)),
    )[channelId];
    final String? messageId = callState?.messageId;
    final String callKitId = _sessions.registerSession(
      channelId: channelId,
      callKitId: messageId == null || messageId.isEmpty
          ? null
          : callKitIdForMessageId(messageId),
      messageId: messageId,
      kind: VoiceCallKitSessionKind.incomingRing,
    );
    final CallKitParams params = buildVoiceCallKitParams(
      ref: _ref,
      callKitId: callKitId,
      channelId: channelId,
      l10n: _resolveLocalizations(),
      messageId: callState?.messageId,
    );
    _forgetHandledRing(callKitId);
    try {
      await FlutterCallkitIncoming.showCallkitIncoming(params);
      _sessions.markIncomingPresented(channelId);
      _pendingRingsSeen.add(channelId);
      _publishIncomingHold();
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] showCallkitIncoming failed: $error');
      _sessions.unregisterSession(callKitId, channelId: channelId);
    }
  }

  Future<void> _ensureCallKitSessionForVoice(
    VoiceCallKitVoiceSnapshot voice, {
    bool allowBackgroundStart = false,
  }) async {
    final String? channelId = voice.channelId;
    if (channelId == null || _sessions.containsChannel(channelId)) {
      return;
    }
    await _startCallKitOnVoiceJoin(
      voice,
      allowBackgroundStart: allowBackgroundStart,
    );
  }

  Future<void> _startCallKitOnVoiceJoin(
    VoiceCallKitVoiceSnapshot voice, {
    bool allowBackgroundStart = false,
  }) async {
    if (!_isMobileCallKitPlatform) {
      return;
    }
    final String? channelId = voice.channelId;
    if (channelId == null) {
      return;
    }
    if (_sessions.containsChannel(channelId)) {
      await _syncCallKitConnectedState(voice);
      return;
    }
    if (_isIOS) {
      if (!voice.isConnected) {
        return;
      }
      final bool started =
          kVoiceCallKitReportIosVoiceJoins &&
          await _startIosOutgoingCall(voice, channelId);
      if (!started) {
        await _holdIosVoipCall();
      }
      return;
    }
    if (!allowBackgroundStart &&
        shouldDeferMobileCallKitStartCall(
          isMobileCallKitPlatform: _isMobileCallKitPlatform,
          lifecycleState: WidgetsBinding.instance.lifecycleState,
        )) {
      talker.info(
        '[VoiceCallKit] deferring startCall until app is backgrounded in voice',
      );
      return;
    }
    await _ensureAndroidPermissions();
    await _enterCallKitAudioOwnership();
    final CallState? callState = _ref.read(
      activeCallsProvider(readAccountUserId(_ref)),
    )[channelId];
    final String callKitId = _sessions.registerSession(
      channelId: channelId,
      messageId: callState?.messageId,
      connectionId: voice.activeConnectionId,
      kind: VoiceCallKitSessionKind.activeVoice,
    );
    final CallKitParams params = buildVoiceCallKitParams(
      ref: _ref,
      callKitId: callKitId,
      channelId: channelId,
      l10n: _resolveLocalizations(),
      messageId: callState?.messageId,
      guildId: _ref.read(voiceSessionProvider).guildId,
      forActiveVoice: true,
    );
    try {
      await FlutterCallkitIncoming.startCall(params);
      _armSuppressUserCallKitEndEvents();
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] startCall on voice join failed: $error');
      _sessions.unregisterSession(callKitId, channelId: channelId);
      await _exitCallKitAudioOwnership();
      return;
    }
    await _applySpeakerOutputAndRetry(reason: 'startCall');
    if (voice.isConnected) {
      await _markCallConnected(callKitId);
    }
  }

  Future<bool> _startIosOutgoingCall(
    VoiceCallKitVoiceSnapshot voice,
    String channelId,
  ) async {
    final CallState? callState = _ref.read(
      activeCallsProvider(readAccountUserId(_ref)),
    )[channelId];
    final String? guildId = _ref.read(voiceSessionProvider).guildId;
    final String callKitId = _sessions.registerSession(
      channelId: channelId,
      messageId: callState?.messageId,
      connectionId: voice.activeConnectionId,
      kind: VoiceCallKitSessionKind.activeVoice,
      guildId: guildId,
    );
    final CallKitParams params = buildVoiceCallKitParams(
      ref: _ref,
      callKitId: callKitId,
      channelId: channelId,
      l10n: _resolveLocalizations(),
      messageId: callState?.messageId,
      guildId: guildId,
      forActiveVoice: true,
    );
    bool started = false;
    try {
      started =
          await _iosVoipCallKit
              .invokeMethod<bool>('startOutgoing', <String, Object>{
                'id': callKitId,
                'name': params.nameCaller ?? '',
                'handle': params.handle ?? channelId,
                'channelId': channelId,
                'messageId': ?callState?.messageId,
                'guildId': ?guildId,
              }) ??
          false;
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] start ios outgoing call failed: $error');
    }
    if (!started) {
      _sessions.unregisterSession(callKitId, channelId: channelId);
      return false;
    }
    _armSuppressUserCallKitEndEvents();
    if (voice.isConnected) {
      await _markCallConnected(callKitId);
    }
    return true;
  }

  Future<void> _syncCallKitConnectedState(
    VoiceCallKitVoiceSnapshot voice,
  ) async {
    final String? channelId = voice.channelId;
    if (channelId == null) {
      return;
    }
    final String? callKitId = _sessions.callKitIdForChannel(channelId);
    if (callKitId == null) {
      return;
    }
    _sessions.promoteSessionToActiveVoice(
      callKitId: callKitId,
      channelId: channelId,
      voice: voice,
    );
    if (voice.isConnected) {
      await _markCallConnected(callKitId);
    }
  }

  Future<bool> _iosHasUnansweredCall() async {
    try {
      return await _iosVoipCallKit.invokeMethod<bool>('hasUnanswered') ?? false;
    } on Object {
      return false;
    }
  }

  Future<void> _holdIosVoipCall([String? callKitId]) async {
    if (!_isIOS) {
      return;
    }
    try {
      await _iosVoipCallKit.invokeMethod<void>(
        'hold',
        callKitId == null ? null : <String, Object>{'id': callKitId},
      );
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] hold ios call failed: $error');
    }
  }

  Future<void> _acknowledgeIosAccept() async {
    if (!_isIOS) {
      return;
    }
    try {
      await _iosVoipCallKit.invokeMethod<void>('acceptAck');
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] accept ack failed: $error');
    }
  }

  Future<void> _setIosCallMuted(String callKitId, {required bool muted}) async {
    try {
      await _iosVoipCallKit.invokeMethod<void>('mute', <String, Object>{
        'id': callKitId,
        'muted': muted,
      });
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] sync mute to CallKit failed: $error');
    }
  }

  Future<void> _endIosVoipCall([String? callKitId]) async {
    if (!_isIOS) {
      return;
    }
    try {
      if (callKitId == null) {
        await _iosVoipCallKit.invokeMethod<void>('endAll');
      } else {
        await _iosVoipCallKit.invokeMethod<void>('end', <String, Object>{
          'id': callKitId,
        });
      }
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] end ios call failed: $error');
    }
  }

  Future<void> _markCallConnected(String callKitId) async {
    if (_isIOS) {
      await _holdIosVoipCall(callKitId);
      return;
    }
    if (_sessions.isCallKitConnected(callKitId)) {
      return;
    }
    try {
      await FlutterCallkitIncoming.setCallConnected(callKitId);
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] setCallConnected failed: $error');
      return;
    }
    if (!await ensureAndroidTelecomCallActive(callKitId)) {
      return;
    }
    _sessions.markCallKitConnected(callKitId);
  }

  bool _shouldIgnoreUserCallKitEndEvent({
    required String callKitId,
    required String? channelId,
    required VoiceCallKitVoiceSnapshot voice,
    required bool isDecline,
  }) {
    final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
      callKitId,
    );
    final bool isLiveVoiceCall =
        session?.kind == VoiceCallKitSessionKind.activeVoice ||
        (channelId != null &&
            shouldLeaveVoiceFromCallKitEnd(
              voice: voice,
              channelId: channelId,
              isDecline: isDecline,
              sessionKind: session?.kind,
            ));
    final DateTime now = DateTime.now();
    _pruneProgrammaticEnds(now);
    return shouldIgnoreCallKitUserEndEvent(
      isEndingProgrammatically: _isEndingProgrammatically,
      isProgrammaticEnd: isProgrammaticCallKitEndEvent(
        endedAt: _programmaticEndAt[callKitId],
        endAllUntil: _programmaticEndAllUntil,
        isTrackedSession: session != null,
        now: now,
      ),
      suppressUntil: _suppressUserEndHandlingUntil,
      now: now,
      isLiveVoiceCall: isLiveVoiceCall,
    );
  }

  void _armSuppressUserCallKitEndEvents() {
    _suppressUserEndHandlingUntil = DateTime.now().add(
      const Duration(seconds: 2),
    );
  }

  void _pruneProgrammaticEnds(DateTime now) {
    _programmaticEndAt.removeWhere(
      (String _, DateTime endedAt) =>
          !isRecentProgrammaticCallKitEnd(endedAt: endedAt, now: now),
    );
  }

  void _markProgrammaticEnd(String callKitId) {
    final DateTime now = DateTime.now();
    _pruneProgrammaticEnds(now);
    _programmaticEndAt[callKitId] = now;
  }

  void _markProgrammaticEndAll() {
    for (final String callKitId in _sessions.callKitIds) {
      _markProgrammaticEnd(callKitId);
    }
    _programmaticEndAllUntil = DateTime.now().add(
      kVoiceCallKitProgrammaticEndAllWindow,
    );
  }

  Future<void> _runProgrammaticCallKitEnd(
    Future<void> Function() action,
  ) async {
    _isEndingProgrammatically = true;
    try {
      await action();
    } finally {
      _isEndingProgrammatically = false;
      _armSuppressUserCallKitEndEvents();
    }
  }

  Future<void> _endCallKitForChannel(String channelId) async {
    final String? callKitId = _sessions.callKitIdForChannel(channelId);
    if (callKitId == null) {
      _sessions.clearPresentedIncoming(channelId);
      return;
    }
    await _endCallKitSession(callKitId, channelId: channelId);
  }

  Future<void> _endCallKitSession(
    String callKitId, {
    required String channelId,
  }) async {
    final VoiceCallKitSession? ended = _sessions.sessionForCallKitId(callKitId);
    final bool endedWasAccepted =
        ended?.kind == VoiceCallKitSessionKind.activeVoice ||
        _sessions.isCallKitConnected(callKitId);
    _markProgrammaticEnd(callKitId);
    await _runProgrammaticCallKitEnd(() async {
      await _endNativeCall(callKitId);
      _sessions.unregisterSession(callKitId, channelId: channelId);
      _pendingRingsSeen.remove(channelId);
    });
    _heldCallKitIds.remove(callKitId);
    _publishIncomingHold();
    await _exitCallKitAudioOwnership();
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final String? liveVoiceChannelId = voice.isInVoice ? voice.channelId : null;
    final String? liveCallKitId = liveVoiceChannelId == null
        ? null
        : _sessions.callKitIdForChannel(liveVoiceChannelId);
    if (shouldReassertAndroidForegroundCall(
      isAndroid: _isAndroid,
      endedChannelId: channelId,
      endedWasAccepted: endedWasAccepted,
      liveVoiceChannelId: liveVoiceChannelId,
      hasLiveVoiceSession:
          liveCallKitId != null &&
          _sessions.sessionForCallKitId(liveCallKitId)?.kind ==
              VoiceCallKitSessionKind.activeVoice,
    )) {
      _scheduleAndroidForegroundCallReassert();
    }
  }

  void _scheduleAndroidForegroundCallReassert() {
    _foregroundServiceReassertTimer?.cancel();
    _foregroundServiceReassertTimer = Timer(
      kVoiceCallKitForegroundServiceReassertDelay,
      () {
        _foregroundServiceReassertTimer = null;
        _scheduleSync(_reassertAndroidForegroundCall);
      },
    );
  }

  Future<void> _reassertAndroidForegroundCall() async {
    if (!_isAndroid) {
      return;
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final String? channelId = voice.channelId;
    if (!voice.isInVoice || channelId == null) {
      return;
    }
    final String? callKitId = _sessions.callKitIdForChannel(channelId);
    if (callKitId == null) {
      return;
    }
    final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
      callKitId,
    );
    if (session == null ||
        session.kind != VoiceCallKitSessionKind.activeVoice) {
      return;
    }
    final CallKitParams params = buildVoiceCallKitParams(
      ref: _ref,
      callKitId: callKitId,
      channelId: channelId,
      l10n: _resolveLocalizations(),
      messageId: session.messageId,
      guildId: session.guildId ?? _ref.read(voiceSessionProvider).guildId,
      forActiveVoice: true,
    );
    _sessions.clearCallKitConnected(callKitId);
    try {
      await FlutterCallkitIncoming.startCall(params);
      _armSuppressUserCallKitEndEvents();
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] reassert foreground call failed: $error');
      return;
    }
    if (voice.isConnected) {
      await _markCallConnected(callKitId);
    }
  }

  Future<void> _handleAppTaskRemoved() async {
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (!shouldHandleAndroidAppTaskRemoved(
      isInVoice: voice.isInVoice,
      hasTrackedCallKitSessions: !_sessions.isEmpty,
    )) {
      return;
    }
    talker.info('[VoiceCallKit] app task removed, tearing down voice');
    _markProgrammaticEndAll();
    await _runProgrammaticCallKitEnd(() async {
      if (shouldLeaveVoiceOnAndroidTaskRemoved(isInVoice: voice.isInVoice)) {
        try {
          await _ref
              .read(voiceSessionProvider.notifier)
              .leaveVoice(endCall: false);
        } on Object catch (error) {
          talker.warning('[VoiceCallKit] leaveVoice on task removed: $error');
        }
      }
      await clearVoiceCallInProgress();
      if (!_isIOS) {
        await _endAllAndroidCalls();
      }
      _sessions.clearAll();
      _pendingRingsSeen.clear();
    });
    await _exitCallKitAudioOwnership();
  }

  Future<void> _leaveInterruptedVoiceSessionIfNeeded() async {
    final String? interruptedChannelId = _interruptedChannelIdPendingLeave;
    if (interruptedChannelId == null) {
      return;
    }
    if (!_ref.read(gatewayReadyProvider)) {
      return;
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final bool selfInChannelOnServer = selfVoiceStateInChannel(
      voiceStates: _ref
          .read(voiceStatesMapProvider(readAccountUserId(_ref)))
          .values,
      currentUserId: _ref.read(currentUserIdProvider),
      channelId: interruptedChannelId,
    );
    if (!shouldLeaveVoiceForInterruptedSession(
      interruptedChannelId: interruptedChannelId,
      voice: voice,
      selfInChannelOnServer: selfInChannelOnServer,
    )) {
      if (!voice.isInVoice && !selfInChannelOnServer) {
        _interruptedChannelIdPendingLeave = null;
      }
      return;
    }
    talker.info(
      '[VoiceCallKit] leaving interrupted voice session '
      '(channelId=$interruptedChannelId)',
    );
    final bool left = await _ref
        .read(voiceSessionProvider.notifier)
        .leaveInterruptedGatewayVoice(interruptedChannelId);
    if (!left) {
      return;
    }
    _interruptedChannelIdPendingLeave = null;
    try {
      await _endAllCallKitSessions();
    } on Object catch (error) {
      talker.warning(
        '[VoiceCallKit] end CallKit after interrupted session: $error',
      );
    }
  }

  Future<void> _endAllCallKitSessions() async {
    final bool keepsOtherCalls = _otherAccountHasCalls;
    final bool endsActiveCall = _sessions.hasActiveVoiceSession;
    if (_isIOS && !keepsOtherCalls) {
      await _endIosVoipCall();
    }
    if (!_sessions.isEmpty) {
      _markProgrammaticEndAll();
      await _runProgrammaticCallKitEnd(() async {
        if (keepsOtherCalls) {
          for (final String callKitId in _sessions.callKitIds) {
            await _endNativeCall(callKitId);
          }
        } else if (!_isIOS) {
          await _endAllAndroidCalls();
        }
        _sessions.clearAll();
        _pendingRingsSeen.clear();
      });
      _heldCallKitIds.clear();
      _mutedForHold = false;
    }
    await _exitCallKitAudioOwnership();
    if (_isAndroid && keepsOtherCalls && endsActiveCall) {
      for (final VoiceCallKitCoordinatorLogic logic in _otherAccounts) {
        logic._scheduleAndroidForegroundCallReassert();
      }
    }
  }

  Future<void> _endAllAndroidCalls() async {
    try {
      await FlutterCallkitIncoming.endAllCalls();
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] endAllCalls failed: $error');
    }
  }

  Future<void> _endNativeCall(String callKitId) async {
    try {
      if (_isIOS) {
        await _endIosVoipCall(callKitId);
      } else {
        await FlutterCallkitIncoming.endCall(callKitId);
      }
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] endCall failed: $error');
    }
  }

  FluxerLocalizations _resolveLocalizations() {
    return _ref.read(appLocalizationsProvider);
  }

  String? _resolveChannelId({
    required String callKitId,
    CallKitParams? params,
  }) {
    final String? fromExtra = resolveChannelIdFromCallKitExtra(params?.extra);
    if (fromExtra != null) {
      return fromExtra;
    }
    return _sessions.sessionForCallKitId(callKitId)?.channelId;
  }

  Future<void> _handleCallEvent(CallEvent? event) async {
    if (event == null || !_handlesEvent(event)) {
      return;
    }
    switch (event) {
      case CallEventActionCallAccept(:final callKitParams):
        _startAccept(callKitParams);
      case CallEventActionCallDecline(:final callKitParams):
        await _enqueueSync(
          () => _handleUserEndedCallKitCall(callKitParams, isDecline: true),
        );
      case CallEventActionCallEnded(:final callKitParams):
        await _enqueueSync(() => _handleUserEndedCallKitCall(callKitParams));
      case CallEventActionCallTimeout(:final id):
        await _enqueueSync(() => _handleTimeout(id));
      case CallEventActionCallToggleMute(:final id, :final isMuted):
        _scheduleSync(() => _handleToggleMute(id, isMuted: isMuted));
      case CallEventActionCallToggleAudioSession(:final isActive):
        _scheduleSync(() => _handleToggleAudioSession(isActive: isActive));
      case CallEventActionDidUpdateDevicePushTokenVoip():
        if (_isIOS) {
          unawaited(
            _ref.read(apnsVoipMobileDeviceRegistrationProvider.notifier).sync(),
          );
        }
      case CallEventActionCallIncoming(:final callKitParams):
        if (!callKitParams.isAccepted) {
          _forgetHandledRing(callKitParams.id);
          _scheduleSync(
            () async => _programmaticEndAt.remove(callKitParams.id),
          );
        }
        await _adoptCall(callKitParams);
      case CallEventActionCallToggleHold(:final id, :final isOnHold):
        _scheduleSync(() => _handleToggleHold(id, isOnHold: isOnHold));
      case CallEventActionCallCustom(:final body):
        if (body[kVoiceCallKitCustomEventKind] ==
            kVoiceCallKitProviderResetEvent) {
          _scheduleSync(_handleProviderReset);
        }
      case CallEventActionCallCallback():
      case CallEventActionCallToggleDmtf():
      case CallEventActionCallToggleGroup():
        break;
      case CallEventActionCallStart(:final callKitParams):
        await _handleCallStart(callKitParams);
      case CallEventActionCallConnected(:final id):
        await _handleCallConnectedById(id);
    }
  }

  void _forgetHandledRing(String callKitId) {
    if (_acceptInFlight.contains(callKitId) ||
        _sessions.sessionForCallKitId(callKitId)?.kind ==
            VoiceCallKitSessionKind.activeVoice) {
      return;
    }
    _handledAcceptIds.remove(callKitId);
    _handledEndIds.remove(callKitId);
  }

  String? _callKitIdOf(CallEvent event) => switch (event) {
    CallEventActionCallAccept(:final callKitParams) ||
    CallEventActionCallDecline(:final callKitParams) ||
    CallEventActionCallEnded(:final callKitParams) ||
    CallEventActionCallIncoming(:final callKitParams) ||
    CallEventActionCallStart(:final callKitParams) => callKitParams.id,
    CallEventActionCallTimeout(:final id) ||
    CallEventActionCallToggleMute(:final id) ||
    CallEventActionCallToggleHold(:final id) ||
    CallEventActionCallConnected(:final id) => id,
    _ => null,
  };

  Future<void> _handleCallStart(CallKitParams params) async {
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final String? channelId = _resolveChannelId(
      callKitId: params.id,
      params: params,
    );
    if (channelId == null ||
        voice.channelId != channelId ||
        !voice.isConnected) {
      return;
    }
    await _markCallConnected(params.id);
    await _applySpeakerOutputAndRetry(reason: 'call start');
  }

  Future<void> _handleCallConnectedById(String callKitId) async {
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    final String? channelId = _resolveChannelId(callKitId: callKitId);
    if (channelId == null ||
        voice.channelId != channelId ||
        !voice.isConnected) {
      return;
    }
    await _markCallConnected(callKitId);
  }

  String? _callKitExtra(CallKitParams? params, String key) {
    final Object? value = params?.extra?[key];
    if (value is! String || value.isEmpty) {
      return null;
    }
    return value;
  }

  String? _ringTargetUserId(CallKitParams params) {
    final String? fromExtra = _callKitExtra(
      params,
      kVoiceCallKitExtraTargetUserId,
    );
    if (fromExtra != null) {
      return fromExtra;
    }
    return _sessions.sessionForCallKitId(params.id)?.targetUserId;
  }

  Future<void> _queueForeignCallJoin({
    required String channelId,
    required String callKitId,
    required String targetUserId,
    String? guildId,
  }) async {
    try {
      await _ref
          .read(accountManagerProvider.notifier)
          .switchToAccount(targetUserId);
      _sessions.unregisterSession(callKitId, channelId: channelId);
      _accounts
          ?.sessionFor(targetUserId)
          ?.container
          .read(pendingForeignCallJoinProvider.notifier)
          .queue(
            PendingForeignCallJoin(
              accountUserId: targetUserId,
              channelId: channelId,
              callKitId: callKitId,
              guildId: guildId,
            ),
          );
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] account switch for call failed: $error');
      await _endCallKitSession(callKitId, channelId: channelId);
    }
  }

  Future<void> _flushForeignCallJoin() async {
    final PendingForeignCallJoin? pending = _ref.read(
      pendingForeignCallJoinProvider,
    );
    if (pending == null ||
        _ref.read(currentUserIdProvider) != pending.accountUserId ||
        !_ref.read(gatewayReadyProvider)) {
      return;
    }
    final PendingForeignCallJoin? taken = _ref
        .read(pendingForeignCallJoinProvider.notifier)
        .take();
    if (taken == null) {
      return;
    }
    if (_ref.read(currentUserIdProvider) != taken.accountUserId ||
        !_ref.read(gatewayReadyProvider)) {
      _ref.read(pendingForeignCallJoinProvider.notifier).queue(taken);
      return;
    }
    _foreignJoinChannels.add(taken.channelId);
    unawaited(_completeForeignCallJoin(taken));
  }

  Future<void> _completeForeignCallJoin(PendingForeignCallJoin pending) async {
    try {
      await _enterCallKitAudioOwnership();
      await executeAcceptIncomingVoiceCallFromCallKit(
        _ref,
        pending.channelId,
        guildId: pending.guildId,
      );
      final VoiceSessionState joined = _ref.read(voiceSessionProvider);
      final bool joining =
          joined.channelId == pending.channelId &&
          (joined.isConnecting || joined.isConnected);
      if (!joining) {
        await _endCallKitSession(
          pending.callKitId,
          channelId: pending.channelId,
        );
        return;
      }
      unawaited(_openJoinedCall(pending.channelId));
      final bool connected = await _waitUntilVoiceConnected(pending.channelId);
      if (!connected) {
        return;
      }
      await _finishAnsweredJoin(
        callKitId: pending.callKitId,
        channelId: pending.channelId,
        targetUserId: pending.accountUserId,
        guildId: pending.guildId,
      );
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] foreign call join failed: $error');
    } finally {
      _foreignJoinChannels.remove(pending.channelId);
    }
  }

  Future<void> _finishAnsweredJoin({
    required String callKitId,
    required String channelId,
    String? messageId,
    String? targetUserId,
    String? guildId,
  }) async {
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (_sessions.sessionForCallKitId(callKitId) == null) {
      _sessions.registerExistingSession(
        VoiceCallKitSession(
          callKitId: callKitId,
          channelId: channelId,
          kind: VoiceCallKitSessionKind.activeVoice,
          messageId: messageId,
          connectionId: voice.activeConnectionId,
          targetUserId: targetUserId,
          guildId: guildId,
        ),
      );
    } else {
      _sessions.promoteSessionToActiveVoice(
        callKitId: callKitId,
        channelId: channelId,
        voice: voice,
      );
    }
    await _markCallConnected(callKitId);
    await _applySpeakerOutputAndRetry(reason: 'call accept');
  }

  void _dismissForeignSheet(String channelId) {
    _foreignSheets.remove(channelId)?.complete();
  }

  Future<void> _presentForeignIncomingSheet({
    required String channelId,
    required String callKitId,
    required String targetUserId,
    required String callerName,
    String? guildId,
    String? avatarUrl,
  }) async {
    if (_foreignSheets.containsKey(channelId)) {
      return;
    }
    final Completer<void> dismissal = Completer<void>();
    _foreignSheets[channelId] = dismissal;
    try {
      BuildContext? ctx = rootNavigatorKey.currentContext;
      if (ctx == null || !ctx.mounted) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
        ctx = rootNavigatorKey.currentContext;
      }
      if (ctx == null ||
          !ctx.mounted ||
          !_sessions.containsChannel(channelId)) {
        return;
      }
      final String? result = resolveIncomingVoiceSheetResult(
        await showForeignIncomingVoiceCallSheet(
          ctx,
          callerName: callerName,
          avatarUrl: avatarUrl,
          remoteDismiss: dismissal.future,
        ),
        stillRinging: true,
      );
      if (dismissal.isCompleted) {
        return;
      }
      if (result == kIncomingVoiceResultAccept) {
        if (_acceptInFlight.contains(callKitId) ||
            _acceptInFlight.contains(channelId)) {
          return;
        }
        _acceptInFlight
          ..add(callKitId)
          ..add(channelId);
        try {
          await _queueForeignCallJoin(
            channelId: channelId,
            callKitId: callKitId,
            targetUserId: targetUserId,
            guildId: guildId,
          );
        } finally {
          _acceptInFlight
            ..remove(callKitId)
            ..remove(channelId);
        }
        return;
      }
      if (result == kIncomingVoiceResultReject ||
          result == kIncomingVoiceResultIgnore) {
        await stopForeignAccountCallRing(
          userId: targetUserId,
          channelId: channelId,
          stop: result == kIncomingVoiceResultIgnore
              ? ForeignCallRingStop.ignore
              : ForeignCallRingStop.decline,
        );
        await _endCallKitSession(callKitId, channelId: channelId);
      }
    } finally {
      if (identical(_foreignSheets[channelId], dismissal)) {
        _foreignSheets.remove(channelId);
      }
    }
  }

  void _startAccept(CallKitParams params) {
    unawaited(
      _handleAccept(params).catchError((Object error, StackTrace stackTrace) {
        talker.warning('[VoiceCallKit] accept failed: $error\n$stackTrace');
      }),
    );
  }

  Future<void> _handleAccept(CallKitParams params) async {
    if (_handledAcceptIds.contains(params.id) ||
        !_acceptInFlight.add(params.id)) {
      return;
    }
    String? channelId;
    _ref.read(callKitIncomingHoldProvider.notifier).setActive(value: true);
    try {
      await _acknowledgeIosAccept();
      final CallKitParams resolved = await _paramsWithChannel(params);
      channelId = _resolveChannelId(callKitId: resolved.id, params: resolved);
      if (channelId == null) {
        return;
      }
      _handledAcceptIds.add(params.id);
      _acceptInFlight.add(channelId);
      final String? targetUserId = _callKitExtra(
        resolved,
        kVoiceCallKitExtraTargetUserId,
      );
      final String? guildId = _callKitExtra(
        resolved,
        kVoiceCallKitExtraGuildId,
      );
      final String sessionId = _sessions.registerSession(
        channelId: channelId,
        callKitId: resolved.id,
        messageId: _callKitExtra(resolved, kVoiceCallKitExtraMessageId),
        kind: VoiceCallKitSessionKind.incomingRing,
        targetUserId: targetUserId,
        guildId: guildId,
      );
      if (incomingRingBelongsToOtherAccount(
        ringTargetUserId: targetUserId,
        activeUserId: _ref.read(currentUserIdProvider),
      )) {
        await _queueForeignCallJoin(
          channelId: channelId,
          callKitId: resolved.id,
          targetUserId: targetUserId!,
          guildId: guildId,
        );
        return;
      }
      _sessions.promoteSessionToActiveVoice(
        callKitId: sessionId,
        channelId: channelId,
        voice: _voiceCallKitVoiceSnapshot(_ref.read(voiceSessionProvider)),
      );
      _publishIncomingHold();
      await _enterCallKitAudioOwnership();
      final bool ready = await waitUntilGatewayReadyForCall(_ref);
      if (!_sessions.containsChannel(channelId)) {
        return;
      }
      if (!ready) {
        await _endCallKitSession(resolved.id, channelId: channelId);
        return;
      }
      await executeAcceptIncomingVoiceCallFromCallKit(_ref, channelId);
      final VoiceSessionState joined = _ref.read(voiceSessionProvider);
      final bool joining =
          joined.channelId == channelId &&
          (joined.isConnecting || joined.isConnected);
      if (!joining) {
        await _endCallKitSession(resolved.id, channelId: channelId);
        return;
      }
      unawaited(_openJoinedCall(channelId));
      final bool connected = await _waitUntilVoiceConnected(channelId);
      if (!connected) {
        return;
      }
      await _finishAnsweredJoin(
        callKitId: resolved.id,
        channelId: channelId,
        messageId: resolved.extra?[kVoiceCallKitExtraMessageId] as String?,
      );
    } finally {
      _acceptInFlight.remove(params.id);
      final String? acceptedChannelId = channelId;
      if (acceptedChannelId != null) {
        _acceptInFlight.remove(acceptedChannelId);
      }
      _publishIncomingHold();
    }
  }

  Future<CallKitParams> _paramsWithChannel(CallKitParams params) async {
    if (_resolveChannelId(callKitId: params.id, params: params) != null) {
      return params;
    }
    for (var attempt = 0; attempt < 10; attempt++) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final List<CallKitParams> calls = await _reportedCalls();
      for (final CallKitParams call in calls) {
        if (call.id != params.id) {
          continue;
        }
        if (_resolveChannelId(callKitId: call.id, params: call) != null) {
          return call;
        }
      }
    }
    return params;
  }

  Future<void> _openJoinedCall(String channelId) async {
    for (var attempt = 0; attempt < 25; attempt++) {
      final BuildContext? ctx = rootNavigatorKey.currentContext;
      final VoiceSessionState voice = _ref.read(voiceSessionProvider);
      if (ctx != null &&
          ctx.mounted &&
          voice.channelId == channelId &&
          (voice.isConnecting || voice.isConnected)) {
        navigateToActiveVoiceSession(ctx, voice: voice);
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  Future<bool> _waitUntilVoiceConnected(String channelId) async {
    bool? outcome(VoiceSessionState state) {
      final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(state);
      if (voice.isConnected && voice.channelId == channelId) {
        return true;
      }
      if (!voice.isConnecting && voice.channelId != channelId) {
        return false;
      }
      return null;
    }

    final bool? immediate = outcome(_ref.read(voiceSessionProvider));
    if (immediate != null) {
      return immediate;
    }
    final Completer<bool> completer = Completer<bool>();
    final ProviderSubscription<VoiceSessionState> subscription = _ref
        .listen<VoiceSessionState>(voiceSessionProvider, (
          VoiceSessionState? _,
          VoiceSessionState next,
        ) {
          final bool? result = outcome(next);
          if (result != null && !completer.isCompleted) {
            completer.complete(result);
          }
        });
    try {
      return await completer.future.timeout(
        const Duration(seconds: 20),
        onTimeout: () => outcome(_ref.read(voiceSessionProvider)) ?? false,
      );
    } finally {
      subscription.close();
    }
  }

  void _unregisterCallKitSessionForChannel(String channelId) {
    _pendingRingsSeen.remove(channelId);
    final String? callKitId = _sessions.callKitIdForChannel(channelId);
    if (callKitId != null) {
      _sessions.unregisterSession(callKitId, channelId: channelId);
    } else {
      _sessions.clearPresentedIncoming(channelId);
    }
  }

  Future<void> _handleUserEndedCallKitCall(
    CallKitParams params, {
    bool isDecline = false,
  }) async {
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    String? channelId = _resolveChannelId(callKitId: params.id, params: params);
    if (channelId == null &&
        shouldFallBackToSoleActiveVoiceForCallKitEnd(
          isDecline: isDecline,
          hasIncomingRing: _sessions.hasIncomingRing,
        )) {
      channelId = _sessions.soleActiveVoiceChannelId;
    }
    if (_shouldIgnoreUserCallKitEndEvent(
      callKitId: params.id,
      channelId: channelId,
      voice: voice,
      isDecline: isDecline,
    )) {
      return;
    }
    if (channelId == null) {
      return;
    }
    if (!_handledEndIds.add(params.id)) {
      return;
    }
    final VoiceCallKitSessionKind? sessionKind = _sessions
        .sessionForCallKitId(params.id)
        ?.kind;
    _cancelAudioSessionRecovery();
    final String? targetUserId = _ringTargetUserId(params);
    _heldCallKitIds.remove(params.id);
    _unregisterCallKitSessionForChannel(channelId);
    await _exitCallKitAudioOwnership();
    if (shouldLeaveVoiceFromCallKitEnd(
      voice: voice,
      channelId: channelId,
      isDecline: isDecline,
      sessionKind: sessionKind,
    )) {
      await _ref.read(voiceSessionProvider.notifier).leaveVoice();
      return;
    }
    if (!shouldDeclineRingFromCallKitEnd(voice: voice, channelId: channelId)) {
      return;
    }
    if (incomingRingBelongsToOtherAccount(
      ringTargetUserId: targetUserId,
      activeUserId: _ref.read(currentUserIdProvider),
    )) {
      await stopForeignAccountCallRing(
        userId: targetUserId!,
        channelId: channelId,
        stop: ForeignCallRingStop.decline,
      );
      return;
    }
    await executeDeclineIncomingVoiceCallFromCallKit(_ref, channelId);
  }

  Future<void> _handleTimeout(String callKitId) async {
    final String? channelId = _resolveChannelId(callKitId: callKitId);
    if (channelId == null) {
      return;
    }
    final VoiceCallKitSession? session = _sessions.sessionForCallKitId(
      callKitId,
    );
    final String? targetUserId = session?.targetUserId;
    await _endCallKitForChannel(channelId);
    if (incomingRingBelongsToOtherAccount(
      ringTargetUserId: targetUserId,
      activeUserId: _ref.read(currentUserIdProvider),
    )) {
      await stopForeignAccountCallRing(
        userId: targetUserId!,
        channelId: channelId,
        stop: ForeignCallRingStop.ignore,
      );
      return;
    }
    await executeIgnoreIncomingVoiceCallFromCallKit(_ref, channelId);
  }

  Future<void> _handleToggleMute(
    String callKitId, {
    required bool isMuted,
  }) async {
    final String? channelId = _resolveChannelId(callKitId: callKitId);
    if (channelId == null) {
      talker.warning('[VoiceCallKit] mute toggle ignored: unknown call id');
      return;
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (voice.channelId != channelId || !voice.isInVoice) {
      return;
    }
    if (_isSelfMuted() == isMuted) {
      return;
    }
    _isApplyingCallKitMuteToVoice = true;
    try {
      await _ref
          .read(voiceSessionProvider.notifier)
          .setSelfMute(isMuted: isMuted);
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] setSelfMute from CallKit failed: $error');
    } finally {
      _isApplyingCallKitMuteToVoice = false;
    }
  }

  Future<void> _handleToggleHold(
    String callKitId, {
    required bool isOnHold,
  }) async {
    final String? channelId = _resolveChannelId(callKitId: callKitId);
    final VoiceSessionState state = _ref.read(voiceSessionProvider);
    if (channelId == null ||
        state.channelId != channelId ||
        !_voiceCallKitVoiceSnapshot(state).isInVoice) {
      _heldCallKitIds.remove(callKitId);
      if (_heldCallKitIds.isEmpty) {
        _mutedForHold = false;
      }
      return;
    }
    if (isOnHold) {
      _heldCallKitIds.add(callKitId);
      _cancelAudioSessionRecovery();
    } else {
      _heldCallKitIds.remove(callKitId);
      if (_isAndroid && _heldCallKitIds.isEmpty) {
        _ref.read(audioHoldProvider.notifier).release();
      }
    }
    final bool isSelfMuted = _isSelfMuted();
    if (shouldMuteForCallKitHold(
      isOnHold: isOnHold,
      isSelfMuted: isSelfMuted,
    )) {
      _mutedForHold = true;
      await _applyHoldMute(muted: true);
      return;
    }
    if (shouldUnmuteAfterCallKitHold(
      isOnHold: isOnHold,
      mutedForHold: _mutedForHold,
      isSelfMuted: isSelfMuted,
      hasOtherHeldCalls: _heldCallKitIds.isNotEmpty,
    )) {
      _mutedForHold = false;
      await _applyHoldMute(muted: false);
      return;
    }
    if (!isOnHold && _heldCallKitIds.isEmpty) {
      _mutedForHold = false;
    }
  }

  bool _isSelfMuted() {
    final VoiceSessionState state = _ref.read(voiceSessionProvider);
    return resolveSelfConnectionVoiceState(
          voiceStates: _ref.read(
            voiceStatesMapProvider(readAccountUserId(_ref)),
          ),
          activeConnectionId: state.activeConnectionId,
          userId: _ref.read(currentUserIdProvider),
          channelId: state.channelId,
        )?.selfMute ??
        false;
  }

  Future<void> _applyHoldMute({required bool muted}) async {
    _isApplyingCallKitMuteToVoice = true;
    try {
      await _ref
          .read(voiceSessionProvider.notifier)
          .setSelfMute(isMuted: muted);
    } on Object catch (error) {
      talker.warning('[VoiceCallKit] hold mute failed: $error');
    } finally {
      _isApplyingCallKitMuteToVoice = false;
    }
  }

  Future<void> _handleProviderReset() async {
    talker.warning('[VoiceCallKit] CallKit provider reset');
    _cancelAudioSessionRecovery();
    _cancelSpeakerOutputReapply();
    _sessions.clearAll();
    _pendingRingsSeen.clear();
    _heldCallKitIds.clear();
    _publishIncomingHold();
    await _exitCallKitAudioOwnership();
    if (_mutedForHold) {
      _mutedForHold = false;
      if (_isSelfMuted()) {
        await _applyHoldMute(muted: false);
      }
    }
    final VoiceCallKitVoiceSnapshot voice = _voiceCallKitVoiceSnapshot(
      _ref.read(voiceSessionProvider),
    );
    if (!voice.isInVoice || !voice.isConnected) {
      return;
    }
    await _ensureCallKitSessionForVoice(voice, allowBackgroundStart: true);
    await _syncCallKitConnectedState(voice);
  }

  Future<void> _syncCallKitMuteFromVoiceStates({
    required Map<String, VoiceState>? previous,
    required Map<String, VoiceState> next,
  }) async {
    if (_isApplyingCallKitMuteToVoice || !_isIOS) {
      return;
    }
    final VoiceSessionState voice = _ref.read(voiceSessionProvider);
    final String? connectionId = voice.activeConnectionId;
    final String? channelId = voice.channelId;
    if (!voice.isInVoice ||
        !voice.isConnected ||
        connectionId == null ||
        channelId == null) {
      return;
    }
    final String? callKitId = _sessions.callKitIdForChannel(channelId);
    if (callKitId == null) {
      return;
    }
    final VoiceState? selfState = next[connectionId];
    if (selfState == null) {
      return;
    }
    final bool nextMute = selfState.selfMute;
    if (previous?[connectionId]?.selfMute == nextMute) {
      return;
    }
    await _setIosCallMuted(callKitId, muted: nextMute);
  }
}
