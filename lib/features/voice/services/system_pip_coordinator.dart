import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/providers/pip_actions_provider.dart';
import 'package:fluxer_app/features/voice/providers/pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/system_pip_providers.dart';
import 'package:fluxer_app/features/voice/utils/media/pip_video_source.dart';
import 'package:fluxer_app/features/voice/utils/media/video_claims.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/system_pip_source_hint.dart';
import 'package:fluxer_app/features/voice/utils/pip/video_surface_registry.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:livekit_client/livekit_client.dart';

const Duration kVoiceSystemPipSyncDebounce = Duration(milliseconds: 250);
const Duration kVoiceSystemPipTargetLossGrace = Duration(seconds: 1);
const Duration kVoiceSystemPipVideoLossGrace = Duration(seconds: 8);

final voiceSystemPipCoordinatorProvider = Provider<VoiceSystemPipCoordinator>((
  Ref ref,
) {
  final VoiceSystemPipCoordinator coordinator = VoiceSystemPipCoordinator(ref);
  ref.onDispose(coordinator.dispose);
  return coordinator;
});

class VoiceSystemPipCoordinator with WidgetsBindingObserver {
  VoiceSystemPipCoordinator(this._ref, {bool? enabled}) {
    if (enabled ?? isFluxerNativeMobileOs) {
      _start();
    }
  }

  final Ref _ref;
  final FluxerVoicePip _pip = FluxerVoicePip.instance;
  bool _started = false;
  bool _supported = false;
  bool _disposed = false;
  bool _foreground = true;
  bool _pipActive = false;
  Size? _pipSize;
  VoiceSystemPipTarget? _target;
  String? _surfaceKey;
  VoiceMediaParticipant? _observed;
  ProviderSubscription<List<NativePipAction>>? _actions;
  VoiceVideoClaim? _claim;
  VoiceSystemPipTarget? _claimTarget;
  Timer? _debounce;
  Timer? _lossTimer;
  Duration? _lossGrace;
  StreamSubscription<VoicePipEvent>? _events;
  AppLifecycleListener? _lifecycle;
  List<ProviderSubscription<Object?>> _subscriptions =
      const <ProviderSubscription<Object?>>[];

  void _start() {
    _started = true;
    final ProviderContainer container = _ref.container;
    _subscriptions = <ProviderSubscription<Object?>>[
      container.listen<VoiceSystemPipTarget?>(
        voiceSystemPipTargetProvider,
        (_, VoiceSystemPipTarget? next) => _setTarget(next),
        fireImmediately: true,
      ),
      container.listen<bool>(appUiForegroundProvider, (_, bool next) {
        _foreground = next;
        _sync();
      }, fireImmediately: true),
      container.listen<Offset?>(
        voicePipPlacementProvider,
        (_, _) => _scheduleSync(),
      ),
      container.listen<VoicePipOverlayPhase>(
        voicePipOverlayPhaseProvider,
        (_, _) => _scheduleSync(),
      ),
    ];
    WidgetsBinding.instance.addObserver(this);
    _lifecycle = AppLifecycleListener(onInactive: _sync);
    VoiceVideoSurfaceRegistry.instance.addListener(_onSurfaceChanged);
    _events = _pip.events.listen(_onEvent, onError: (Object _) {});
    unawaited(
      _pip.isSupported().then((bool supported) {
        _supported = supported;
        _sync();
      }),
    );
  }

  @override
  void didChangeMetrics() => _scheduleSync();

  void reportPipSize(Size size) {
    if (!_pipActive || size.isEmpty || size == _pipSize) {
      return;
    }
    _pipSize = size;
    _scheduleSync();
  }

  void _setTarget(VoiceSystemPipTarget? next) {
    if (next == _target) {
      return;
    }
    _target = next;
    if (!identical(_observed, next?.participant)) {
      _observed?.removeListener(_scheduleSync);
      _observed = next?.participant;
      _observed?.addListener(_scheduleSync);
    }
    _followActions(wanted: next != null);
    _sync();
  }

  void _followActions({required bool wanted}) {
    if (!wanted) {
      _actions?.close();
      _actions = null;
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      _actions ??= _ref.container.listen<List<NativePipAction>>(
        pipActionsProvider,
        (_, _) => _sync(),
      );
    }
  }

  void _onSurfaceChanged(String key) {
    if (key == _surfaceKey) {
      _scheduleSync();
    }
  }

  void _onEvent(VoicePipEvent event) {
    if (event.action case final NativePipActionKind action) {
      _onAction(action);
      return;
    }
    _pipActive = event.active;
    _pipSize = event.active ? event.size ?? _pipSize : null;
    _ref
        .read(voiceSystemPipLockedTileProvider.notifier)
        .lock(event.active ? _target?.tileId : null);
    _ref.read(voiceSystemPipActiveProvider.notifier).set(active: event.active);
    _sync();
    _scheduleSync();
  }

  void _onAction(NativePipActionKind action) {
    final VoiceSession session = _ref.read(voiceSessionProvider.notifier);
    switch (action) {
      case NativePipActionKind.mute when !session.wantsMute:
      case NativePipActionKind.unmute when session.wantsMute:
        unawaited(session.toggleSelfMute());
      case NativePipActionKind.deafen when !session.wantsDeafen:
      case NativePipActionKind.undeafen when session.wantsDeafen:
        unawaited(session.toggleSelfDeafen());
      case NativePipActionKind.disconnect:
        unawaited(session.leaveVoice());
      case NativePipActionKind.mute:
      case NativePipActionKind.unmute:
      case NativePipActionKind.deafen:
      case NativePipActionKind.undeafen:
        break;
    }
  }

