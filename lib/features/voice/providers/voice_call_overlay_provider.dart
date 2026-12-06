import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_call_overlay_provider.g.dart';

const Duration kVoiceCallOverlayAutoHideDelay = Duration(seconds: 3);
const Duration kVoiceCallOverlayPinReleaseDelay = Duration(milliseconds: 320);
const Duration kVoiceCallOverlayPointerIdleDelay = Duration(milliseconds: 2500);

class VoiceCallOverlayState {
  const VoiceCallOverlayState({
    this.isVisible = true,
    this.isSheetExpanded = false,
    this.isExiting = false,
    this.isExitHeld = false,
    this.isMenuPinned = false,
    this.isKeyboardPinned = false,
    this.isControlsAlwaysPinned = false,
  });

  final bool isVisible;
  final bool isSheetExpanded;
  final bool isExiting;
  final bool isExitHeld;
  final bool isMenuPinned;
  final bool isKeyboardPinned;
  final bool isControlsAlwaysPinned;

  bool get isPinned =>
      isSheetExpanded ||
      isMenuPinned ||
      isKeyboardPinned ||
      isControlsAlwaysPinned;

  bool get showsOverlay => isVisible || isPinned;

  VoiceCallOverlayState copyWith({
    bool? isVisible,
    bool? isSheetExpanded,
    bool? isExiting,
    bool? isExitHeld,
    bool? isMenuPinned,
    bool? isKeyboardPinned,
    bool? isControlsAlwaysPinned,
  }) {
    return VoiceCallOverlayState(
      isVisible: isVisible ?? this.isVisible,
      isSheetExpanded: isSheetExpanded ?? this.isSheetExpanded,
      isExiting: isExiting ?? this.isExiting,
      isExitHeld: isExitHeld ?? this.isExitHeld,
      isMenuPinned: isMenuPinned ?? this.isMenuPinned,
      isKeyboardPinned: isKeyboardPinned ?? this.isKeyboardPinned,
      isControlsAlwaysPinned:
          isControlsAlwaysPinned ?? this.isControlsAlwaysPinned,
    );
  }
}

@Riverpod(keepAlive: true)
class VoiceCallOverlay extends _$VoiceCallOverlay {
  Timer? _autoHideTimer;
  Timer? _pinReleaseTimer;
  Completer<void>? _phoneExit;
  int _phoneExitHosts = 0;

