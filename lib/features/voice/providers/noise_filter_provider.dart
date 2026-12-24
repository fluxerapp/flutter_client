import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'noise_filter_provider.g.dart';

@Riverpod(keepAlive: true)
class VoiceNoiseFilter extends _$VoiceNoiseFilter {
  Future<void> _pending = Future<void>.value();
  Set<NoiseSuppressionBackend> _failed = const <NoiseSuppressionBackend>{};
  bool _attachFailed = false;
  bool _captureActive = false;
  Timer? _reclaimTimer;

  @override
  Set<NoiseSuppressionBackend> build() {
    ref.onDispose(() {
      _reclaimTimer?.cancel();
      _reclaimTimer = null;
    });
    ref.listen<VoiceSettingsState>(voiceSettingsProvider, (
      VoiceSettingsState? previous,
      VoiceSettingsState next,
    ) {
      if (!_captureActive) {
        return;
      }
      final bool backendChanged =
          previous == null ||
          requestedNoiseSuppressionBackend(previous) !=
              requestedNoiseSuppressionBackend(next);
      final bool strengthChanged =
          previous == null ||
          previous.deepFilterStrength != next.deepFilterStrength;
      if (backendChanged || strengthChanged) {
        unawaited(_applyBackend(scheduleReclaim: strengthChanged));
      }
    });
    return FluxerNoiseFilter.instance.isSupported
        ? const <NoiseSuppressionBackend>{}
        : NoiseSuppressionBackend.native;
  }

  Future<void> prepareCapture() async {
    if (!FluxerNoiseFilter.instance.isSupported) {
      return;
    }
    _captureActive = true;
    _reclaimTimer?.cancel();
    _reclaimTimer = null;
    _attachFailed = !await _attach();
    await _applyBackend();
  }

  /// Releases native DeepFilterNet models when no voice capture is running
  /// (e.g. after leaving a call or stopping the mic test).
  Future<void> releaseCapture() async {
    _captureActive = false;
    _reclaimTimer?.cancel();
    _reclaimTimer = null;
    if (!FluxerNoiseFilter.instance.isSupported) {
      return;
    }
    await (_pending = _pending.then((_) async {
      if (!ref.mounted || _captureActive) {
        return;
      }
      await FluxerNoiseFilter.instance.setBackend(
        NativeNoiseFilterBackend.none,
      );
    }));
  }

  Future<bool> _attach() async {
    try {
      await WebRTC.initialize(
        options: <String, dynamic>{'logSeverity': 'none'},
      );
    } on Object catch (error) {
      talker.warning('[Voice] Noise filter could not start WebRTC: $error');
      return false;
    }
    final bool attached = await FluxerNoiseFilter.instance.attach();
    if (!attached) {
      talker.warning('[Voice] Noise filter could not attach');
    }
    return attached;
  }

  Future<void> _applyBackend({bool scheduleReclaim = false}) {
    return _pending = _pending.then((_) async {
      if (!ref.mounted || !FluxerNoiseFilter.instance.isSupported) {
        return;
      }
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      final NoiseSuppressionBackend backend = requestedNoiseSuppressionBackend(
        settings,
      );
      final bool applied = await FluxerNoiseFilter.instance.setBackend(
        _nativeBackend(backend, settings.deepFilterStrength),
      );
      if (!backend.isNative) {
        _publish();
        return;
      }
      if (applied) {
        _failed = _failed.difference(<NoiseSuppressionBackend>{backend});
        if (scheduleReclaim && backend == NoiseSuppressionBackend.deepFilter) {
          _schedulePresetReclaim();
        }
      } else {
        talker.warning('[Voice] Noise filter ${backend.name} could not start');
        _failed = _failed.union(<NoiseSuppressionBackend>{backend});
        if (backend == NoiseSuppressionBackend.deepFilter &&
            !_failed.contains(NoiseSuppressionBackend.rnnoise)) {
          final bool fallbackApplied = await FluxerNoiseFilter.instance
              .setBackend(NativeNoiseFilterBackend.rnnoise);
          if (!fallbackApplied) {
            _failed = _failed.union(<NoiseSuppressionBackend>{
              NoiseSuppressionBackend.rnnoise,
            });
            await FluxerNoiseFilter.instance.setBackend(
              NativeNoiseFilterBackend.none,
            );
          }
        } else {
          await FluxerNoiseFilter.instance.setBackend(
            NativeNoiseFilterBackend.none,
          );
        }
      }
      _publish();
    });
  }

  // Re-invoke setBackend once the 60 ms crossfade completes so the native
  // filter drops the previous DeepFilterNet preset model from RAM.
  void _schedulePresetReclaim() {
    _reclaimTimer?.cancel();
    _reclaimTimer = Timer(const Duration(milliseconds: 250), () {
      _reclaimTimer = null;
      if (ref.mounted && _captureActive) {
        unawaited(_applyBackend());
      }
    });
  }

  void _publish() {
    if (!ref.mounted) {
      return;
    }
    final Set<NoiseSuppressionBackend> unavailable = _attachFailed
        ? NoiseSuppressionBackend.native
        : _failed;
    if (!setEquals(state, unavailable)) {
      state = unavailable;
    }
  }
}

NativeNoiseFilterBackend _nativeBackend(
  NoiseSuppressionBackend backend,
  DeepFilterStrength strength,
) {
  return switch (backend) {
    NoiseSuppressionBackend.none ||
    NoiseSuppressionBackend.standard => NativeNoiseFilterBackend.none,
    NoiseSuppressionBackend.gate => NativeNoiseFilterBackend.gate,
    NoiseSuppressionBackend.rnnoise => NativeNoiseFilterBackend.rnnoise,
    NoiseSuppressionBackend.deepFilter => switch (strength) {
      DeepFilterStrength.light => NativeNoiseFilterBackend.deepFilterLight,
      DeepFilterStrength.balanced =>
        NativeNoiseFilterBackend.deepFilterBalanced,
      DeepFilterStrength.maximum => NativeNoiseFilterBackend.deepFilter,
    },
  };
}
