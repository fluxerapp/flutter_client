import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/route_recovery.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_voice/fluxer_voice.dart' show VoiceAudioSessionEvent;
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class AudioRouteRecovery {
  AudioRouteRecovery(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  StreamSubscription<Object?>? _mediaDeviceChangeSubscription;

  Timer? _audioRouteRecoveryTimer;

  Set<String>? _lastKnownInputDeviceIds;

  Set<String>? _lastKnownOutputDeviceIds;

  Set<VoiceOutputRoute>? _lastKnownOutputRoutes;

  Set<int>? _lastKnownOutputDeviceIdsOnPhone;

  Set<String>? _pendingRecoveryInputIds;

  Set<String>? _pendingRecoveryOutputIds;

  bool _isRecoveringAudioRoute = false;

  VoiceAudioSessionEvent? _lastNativeEvent;

  Timer? _androidMicrophoneRestartTimer;

  final List<DateTime> _androidMicrophoneRestarts = <DateTime>[];

  void attachMediaDeviceChangeListener() {
    if (_mediaDeviceChangeSubscription != null) {
      return;
    }
    if (Platform.isIOS) {
      unawaited(ref.read(voiceIosNativeRouteSyncProvider.notifier).refresh());
    }
    if (Platform.isAndroid) {
      unawaited(_seedKnownOutputRoutes());
      _mediaDeviceChangeSubscription = nativeVoiceAudioSessionEvents().listen(
        _onNativeVoiceAudioSessionEvent,
      );
      return;
    }
    _mediaDeviceChangeSubscription = Hardware.instance.onDeviceChange.stream
        .listen(_scheduleAudioRouteRecovery);
  }

  void _onNativeVoiceAudioSessionEvent(VoiceAudioSessionEvent event) {
    final VoiceAudioSessionEvent? previous = _lastNativeEvent;
    _lastNativeEvent = event;
    final bool wasSilenced = previous?.micSilenced ?? false;
    final bool hadInputMismatch = previous?.inputMismatch ?? false;
    final bool wasTelecom = previous?.telecom ?? false;
    if (previous == null ||
        previous.route != event.route ||
        wasTelecom != event.telecom ||
        wasSilenced != event.micSilenced ||
        hadInputMismatch != event.inputMismatch) {
      talker.info(
        '[VoiceRoute] native ${event.type} route=${event.route.name} '
        'telecom=${event.telecom} micSilenced=${event.micSilenced} '
        'inputMismatch=${event.inputMismatch}',
      );
    }
    if (previous != null &&
        shouldRestartAndroidMicrophone(
          wasSilenced: wasSilenced,
          isSilenced: event.micSilenced,
          hadInputMismatch: hadInputMismatch,
          hasInputMismatch: event.inputMismatch,
          wasTelecom: wasTelecom,
          isTelecom: event.telecom,
        )) {
      unawaited(logNativeVoiceRouteDiagnostics('native ${event.type}'));
      _scheduleAndroidMicrophoneRestart(event.type);
    }
    if (event.devicesChanged) {
      _scheduleAudioRouteRecovery(const <MediaDevice>[]);
    }
  }

  void _scheduleAndroidMicrophoneRestart(String reason) {
    _androidMicrophoneRestartTimer?.cancel();
    _androidMicrophoneRestartTimer = Timer(
      kVoiceAudioRouteRecoveryDebounce,
      () {
        _androidMicrophoneRestartTimer = null;
        unawaited(_restartAndroidMicrophone(reason));
      },
    );
  }

  Future<void> _restartAndroidMicrophone(String reason) async {
    if (_isRecoveringAudioRoute) {
      _scheduleAndroidMicrophoneRestart(reason);
      return;
    }
    final Room? room = state.liveKitRoom;
    final VoiceMeshTransport? mesh = state.mesh;
    if (!shouldRecoverVoiceAudioOnDeviceChange(
          isConnected: state.isConnected,
          hasLiveKitRoom: _ctx.connection.hasTransport(),
        ) ||
        !_ctx.localAudio.shouldPublishMicrophone()) {
      return;
    }
    final DateTime now = DateTime.now();
    if (!isAndroidMicrophoneRestartAllowed(
      recentRestarts: _androidMicrophoneRestarts,
      now: now,
    )) {
      talker.warning('[VoiceRoute] microphone restart skipped: $reason');
      return;
    }
    _androidMicrophoneRestarts
      ..removeWhere(
        (DateTime at) => now.difference(at) >= kAndroidMicrophoneRestartWindow,
      )
      ..add(now);
    talker.info('[VoiceRoute] restarting microphone: $reason');
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    _isRecoveringAudioRoute = true;
    try {
      await _runAudioRouteRecoveryStep('restartAndroidMicrophone', () async {
        if (mesh != null) {
          await mesh.refreshMicrophone(
            options: applicator.buildAudioCaptureOptions(settings),
            inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
          );
        } else if (room != null) {
          await applicator.refreshMicrophoneAfterRouteChange(
            room: room,
            settings: settings,
            channelBitrate: await _ctx.localAudio.currentChannelBitrate(),
          );
        }
      });
    } finally {
      _isRecoveringAudioRoute = false;
    }
  }

  Future<void> _seedKnownOutputRoutes() async {
    final Set<VoiceOutputRoute> routes = await readAvailableVoiceOutputRoutes();
    final List<VoiceOutputDevice> devices = await readVoiceOutputDevices();
    if (_mediaDeviceChangeSubscription != null) {
      _lastKnownOutputRoutes ??= routes;
      _lastKnownOutputDeviceIdsOnPhone ??= voiceOutputDeviceIds(devices);
    }
  }

  void detachMediaDeviceChangeListener() {
    _audioRouteRecoveryTimer?.cancel();
    _audioRouteRecoveryTimer = null;
    _pendingRecoveryInputIds = null;
    _pendingRecoveryOutputIds = null;
    _lastKnownInputDeviceIds = null;
    _lastKnownOutputDeviceIds = null;
    _lastKnownOutputRoutes = null;
    _lastKnownOutputDeviceIdsOnPhone = null;
    _isRecoveringAudioRoute = false;
    _lastNativeEvent = null;
    _androidMicrophoneRestartTimer?.cancel();
    _androidMicrophoneRestartTimer = null;
    _androidMicrophoneRestarts.clear();
    unawaited(_mediaDeviceChangeSubscription?.cancel());
    _mediaDeviceChangeSubscription = null;
  }

  Set<String> _audioInputDeviceIds(List<MediaDevice> devices) {
    return devices
        .where((MediaDevice device) => device.kind == 'audioinput')
        .map((MediaDevice device) => device.deviceId)
        .toSet();
  }

  Set<String> _audioOutputDeviceIds(List<MediaDevice> devices) {
    return devices
        .where((MediaDevice device) => device.kind == 'audiooutput')
        .map((MediaDevice device) => device.deviceId)
        .toSet();
  }

  void _scheduleAudioRouteRecovery(List<MediaDevice> devices) {
    _pendingRecoveryInputIds = _audioInputDeviceIds(devices);
    _pendingRecoveryOutputIds = _audioOutputDeviceIds(devices);
    _audioRouteRecoveryTimer?.cancel();
    _audioRouteRecoveryTimer = Timer(kVoiceAudioRouteRecoveryDebounce, () {
      final Set<String>? inputIds = _pendingRecoveryInputIds;
      final Set<String>? outputIds = _pendingRecoveryOutputIds;
      _pendingRecoveryInputIds = null;
      _pendingRecoveryOutputIds = null;
      if (inputIds != null && outputIds != null) {
        unawaited(
          _recoverAudioAfterDeviceChange(
            inputIds: inputIds,
            outputIds: outputIds,
          ),
        );
      }
    });
  }

  Future<void> _recoverAudioAfterDeviceChange({
    required Set<String> inputIds,
    required Set<String> outputIds,
  }) async {
    if (_isRecoveringAudioRoute) {
      _audioRouteRecoveryTimer?.cancel();
      _audioRouteRecoveryTimer = Timer(kVoiceAudioRouteRecoveryDebounce, () {
        unawaited(
          _recoverAudioAfterDeviceChange(
            inputIds: inputIds,
            outputIds: outputIds,
          ),
        );
      });
      return;
    }
    final Room? room = state.liveKitRoom;
    final VoiceMeshTransport? mesh = state.mesh;
    if (!shouldRecoverVoiceAudioOnDeviceChange(
      isConnected: state.isConnected,
      hasLiveKitRoom: _ctx.connection.hasTransport(),
    )) {
      return;
    }

    final bool inputChanged = didAudioInputDeviceIdsChange(
      previous: _lastKnownInputDeviceIds,
      current: inputIds,
    );
    final bool outputChanged = didAudioOutputDeviceIdsChange(
      previous: _lastKnownOutputDeviceIds,
      current: outputIds,
    );
    _lastKnownInputDeviceIds = inputIds;
    _lastKnownOutputDeviceIds = outputIds;

    bool outputRoutesChanged = false;
    if (Platform.isAndroid) {
      final Set<VoiceOutputRoute> routes =
          await readAvailableVoiceOutputRoutes();
      final List<VoiceOutputDevice> devices = await readVoiceOutputDevices();
      if (!ref.mounted || _mediaDeviceChangeSubscription == null) {
        return;
      }
      final Set<VoiceOutputRoute>? previousRoutes = _lastKnownOutputRoutes;
      final Set<int>? previousDeviceIds = _lastKnownOutputDeviceIdsOnPhone;
      outputRoutesChanged =
          previousRoutes != null && !setEquals(previousRoutes, routes);
      final VoiceOutputDevice? connected =
          newlyConnectedExternalVoiceOutputDevice(
            previousIds: previousDeviceIds,
            devices: devices,
          );
      final VoiceSettings settingsNotifier = ref.read(
        voiceSettingsProvider.notifier,
      );
      final VoiceSettingsState currentSettings = ref.read(
        voiceSettingsProvider,
      );
      if (connected != null && routes.contains(connected.route)) {
        await settingsNotifier.selectOutputDevice(connected);
      } else if (didConnectExternalVoiceOutputRoute(
            previous: previousRoutes,
            current: routes,
          ) ||
          isVoiceOutputOverrideGone(
            overrideRoute: currentSettings.outputRouteOverride,
            overrideDeviceId: currentSettings.outputDeviceOverride,
            routes: routes,
            devices: devices,
          )) {
        settingsNotifier.clearOutputRouteOverride();
      }
      _lastKnownOutputRoutes = routes;
      _lastKnownOutputDeviceIdsOnPhone = voiceOutputDeviceIds(devices);
    }

    if (!inputChanged && !outputChanged && !outputRoutesChanged) {
      return;
    }

    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    final bool isAndroid = Platform.isAndroid;
    final bool isIos = Platform.isIOS;
    final bool isMobile = isAndroid || isIos;
    final bool isDesktop = !isMobile;

    _isRecoveringAudioRoute = true;
    try {
      if (shouldReapplyDesktopAudioOutputOnDeviceChange(
        isDesktop: isDesktop,
        outputChanged: outputChanged,
        configuredOutputDeviceId: settings.outputDeviceId,
        availableOutputDeviceIds: outputIds,
      )) {
        await _runAudioRouteRecoveryStep(
          'applyDesktopAudioOutput',
          () => _ctx.localAudio.applyAudioOutputDevice(settings.outputDeviceId),
        );
      } else if (shouldClearMissingDesktopOutputDevice(
        isDesktop: isDesktop,
        outputChanged: outputChanged,
        configuredOutputDeviceId: settings.outputDeviceId,
        availableOutputDeviceIds: outputIds,
      )) {
        await _runAudioRouteRecoveryStep('clearDesktopAudioOutput', () async {
          await ref
              .read(voiceSettingsProvider.notifier)
              .setOutputDeviceId(kDefaultVoiceDeviceId);
        });
      }
      if (inputChanged &&
          shouldRefreshMicrophoneOnAudioRouteChange(
            isIos: isIos,
            isAndroid: isAndroid,
            isForeground:
                ref.read(appUiForegroundProvider) ||
                WidgetsBinding.instance.lifecycleState ==
                    AppLifecycleState.resumed,
            configuredInputDeviceId: settings.inputDeviceId,
            availableInputDeviceIds: inputIds,
          ) &&
          _ctx.localAudio.shouldPublishMicrophone()) {
        await _runAudioRouteRecoveryStep('refreshMicrophone', () async {
          if (mesh != null) {
            await mesh.refreshMicrophone(
              options: applicator.buildAudioCaptureOptions(settings),
              inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
            );
          } else if (room != null) {
            await applicator.refreshMicrophoneAfterRouteChange(
              room: room,
              settings: settings,
              channelBitrate: await _ctx.localAudio.currentChannelBitrate(),
            );
          }
        });
      }
    } finally {
      _isRecoveringAudioRoute = false;
    }
  }

  Future<void> _runAudioRouteRecoveryStep(
    String step,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on Object catch (error) {
      talker.warning('[Voice] audio route recovery $step failed: $error');
    }
  }
}
