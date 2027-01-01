import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/desktop/idle/system_idle_time.dart';
import 'package:fluxer_app/core/desktop/window/window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'away_provider.g.dart';

@Riverpod(keepAlive: true)
SystemIdleTimeReader systemIdleTimeReader(Ref ref) => readSystemIdleTime;

@Riverpod(keepAlive: true)
class DesktopAway extends _$DesktopAway {
  static const Duration _kDefaultTimeout = Duration(minutes: 10);
  static const Duration _kCheckInterval = Duration(seconds: 30);
  static const Duration _kReaderRetryDelay = Duration(minutes: 1);

  Duration _timeout = _kDefaultTimeout;
  late DateTime _lastActivityAt;
  late DateTime _lastNonZeroIdleAt;
  DateTime? _readerFailedAt;
  bool _reading = false;

  @override
  bool build() {
    if (!isFluxerDesktopClassOs) {
      return false;
    }
    final DateTime now = clock.now();
    _lastActivityAt = now;
    _lastNonZeroIdleAt = now;
    _timeout = _timeoutFrom(ref.read(userSettingsStatusProvider));
    ref
      ..listen<UserSettingsResponse?>(userSettingsStatusProvider, (
        _,
        UserSettingsResponse? next,
      ) {
        _timeout = _timeoutFrom(next);
        _refresh();
      })
      ..listen<bool>(desktopWindowFocusedProvider, (_, bool focused) {
        if (focused) {
          _recordActivity();
        }
      })
      ..listen<VoiceActiveSpeakersState>(voiceActiveSpeakersProvider, (
        _,
        VoiceActiveSpeakersState next,
      ) {
        if (_isSpeaking(next)) {
          _recordActivity();
        }
      });
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointer);
    HardwareKeyboard.instance.addHandler(_handleKey);
    final Timer timer = Timer.periodic(
      _kCheckInterval,
      (_) => unawaited(check()),
    );
    ref.onDispose(() {
      timer.cancel();
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_handlePointer);
      HardwareKeyboard.instance.removeHandler(_handleKey);
    });
    return false;
  }

  bool get knowsSystemIdle => _readerFailedAt == null;

  Duration get inactiveFor => clock.now().difference(_lastActivityAt);

  void _recordActivity() {
    _lastActivityAt = clock.now();
    _refresh();
  }

  void _handlePointer(PointerEvent event) {
    if (event is PointerAddedEvent || event is PointerRemovedEvent) {
      return;
    }
    _recordActivity();
  }

  bool _handleKey(KeyEvent event) {
    _recordActivity();
    return false;
  }

  bool _isSpeaking(VoiceActiveSpeakersState speakers) {
    final String? connectionId = ref
        .read(voiceSessionProvider)
        .activeConnectionId;
    return connectionId != null &&
        connectionIsSpeaking(speakers.speakingKeys, connectionId);
  }

  Future<void> check() async {
    if (_isSpeaking(ref.read(voiceActiveSpeakersProvider))) {
      _recordActivity();
      return;
    }
    if (_reading || _readerIsCoolingDown()) {
      _refresh();
      return;
    }
    _reading = true;
    final Duration? idle = await ref.read(systemIdleTimeReaderProvider)();
    _reading = false;
    if (!ref.mounted) {
      return;
    }
    _applySystemIdle(idle);
    _refresh();
  }

  bool _readerIsCoolingDown() {
    final DateTime? failedAt = _readerFailedAt;
    return failedAt != null &&
        clock.now().difference(failedAt) < _kReaderRetryDelay;
  }

  void _applySystemIdle(Duration? idle) {
    final DateTime now = clock.now();
    if (idle == null) {
      _readerFailedAt = now;
      return;
    }
    _readerFailedAt = null;
    if (idle > Duration.zero) {
      _lastNonZeroIdleAt = now;
      final DateTime activeAt = now.subtract(idle);
      if (activeAt.isAfter(_lastActivityAt)) {
        _lastActivityAt = activeAt;
      }
      return;
    }
    if (now.difference(_lastNonZeroIdleAt) < _timeout) {
      _lastActivityAt = now;
    }
  }

  void _refresh() {
    final bool away = clock.now().difference(_lastActivityAt) >= _timeout;
    if (state != away) {
      state = away;
    }
  }

  static Duration _timeoutFrom(UserSettingsResponse? settings) {
    return settings == null
        ? _kDefaultTimeout
        : Duration(seconds: settings.afkTimeout);
  }
}