  void _scheduleSync() {
    if (_disposed ||
        _debounce != null ||
        _target == null && _pip.armed == null) {
      return;
    }
    _debounce = Timer(kVoiceSystemPipSyncDebounce, _sync);
  }

  void _sync() {
    _debounce?.cancel();
    _debounce = null;
    if (_disposed || !_started) {
      return;
    }
    final VoiceVideo? video = _target?.video;
    _surfaceKey = video == null ? null : voiceVideoSurfaceKey(video);
    _applyBackgroundFocus();
    _syncClaim();
    _syncTargetLoss(hasVideo: video != null);
    final VoicePipRequest? request = _supported && video != null
        ? _buildRequest(_target!, video)
        : null;
    if (request == null) {
      if (_lossTimer != null) {
        return;
      }
      unawaited(_pip.disarm().catchError((Object _) {}));
      return;
    }
    unawaited(_pip.arm(request).catchError((Object _) {}));
  }

  VideoQuality? get _pipQuality {
    final VoiceSystemPipTarget? target = _target;
    if (!_pipActive || target == null) {
      return null;
    }
    return voiceSystemPipQuality(
      isScreenShare: target.isScreenShare,
      pipSize: _pipSize,
    );
  }

  void _applyBackgroundFocus() {
    final VoiceSystemPipTarget? focus = _pipActive ? _target : null;
    VoiceVideoClaims.setBackgroundFocus(
      backgrounded: !_foreground || _pipActive,
      participant: focus?.participant,
      source: focus?.trackSource,
      quality: _pipQuality,
    );
  }

  void _syncClaim() {
    final VoiceSystemPipTarget? target = _target;
    final VideoQuality? quality = _pipQuality;
    if (target == null || quality == null) {
      _releaseClaim();
      return;
    }
    final VoiceVideoClaim? claim = _claim;
    if (claim != null && target == _claimTarget) {
      claim.update(quality);
      return;
    }
    _releaseClaim();
    _claimTarget = target;
    _claim = VoiceVideoClaims.of(
      target.participant,
    ).claim(target.trackSource, quality: quality);
  }

  void _releaseClaim() {
    _claim?.release();
    _claim = null;
    _claimTarget = null;
  }

  void _syncTargetLoss({required bool hasVideo}) {
    if (!_pipActive || hasVideo) {
      _lossTimer?.cancel();
      _lossTimer = null;
      return;
    }
    final Duration grace = _target?.isSharing ?? false
        ? kVoiceSystemPipVideoLossGrace
        : kVoiceSystemPipTargetLossGrace;
    if (_lossTimer != null && grace == _lossGrace) {
      return;
    }
    _lossTimer?.cancel();
    _lossGrace = grace;
    _lossTimer = Timer(grace, () {
      _lossTimer = null;
      if (!_disposed && _pipActive && _target?.video == null) {
        unawaited(_pip.stop().catchError((Object _) {}));
      }
    });
  }

  VoicePipRequest? _buildRequest(
    VoiceSystemPipTarget target,
    VoiceVideo video,
  ) {
    final VoicePipVideoSource? source = voicePipVideoSourceFor(video);
    if (source == null) {
      return null;
    }
    final List<NativePipAction> actions =
        _actions?.read() ?? const <NativePipAction>[];
    final VoicePipRequest? armed = _pip.armed;
    final VoiceVideoSurfaceInfo? surface = VoiceVideoSurfaceRegistry.instance
        .lookup(_surfaceKey!);
    if (_pipActive && armed != null && armed.source == source) {
      return VoicePipRequest(
        source: source,
        aspect: surface?.videoSize ?? armed.aspect,
        sourceRect: armed.sourceRect,
        mirror: armed.mirror,
        actions: actions,
      );
    }
    return VoicePipRequest(
      source: source,
      aspect: surface?.videoSize ?? _fallbackAspect(target),
      sourceRect: voiceSystemPipSourceHint(
        rect: surface?.rect,
        viewSize: _viewSize(),
      ),
      actions: actions,
    );
  }

  Size? _viewSize() {
    final FlutterView? view =
        WidgetsBinding.instance.platformDispatcher.implicitView;
    if (view == null || view.devicePixelRatio <= 0) {
      return null;
    }
    return view.physicalSize / view.devicePixelRatio;
  }

  Size _fallbackAspect(VoiceSystemPipTarget target) {
    final VideoDimensions? dimensions = target.isScreenShare
        ? target.participant.screenShareDimensions
        : null;
    if (dimensions != null && dimensions.width > 0 && dimensions.height > 0) {
      return Size(dimensions.width.toDouble(), dimensions.height.toDouble());
    }
    return const Size(16, 9);
  }

  void dispose() {
    _disposed = true;
    _debounce?.cancel();
    _lossTimer?.cancel();
    if (!_started) {
      return;
    }
    for (final ProviderSubscription<Object?> subscription in _subscriptions) {
      subscription.close();
    }
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle?.dispose();
    unawaited(_events?.cancel());
    _followActions(wanted: false);
    _observed?.removeListener(_scheduleSync);
    _observed = null;
    VoiceVideoSurfaceRegistry.instance.removeListener(_onSurfaceChanged);
    _releaseClaim();
    VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
    unawaited(_pip.disarm().catchError((Object _) {}));
  }
}
