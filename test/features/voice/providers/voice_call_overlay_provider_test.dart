import 'package:fake_async/fake_async.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _ScreenReaderOn extends ScreenReaderActive {
  @override
  bool build() => true;
}

class _AlwaysShowCallControls extends VoiceSettings {
  @override
  VoiceSettingsState build() =>
      const VoiceSettingsState(alwaysShowCallControls: true);
}

ProviderContainer _overlayContainer({
  bool screenReader = false,
  bool alwaysShowCallControls = false,
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
      if (screenReader)
        screenReaderActiveProvider.overrideWith(_ScreenReaderOn.new),
      if (alwaysShowCallControls)
        voiceSettingsProvider.overrideWith(_AlwaysShowCallControls.new),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('VoiceCallOverlayState', () {
    test('showsOverlay when visible or sheet expanded', () {
      const VoiceCallOverlayState visible = VoiceCallOverlayState();
      expect(visible.showsOverlay, isTrue);

      const VoiceCallOverlayState hidden = VoiceCallOverlayState(
        isVisible: false,
      );
      expect(hidden.showsOverlay, isFalse);

      const VoiceCallOverlayState expanded = VoiceCallOverlayState(
        isVisible: false,
        isSheetExpanded: true,
      );
      expect(expanded.showsOverlay, isTrue);
    });
  });

  group('VoiceCallOverlay', () {
    test('playPhoneExit completes immediately without a host', () async {
      final ProviderContainer container = _overlayContainer();
      await container.read(voiceCallOverlayProvider.notifier).playPhoneExit();
      expect(container.read(voiceCallOverlayProvider).isExiting, isFalse);
    });

    test('keeps the overlay visible while the participant menu is pinned', () {
      final ProviderContainer container = _overlayContainer();
      container.read(voiceCallOverlayProvider.notifier)
        ..setMenuPinned(value: true)
        ..hide();
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      expect(container.read(voiceCallOverlayProvider).isMenuPinned, isTrue);
    });

    test('ignores touch hover and reveals on mouse move', () {
      final ProviderContainer container = _overlayContainer();
      final VoiceCallOverlay overlay = container.read(
        voiceCallOverlayProvider.notifier,
      )..hide();
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      overlay.notePointerActivity(kind: PointerDeviceKind.touch);
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      overlay.notePointerActivity(kind: PointerDeviceKind.mouse);
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
    });

    test('hides after the pointer idle delay following mouse activity', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = _overlayContainer();
        container
            .read(voiceCallOverlayProvider.notifier)
            .notePointerActivity(kind: PointerDeviceKind.mouse);
        async.elapse(
          kVoiceCallOverlayPointerIdleDelay - const Duration(milliseconds: 1),
        );
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
        async.elapse(const Duration(milliseconds: 2));
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      });
    });

    test('hides on mouse exit unless pinned, ignoring touch', () {
      final ProviderContainer container = _overlayContainer();
      final VoiceCallOverlay overlay =
          container.read(voiceCallOverlayProvider.notifier)
            ..notePointerActivity(kind: PointerDeviceKind.mouse)
            ..notePointerExit(kind: PointerDeviceKind.touch);
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      overlay
        ..setMenuPinned(value: true)
        ..notePointerExit(kind: PointerDeviceKind.mouse);
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      overlay
        ..setMenuPinned(value: false)
        ..notePointerExit(kind: PointerDeviceKind.mouse);
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
    });
  });

  group('VoiceCallOverlay with always show call controls', () {
    test('stays visible when hidden, toggled or auto-hidden', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = _overlayContainer(
          alwaysShowCallControls: true,
        );
        final VoiceCallOverlay overlay = container.read(
          voiceCallOverlayProvider.notifier,
        );
        expect(
          container.read(voiceCallOverlayProvider).isControlsAlwaysPinned,
          isTrue,
        );
        overlay
          ..reveal()
          ..hide()
          ..toggle()
          ..scheduleAutoHide();
        async.elapse(kVoiceCallOverlayAutoHideDelay * 2);
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      });
    });
  });

  group('VoiceCallOverlay with a screen reader', () {
    test('stays visible when hidden, toggled or auto-hidden', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = _overlayContainer(
          screenReader: true,
        );
        final VoiceCallOverlay overlay = container.read(
          voiceCallOverlayProvider.notifier,
        );
        expect(
          container.read(voiceCallOverlayProvider).isControlsAlwaysPinned,
          isTrue,
        );
        overlay
          ..reveal()
          ..hide()
          ..toggle()
          ..scheduleAutoHide();
        async.elapse(kVoiceCallOverlayAutoHideDelay * 2);
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      });
    });

    test('keeps the pin through armJoinOverlay and reset', () {
      final ProviderContainer container = _overlayContainer(screenReader: true);
      final VoiceCallOverlay overlay = container.read(
        voiceCallOverlayProvider.notifier,
      )..armJoinOverlay();
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
      overlay.reset();
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
    });

    test('playPhoneExit still hides the overlay', () async {
      final ProviderContainer container = _overlayContainer(screenReader: true);
      final VoiceCallOverlay overlay = container.read(
        voiceCallOverlayProvider.notifier,
      )..registerPhoneExitHost();
      final Future<void> exit = overlay.playPhoneExit();
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      overlay.completePhoneExit();
      await exit;
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
    });

    test('a finished phone exit holds the surface until released', () async {
      final ProviderContainer container = _overlayContainer();
      final VoiceCallOverlay overlay = container.read(
        voiceCallOverlayProvider.notifier,
      )..registerPhoneExitHost();
      final Future<void> exit = overlay.playPhoneExit();
      expect(container.read(voiceCallOverlayProvider).isExitHeld, isFalse);
      overlay.completePhoneExit();
      await exit;
      expect(container.read(voiceCallOverlayProvider).isExiting, isFalse);
      expect(container.read(voiceCallOverlayProvider).isExitHeld, isTrue);
      overlay.releasePhoneExit();
      expect(container.read(voiceCallOverlayProvider).isExitHeld, isFalse);

      final Future<void> again = overlay.playPhoneExit();
      overlay.completePhoneExit();
      await again;
      overlay.reset();
      expect(container.read(voiceCallOverlayProvider).isExitHeld, isFalse);
    });

    test('auto-hide resumes when the screen reader turns off', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = _overlayContainer();
        final VoiceCallOverlay overlay = container.read(
          voiceCallOverlayProvider.notifier,
        );
        container.read(screenReaderActiveProvider.notifier).set(value: true);
        overlay.hide();
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isTrue);
        container.read(screenReaderActiveProvider.notifier).set(value: false);
        async.elapse(kVoiceCallOverlayAutoHideDelay * 2);
        expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      });
    });
  });
}