  @override
  VoiceCallOverlayState build() {
    ref
      ..onDispose(() {
        _cancelAutoHide();
        _pinReleaseTimer?.cancel();
        _completePhoneExit(updateState: false);
      })
      ..listen<VoiceSessionState>(voiceSessionProvider, (
        VoiceSessionState? previous,
        VoiceSessionState next,
      ) {
        if ((previous?.isInVoice ?? false) && !next.isInVoice) {
          reset();
        }
      })
      ..listen<bool>(keyboardModeProvider, (bool? previous, bool next) {
        setKeyboardPinned(value: next);
      })
      ..listen<bool>(screenReaderActiveProvider, (bool? previous, bool next) {
        _setControlsAlwaysPinned(value: _controlsAlwaysShown);
      })
      ..listen<bool>(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => s.alwaysShowCallControls,
        ),
        (bool? previous, bool next) {
          _setControlsAlwaysPinned(value: _controlsAlwaysShown);
        },
      );
    return VoiceCallOverlayState(isControlsAlwaysPinned: _controlsAlwaysShown);
  }

  bool get _controlsAlwaysShown =>
      ref.read(screenReaderActiveProvider) ||
      ref.read(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => s.alwaysShowCallControls,
        ),
      );

  void _setControlsAlwaysPinned({required bool value}) {
    if (state.isExiting || state.isControlsAlwaysPinned == value) {
      return;
    }
    if (value) {
      _cancelAutoHide();
      state = state.copyWith(isControlsAlwaysPinned: true, isVisible: true);
      return;
    }
    state = state.copyWith(isControlsAlwaysPinned: false);
    if (state.isVisible && !state.isPinned) {
      scheduleAutoHide();
    }
  }

  void registerPhoneExitHost() {
    _phoneExitHosts++;
  }

  void unregisterPhoneExitHost() {
    if (_phoneExitHosts > 0) {
      _phoneExitHosts--;
    }
    if (_phoneExitHosts == 0) {
      _completePhoneExit();
    }
  }

  Future<void> playPhoneExit() {
    if (_phoneExit != null) {
      return _phoneExit!.future;
    }
    _cancelAutoHide();
    _pinReleaseTimer?.cancel();
    if (_phoneExitHosts == 0) {
      state = const VoiceCallOverlayState(isVisible: false);
      return Future<void>.value();
    }
    final Completer<void> exit = Completer<void>();
    _phoneExit = exit;
    state = const VoiceCallOverlayState(isVisible: false, isExiting: true);
    return exit.future;
  }

  void completePhoneExit() {
    _completePhoneExit();
  }

  void _completePhoneExit({bool updateState = true}) {
    final Completer<void>? pending = _phoneExit;
    _phoneExit = null;
    if (pending != null && !pending.isCompleted) {
      pending.complete();
    }
    if (updateState && state.isExiting) {
      state = state.copyWith(
        isExiting: false,
        isExitHeld: true,
        isControlsAlwaysPinned: _controlsAlwaysShown,
      );
    }
  }

  void releasePhoneExit() {
    if (state.isExitHeld) {
      state = state.copyWith(isExitHeld: false);
    }
  }

  void armJoinOverlay() {
    if (state.isExiting) {
      return;
    }
    _cancelAutoHide();
    _pinReleaseTimer?.cancel();
    state = VoiceCallOverlayState(
      isVisible: false,
      isControlsAlwaysPinned: _controlsAlwaysShown,
    );
  }

  void reveal() => _reveal(kVoiceCallOverlayAutoHideDelay);

  void _reveal(Duration autoHideDelay) {
    if (state.isExiting) {
      return;
    }
    _cancelAutoHide();
    if (!state.isVisible) {
      state = state.copyWith(isVisible: true);
    }
    if (!state.isPinned) {
      scheduleAutoHide(delay: autoHideDelay);
    }
  }

  void hide() {
    if (state.isExiting || state.isPinned) {
      return;
    }
    _cancelAutoHide();
    if (state.isVisible) {
      state = state.copyWith(isVisible: false);
    }
  }

  void toggle() {
    if (state.showsOverlay) {
      hide();
    } else {
      reveal();
    }
  }

  void notePointerActivity({required PointerDeviceKind kind}) {
    if (kind == PointerDeviceKind.touch) {
      return;
    }
    _reveal(kVoiceCallOverlayPointerIdleDelay);
  }

  void notePointerExit({required PointerDeviceKind kind}) {
    if (kind == PointerDeviceKind.touch) {
      return;
    }
    hide();
  }

  void setMenuPinned({required bool value}) {
    _setPinned(isMenuPinned: value);
  }

  void setKeyboardPinned({required bool value}) {
    _setPinned(isKeyboardPinned: value);
  }

  void _setPinned({bool? isMenuPinned, bool? isKeyboardPinned}) {
    if (state.isExiting) {
      return;
    }
    final bool nextMenu = isMenuPinned ?? state.isMenuPinned;
    final bool nextKeyboard = isKeyboardPinned ?? state.isKeyboardPinned;
    if (nextMenu == state.isMenuPinned &&
        nextKeyboard == state.isKeyboardPinned) {
      return;
    }
    final bool pinning = nextMenu || nextKeyboard;
    _pinReleaseTimer?.cancel();
    if (pinning) {
      _cancelAutoHide();
      state = state.copyWith(
        isMenuPinned: nextMenu,
        isKeyboardPinned: nextKeyboard,
        isVisible: true,
      );
      return;
    }
    state = state.copyWith(isMenuPinned: false, isKeyboardPinned: false);
    _pinReleaseTimer = Timer(kVoiceCallOverlayPinReleaseDelay, () {
      if (!ref.mounted || state.isExiting) {
        return;
      }
      if (state.isVisible && !state.isPinned) {
        scheduleAutoHide();
      }
    });
  }

  void scheduleAutoHide({Duration delay = kVoiceCallOverlayAutoHideDelay}) {
    _cancelAutoHide();
    if (!state.isVisible || state.isPinned) {
      return;
    }
    _autoHideTimer = Timer(delay, () {
      if (!ref.mounted || state.isPinned || !state.isVisible) {
        return;
      }
      state = state.copyWith(isVisible: false);
    });
  }

  void setSheetExpanded({required bool value}) {
    if (state.isExiting) {
      return;
    }
    _cancelAutoHide();
    if (state.isSheetExpanded == value) {
      return;
    }
    state = state.copyWith(
      isSheetExpanded: value,
      isVisible: value || state.isVisible,
    );
    if (!value && state.isVisible && !state.isPinned) {
      scheduleAutoHide();
    }
  }

  void reset() {
    _cancelAutoHide();
    _pinReleaseTimer?.cancel();
    _completePhoneExit();
    state = VoiceCallOverlayState(isControlsAlwaysPinned: _controlsAlwaysShown);
  }

  void _cancelAutoHide() {
    _autoHideTimer?.cancel();
    _autoHideTimer = null;
  }
}
